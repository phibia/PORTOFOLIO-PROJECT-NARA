"""
Engine rekomendasi destinasi wisata berbasis aturan (Rule-Based Reasoning).

Modul ini mengevaluasi kecocokan antara 9 kriteria preferensi wisata
pengguna dengan atribut setiap destinasi dalam database:
1. Kategori Wisata (category)
2. Estimasi Budget (budget_min, budget_max)
3. Durasi Perjalanan (duration_min, duration_max)
4. Aktivitas Utama (activities_raw, description, category)
5. Aktivitas Pendukung (activities_raw, description, category)
6. Wilayah / Gugus Pulau (province)
7. Bulan Keberangkatan (best_time)
8. Gaya Perjalanan (activities_raw, description)
9. Teman / Partner Perjalanan (budget_min, duration_min, category, activities_raw, description)
"""

from models import Destination


BUDGET_RANGES = {
    "0-1000000": (0, 1_000_000),
    "1000000-3000000": (1_000_000, 3_000_000),
    "3000000-5000000": (3_000_000, 5_000_000),
    "5000000-999999999": (5_000_000, 999_999_999),
}

DURASI_RANGES = {
    "1-2": (1, 2),
    "3-4": (3, 4),
    "5-7": (5, 7),
    "8-99": (8, 99),
}

AKTIVITAS_KEYWORDS = {
    "Fotografi": ["foto", "fotografi", "sunset", "sunrise", "pemandangan", "panorama", "spot", "arsitektur"],
    "Snorkeling": ["snorkeling", "terumbu karang", "bawah laut", "ikan", "laguna", "penyu"],
    "Diving": ["diving", "menyelam", "bawah laut", "biota laut", "terumbu karang"],
    "Pantai": ["pantai", "pasir", "berjemur", "sunset", "ombak", "surfing", "selancar"],
    "Kuliner": ["kuliner", "kopi", "makanan", "seafood", "makan", "khas"],
    "Trekking": ["trekking", "mendaki", "pendakian", "jalan kaki", "kawah", "bukit", "gunung", "hutan", "susur gua"],
    "Sunrise": ["sunrise", "matahari terbit", "fajar", "pagi"],
    "Budaya & Sejarah": ["budaya", "sejarah", "tradisional", "adat", "candi", "pura", "museum", "keraton", "benteng", "seni", "upacara"],
    "Island Hopping": ["island hopping", "pulau", "perahu", "kapal", "teluk", "kepulauan"],
    "Santai / Healing": ["santai", "healing", "udara sejuk", "persawahan", "menikmati pemandangan", "pantai", "danau"],
}

WILAYAH_PROVINCES = {
    "Sumatera": [
        "Aceh",
        "Sumatera Utara",
        "Sumatera Barat",
        "Kepulauan Bangka Belitung",
    ],
    "Jawa": [
        "Jawa Barat",
        "Jawa Tengah",
        "DI Yogyakarta",
        "Jawa Timur",
    ],
    "Bali & Nusa Tenggara": [
        "Bali",
        "Nusa Tenggara Barat",
        "Nusa Tenggara Timur",
    ],
    "Kalimantan": [
        "Kalimantan Timur",
    ],
    "Sulawesi": [
        "Sulawesi Utara",
        "Sulawesi Tengah",
        "Sulawesi Selatan",
        "Sulawesi Tenggara",
    ],
    "Maluku & Papua": [
        "Maluku",
        "Maluku Utara",
        "Papua",
        "Papua Barat",
        "Papua Pegunungan",
    ],
}

BULAN_KE_ANGKA = {
    "Januari": 1,
    "Februari": 2,
    "Maret": 3,
    "April": 4,
    "Mei": 5,
    "Juni": 6,
    "Juli": 7,
    "Agustus": 8,
    "September": 9,
    "Oktober": 10,
    "November": 11,
    "Desember": 12,
}

