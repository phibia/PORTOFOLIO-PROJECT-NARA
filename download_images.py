import csv, json, re, sqlite3, sys, time, unicodedata
from pathlib import Path
from urllib.parse import quote, urlencode
from urllib.request import Request, urlopen
from urllib.error import HTTPError, URLError

ROOT = Path(__file__).resolve().parent
DB_PATH = ROOT / 'instance' / 'nara.db'
IMAGE_DIR = ROOT / 'static' / 'images'
CSV_PATH = IMAGE_DIR / 'image_sources.csv'
UA = 'NARA-Tourism-Prototype/1.0 (college project; image downloader)'
WIKI_API = 'https://id.wikipedia.org/w/api.php'


def slugify(text):
    text = unicodedata.normalize('NFKD', text).encode('ascii', 'ignore').decode('ascii')
    return re.sub(r'[^a-z0-9]+', '-', text.lower()).strip('-')


def get_json(params):
    url = WIKI_API + '?' + urlencode(params)
    req = Request(url, headers={'User-Agent': UA, 'Accept': 'application/json'})
    with urlopen(req, timeout=15) as r:
        return json.loads(r.read().decode('utf-8'))


def find_wikipedia(name):
    # Hanya satu pencarian utama agar jumlah request kecil.
    queries = [name, name + ' Indonesia']
    for q in queries:
        try:
            data = get_json({
                'action': 'query', 'list': 'search', 'srsearch': q,
                'srnamespace': 0, 'srlimit': 3, 'format': 'json'
            })
        except HTTPError as e:
            if e.code == 429:
                return None, 'rate_limit_search'
            return None, f'http_{e.code}'
        except (URLError, TimeoutError):
            return None, 'network_error'

        hits = data.get('query', {}).get('search', [])
        if not hits:
            continue

        titles = [h['title'] for h in hits]
        try:
            pages = get_json({
                'action': 'query', 'prop': 'pageimages|info',
                'inprop': 'url', 'titles': '|'.join(titles),
                'piprop': 'thumbnail|original', 'pithumbsize': 900,
                'format': 'json'
            }).get('query', {}).get('pages', {})
        except HTTPError as e:
            if e.code == 429:
                return None, 'rate_limit_image_search'
            return None, f'http_{e.code}'
        except (URLError, TimeoutError):
            return None, 'network_error'

        # Pilih halaman yang judulnya paling dekat dengan nama destinasi.
        pages = sorted(
            pages.values(),
            key=lambda p: (name.lower() not in p.get('title', '').lower(),
                           len(p.get('title', '')))
        )
        for page in pages:
            image = page.get('original') or page.get('thumbnail')
            if image and image.get('source'):
                title = page.get('title', '')
                return {
                    'title': title,
                    'url': image['source'],
                    'source_page': page.get('fullurl') or
                        'https://id.wikipedia.org/wiki/' + quote(title.replace(' ', '_')),
                    'provider': 'Wikipedia Indonesia',
                    'artist': '',
                    'license': 'Periksa lisensi gambar pada halaman sumber'
                }, 'ok'
    return None, 'not_found'


def download_once(url):
    # SATU percobaan saja. Kalau 429, langsung dilewati.
    req = Request(url, headers={
        'User-Agent': UA,
        'Accept': 'image/avif,image/webp,image/jpeg,image/png,*/*'
    })
    with urlopen(req, timeout=20) as r:
        data = r.read()
        ctype = r.headers.get('Content-Type', '')
        return ctype, data


def main():
    if not DB_PATH.exists():
        print('Database tidak ditemukan:', DB_PATH)
        sys.exit(1)

    IMAGE_DIR.mkdir(parents=True, exist_ok=True)
    con = sqlite3.connect(DB_PATH)
    names = [r[0] for r in con.execute('SELECT name FROM destinations ORDER BY id')]
    con.close()

    total = len(names)
    print(f'Menyiapkan {total} destinasi...')
    print('MODE CEPAT: tidak menunggu retry 429. Gagal langsung lanjut.\n')

    rows = []
    for i, name in enumerate(names, 1):
        filename = f'destinasi-{slugify(name)}.jpg'
        target = IMAGE_DIR / filename
        print(f'[{i:03}/{total:03}] {name}')

        if target.exists() and target.stat().st_size > 10000:
            print('        -> sudah ada, dilewati')
            rows.append({'destination': name, 'filename': filename, 'status': 'existing'})
            continue

        found, find_status = find_wikipedia(name)
        if not found:
            print(f'        -> dilewati ({find_status})')
            rows.append({'destination': name, 'filename': filename, 'status': find_status})
            # Jeda pendek, bukan 10-60 detik.
            time.sleep(1.0)
            continue

        try:
            ctype, data = download_once(found['url'])
            if not ctype.lower().startswith('image/') or len(data) < 10000:
                raise RuntimeError(f'bukan gambar: {ctype}, {len(data)} bytes')
            target.write_bytes(data)
            print(f"        -> OK: {filename}")
            rows.append({
                'destination': name, 'filename': filename, 'status': 'downloaded',
                'title': found['title'], 'artist': found['artist'],
                'license': found['license'], 'source_page': found['source_page']
            })
        except HTTPError as e:
            if e.code == 429:
                print('        -> 429, langsung lanjut')
                status = 'rate_limit_download'
            else:
                print(f'        -> HTTP {e.code}, langsung lanjut')
                status = f'http_{e.code}'
            rows.append({'destination': name, 'filename': filename, 'status': status})
        except Exception as e:
            print(f'        -> gagal, lanjut: {e}')
            rows.append({'destination': name, 'filename': filename, 'status': 'error', 'error': str(e)})

        # 1 detik antar destinasi supaya tetap sopan ke server.
        time.sleep(1.0)

    fields = ['destination', 'filename', 'status', 'title', 'artist', 'license', 'source_page', 'error']
    with CSV_PATH.open('w', newline='', encoding='utf-8-sig') as f:
        writer = csv.DictWriter(f, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)

    ok = sum(r['status'] in ('downloaded', 'existing') for r in rows)
    print('\nSELESAI.')
    print(f'Gambar tersedia: {ok}/{total}')
    print(f'Folder gambar : {IMAGE_DIR}')
    print(f'Daftar sumber : {CSV_PATH}')
    print('\nCatatan: destinasi yang terkena 429 sengaja dilewati agar proses tidak berhenti berjam-jam.')


if __name__ == '__main__':
    main()