GAYA_PERJALANAN_KEYWORDS = {
    "Santai & Healing": [
        "santai",
        "healing",
        "pantai",
        "kuliner",
        "menikmati pemandangan",
        "menikmati pantai",
        "persawahan",
        "udara sejuk",
        "danau",
    ],
    "Eksplorasi & Budaya": [
        "budaya",
        "sejarah",
        "candi",
        "pura",
        "fotografi",
        "museum",
        "tongkonan",
        "keraton",
        "kota lama",
        "benteng",
        "seni",
        "adat",
        "tradisional",
    ],
    "Petualangan": [
        "trekking",
        "mendaki",
        "pendakian",
        "diving",
        "menyelam",
        "surfing",
        "susur gua",
        "kawah",
        "jeep",
        "camping",
        "petualangan",
        "island hopping",
    ],
}


def _overlaps(min_a, max_a, min_b, max_b):
    """Mengecek apakah dua rentang angka saling beririsan."""
    return min_a <= max_b and max_a >= min_b


def _dest_text(dest):
    """Menggabungkan teks aktivitas dan deskripsi destinasi dalam huruf kecil."""
    return f"{dest.activities_raw} {dest.description}".lower()


def _aktivitas_cocok(dest, aktivitas):
    """Mengecek kecocokan satu aktivitas terhadap destinasi."""
    teks_destinasi = _dest_text(dest)
    keywords = AKTIVITAS_KEYWORDS.get(aktivitas, [aktivitas.lower()])

    if any(kw in teks_destinasi for kw in keywords):
        return True
    if aktivitas == "Pantai" and dest.category == "Bahari":
        return True
    if aktivitas == "Budaya & Sejarah" and dest.category == "Budaya":
        return True
    return False


def _bulan_cocok(dest, bulan):
    """Mengecek apakah bulan keberangkatan berada dalam rentang best_time destinasi."""
    target = BULAN_KE_ANGKA.get(bulan)
    if target is None:
        return False

    best_time = (dest.best_time or "").strip()
    if "sepanjang tahun" in best_time.lower():
        return True

    if "-" in best_time:
        parts = [p.strip() for p in best_time.split("-", 1)]
        start = BULAN_KE_ANGKA.get(parts[0])
        end = BULAN_KE_ANGKA.get(parts[1])
        if start and end:
            if start <= end:
                return start <= target <= end
            # Rentang lintas tahun (misal: Oktober - April)
            return target >= start or target <= end

    return bulan.lower() in best_time.lower()


def _gaya_perjalanan_cocok(dest, gaya):
    """Mengecek kesesuaian destinasi dengan gaya/intensitas perjalanan."""
    teks = _dest_text(dest)
    keywords = GAYA_PERJALANAN_KEYWORDS.get(gaya, [])
    if any(kw in teks for kw in keywords):
        return True
    if gaya == "Eksplorasi & Budaya" and dest.category == "Budaya":
        return True
    if gaya == "Santai & Healing" and dest.category == "Bahari" and dest.duration_min <= 3:
        return True
    return False


def _partner_cocok(dest, partner):
    """Mengecek kesesuaian destinasi berdasarkan teman/partner perjalanan."""
    teks = _dest_text(dest)

    if partner == "Solo / Backpacker":
        return dest.budget_min <= 1_500_000 or any(
            kw in teks for kw in ["fotografi", "budaya", "sejarah", "kuliner", "trekking", "bersepeda"]
        )

    if partner == "Pasangan":
        return dest.category == "Bahari" or any(
            kw in teks for kw in ["sunset", "sunrise", "healing", "santai", "pemandangan", "pantai", "persawahan"]
        )

    if partner == "Keluarga":
        aktivitas_ekstrem = ["pendakian", "gunung rinjani", "gunung semeru", "gunung kerinci"]
        if any(ek in teks for ek in aktivitas_ekstrem):
            return False
        return dest.duration_min <= 3 and (
            dest.budget_min <= 1_500_000
            or any(kw in teks for kw in ["pantai", "kuliner", "budaya", "sejarah", "candi", "pemandangan", "santai"])
        )

    if partner == "Teman / Rombongan":
        return any(
            kw in teks
            for kw in ["island hopping", "camping", "jeep", "snorkeling", "diving", "surfing", "petualangan", "susur gua", "trekking"]
        )

    return False


def _label_rekomendasi(skor):
    if skor >= 5:
        return "Sangat Direkomendasikan"
    if skor == 4:
        return "Direkomendasikan"
    if skor == 3:
        return "Cukup Sesuai"
    return "Alternatif"


def hitung_rekomendasi(destinations, preferensi):
    """
    Mengevaluasi seluruh destinasi berdasarkan hingga 9 aturan preferensi user.
    Setiap aturan menghasilkan alasan positif jika cocok atau catatan jika tidak.
    """
    kategori = (preferensi.get("kategori") or "").strip()
    budget_key = (preferensi.get("budget") or "").strip()
    durasi_key = (preferensi.get("durasi") or "").strip()
    aktivitas = (preferensi.get("aktivitas") or "").strip()
    aktivitas_kedua = (preferensi.get("aktivitas_kedua") or "").strip()
    wilayah = (preferensi.get("wilayah") or "").strip()
    bulan = (preferensi.get("bulan") or "").strip()
    gaya_perjalanan = (preferensi.get("gaya_perjalanan") or "").strip()
    partner = (preferensi.get("partner") or "").strip()

    budget_filter = BUDGET_RANGES.get(budget_key)
    durasi_filter = DURASI_RANGES.get(durasi_key)

    hasil = []

    for dest in destinations:
        cocok = 0
        total_aturan = 0
        alasan = []
        catatan = []

        # Rule 1 - Kategori wisata
        if kategori:
            total_aturan += 1
            if dest.category == kategori:
                cocok += 1
                alasan.append(f"Kategori wisata sesuai: {dest.category}")
            else:
                catatan.append(f"Kategori destinasi adalah {dest.category}, bukan {kategori}")

        # Rule 2 - Estimasi budget
        if budget_filter:
            total_aturan += 1
            if _overlaps(dest.budget_min, dest.budget_max, budget_filter[0], budget_filter[1]):
                cocok += 1
                alasan.append("Kisaran budget sesuai dengan pilihanmu")
            else:
                catatan.append("Kisaran budget tidak berada pada pilihan utama")

        # Rule 3 - Durasi perjalanan
        if durasi_filter:
            total_aturan += 1
            if _overlaps(dest.duration_min, dest.duration_max, durasi_filter[0], durasi_filter[1]):
                cocok += 1
                alasan.append("Durasi perjalanan sesuai dengan pilihanmu")
            else:
                catatan.append("Durasi perjalanan kurang sesuai")

        # Rule 4 - Aktivitas utama
        if aktivitas:
            total_aturan += 1
            if _aktivitas_cocok(dest, aktivitas):
                cocok += 1
                alasan.append(f"Aktivitas utama sesuai: {aktivitas}")
            else:
                catatan.append(f"Aktivitas utama {aktivitas} tidak tersedia")

        # Rule 5 - Aktivitas pendukung (opsional)
        if aktivitas_kedua:
            total_aturan += 1
            if _aktivitas_cocok(dest, aktivitas_kedua):
                cocok += 1
                alasan.append(f"Aktivitas pendukung tersedia: {aktivitas_kedua}")
            else:
                catatan.append(f"Aktivitas pendukung {aktivitas_kedua} tidak tersedia")

        # Rule 6 - Wilayah / gugus pulau
        if wilayah:
            total_aturan += 1
            daftar_provinsi = WILAYAH_PROVINCES.get(wilayah, [])
            if dest.province in daftar_provinsi:
                cocok += 1
                alasan.append(f"Wilayah sesuai ({wilayah} — {dest.province})")
            else:
                catatan.append(f"Lokasi berada di {dest.province}, di luar wilayah {wilayah}")

        # Rule 7 - Bulan keberangkatan (best_time)
        if bulan:
            total_aturan += 1
            if _bulan_cocok(dest, bulan):
                cocok += 1
                alasan.append(f"Bulan {bulan} termasuk waktu terbaik berkunjung ({dest.best_time})")
            else:
                catatan.append(f"Bulan {bulan} di luar rekomendasi waktu terbaik ({dest.best_time})")

        # Rule 8 - Gaya perjalanan
        if gaya_perjalanan:
            total_aturan += 1
            if _gaya_perjalanan_cocok(dest, gaya_perjalanan):
                cocok += 1
                alasan.append(f"Sesuai untuk gaya perjalanan {gaya_perjalanan}")
            else:
                catatan.append(f"Karakter aktivitas kurang sesuai untuk gaya {gaya_perjalanan}")

        # Rule 9 - Partner / teman perjalanan
        if partner:
            total_aturan += 1
            if _partner_cocok(dest, partner):
                cocok += 1
                alasan.append(f"Cocok untuk perjalanan bersama {partner}")
            else:
                catatan.append(f"Kurang optimal untuk perjalanan kategori {partner}")

        if total_aturan == 0:
            skor = 5
            alasan.append("Semua destinasi ditampilkan karena belum ada filter khusus yang dipilih")
            ringkasan = "Menampilkan destinasi tanpa filter khusus"
        else:
            if cocok == 0:
                continue
            skor = round((cocok / total_aturan) * 5)
            if skor == 0:
                skor = 1
            ringkasan = f"{cocok} dari {total_aturan} preferensi cocok"

        hasil.append({
            "destinasi": dest,
            "cocok": cocok,
            "total": total_aturan,
            "skor": skor,
            "label": _label_rekomendasi(skor),
            "alasan": alasan,
            "catatan": catatan,
            "ringkasan": ringkasan,
        })

    hasil.sort(key=lambda item: (-item["cocok"], -item["skor"], item["destinasi"].name))
    return hasil[:5]  # Limit to top 5 recommendations


# ======================================================================
# TAHAP 10 - ITINERARY GENERATOR (RULE-BASED)
# ======================================================================

SLOT_WAKTU = [
    ("08.00 - 11.00", "Pagi"),
    ("13.00 - 16.00", "Siang"),
    ("17.00 - 20.00", "Sore / Malam"),
]


def _deskripsi_slot(period, destinasi, aktivitas):
    if period == "Pagi":
        return f"Mulai hari dengan {aktivitas.lower()} saat suasana {destinasi.name} masih segar."
    if period == "Siang":
        return f"Lanjutkan eksplorasi di sekitar {destinasi.province} dengan {aktivitas.lower()}."
    return f"Tutup hari dengan suasana santai melalui aktivitas {aktivitas.lower()}."


def buat_itinerary(destinasi, durasi):
    """
    Menyusun rencana perjalanan (itinerary) harian untuk satu destinasi
    berdasarkan durasi yang dipilih user dan daftar aktivitas destinasi
    di database.
    """
    daftar_aktivitas = [a.strip() for a in destinasi.activities if a.strip()]
    if not daftar_aktivitas:
        daftar_aktivitas = [f"Eksplorasi kawasan {destinasi.name}"]

    rencana_harian = []
    index_aktivitas = 0

    for hari in range(1, durasi + 1):
        slot_hari = []

        for jam, period in SLOT_WAKTU:
            if hari == 1 and period == "Pagi":
                judul = f"Tiba & Orientasi di {destinasi.name}"
                deskripsi = (
                    f"Perjalanan menuju area {destinasi.name} ({destinasi.province}), "
                    f"persiapan perlengkapan, dan pengenalan lokasi."
                )
            elif hari == durasi and period == "Sore / Malam":
                judul = "Belanja Oleh-Oleh & Persiapan Pulang"
                deskripsi = (
                    f"Menikmati kuliner khas {destinasi.province}, berburu cenderamata, "
                    f"dan persiapan perjalanan kembali."
                )
            else:
                aktivitas = daftar_aktivitas[index_aktivitas % len(daftar_aktivitas)]
                index_aktivitas += 1
                judul = aktivitas
                deskripsi = _deskripsi_slot(period, destinasi, aktivitas)

            slot_hari.append({
                "time": jam,
                "period": period,
                "title": judul,
                "description": deskripsi,
            })

        rencana_harian.append({
            "day": hari,
            "items": slot_hari,
        })

    return rencana_harian
