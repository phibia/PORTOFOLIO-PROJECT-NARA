import uuid
from flask import Flask, jsonify, redirect, render_template, request, session, url_for
from sqlalchemy import asc, desc, or_
from models import db, Destination, Favorite
from recommendation import BUDGET_RANGES, hitung_rekomendasi, buat_itinerary

app = Flask(__name__)
app.config["SQLALCHEMY_DATABASE_URI"] = "sqlite:///nara.db"
app.config["SQLALCHEMY_TRACK_MODIFICATIONS"] = False
app.config["SECRET_KEY"] = "nara-nusantara-travel-assistant-2026"

db.init_app(app)

with app.app_context():
    db.create_all()
    if Destination.query.count() == 0:
        from seed import destinations_data
        for item in destinations_data:
            db.session.add(Destination(**item))
        db.session.commit()

def format_rupiah(value):
    try:
        angka = int(round(value))
    except (TypeError, ValueError):
        angka = 0
    return f"Rp{angka:,}".replace(",", ".")

app.jinja_env.filters["rupiah"] = format_rupiah

def get_session_key():
    session.permanent = True
    if "nara_session_key" not in session:
        session["nara_session_key"] = uuid.uuid4().hex
    return session["nara_session_key"]

@app.context_processor
def inject_favorites():
    try:
        key = get_session_key()
        fav_rows = Favorite.query.filter_by(session_key=key).all()
        favorite_ids = {row.destination_id for row in fav_rows}
    except Exception:
        favorite_ids = set()
    return {
        "favorite_ids": favorite_ids,
        "favorite_count": len(favorite_ids),
    }

@app.route("/")
def home():
    return render_template("index.html")

@app.route("/destinasi")
def destinasi():
    q = (request.args.get("q") or "").strip()
    kategori = (request.args.get("kategori") or "").strip()
    provinsi = (request.args.get("provinsi") or "").strip()
    budget_key = (request.args.get("budget") or "").strip()
    sort_by = (request.args.get("sort") or "nama_asc").strip()

    query = Destination.query

    if q:
        pattern = f"%{q}%"
        query = query.filter(
            or_(
                Destination.name.ilike(pattern),
                Destination.province.ilike(pattern),
                Destination.description.ilike(pattern),
                Destination.activities_raw.ilike(pattern),
            )
        )

    if kategori:
        query = query.filter(Destination.category == kategori)

    if provinsi:
        query = query.filter(Destination.province == provinsi)

    budget_range = BUDGET_RANGES.get(budget_key)
    if budget_range:
        min_b, max_b = budget_range
        query = query.filter(
            Destination.budget_min <= max_b,
            Destination.budget_max >= min_b,
        )

    sort_mapping = {
        "nama_asc": asc(Destination.name),
        "nama_desc": desc(Destination.name),
        "budget_asc": asc(Destination.budget_min),
        "budget_desc": desc(Destination.budget_max),
        "durasi_asc": asc(Destination.duration_min),
        "durasi_desc": desc(Destination.duration_max),
    }
    order_clause = sort_mapping.get(sort_by, asc(Destination.name))
    destinations = query.order_by(order_clause, asc(Destination.name)).all()

    total_semua = Destination.query.count()
    provinces = [
        row[0]
        for row in db.session.query(Destination.province)
        .distinct()
        .order_by(asc(Destination.province))
        .all()
    ]

    filters = {
        "q": q,
        "kategori": kategori,
        "provinsi": provinsi,
        "budget": budget_key,
        "sort": sort_by,
    }

    return render_template(
        "destinasi.html",
        destinations=destinations,
        provinces=provinces,
        total_semua=total_semua,
        filters=filters,
    )

@app.route("/destinasi/<int:id>")
def detail_destinasi(id):
    destination = db.session.get(Destination, id)
    if destination is None:
        return "Destinasi tidak ditemukan", 404
    return render_template("detail.html", destination=destination)

@app.route("/favorit")
def favorit():
    key = get_session_key()
    fav_items = (
        Favorite.query.filter_by(session_key=key)
        .order_by(desc(Favorite.created_at))
        .all()
    )
    destinations = [item.destination for item in fav_items if item.destination is not None]

    total_budget_min = sum(d.budget_min for d in destinations)
    total_budget_max = sum(d.budget_max for d in destinations)

    return render_template(
        "favorit.html",
        destinations=destinations,
        total_budget_min=total_budget_min,
        total_budget_max=total_budget_max,
    )

@app.route("/favorit/toggle/<int:id>", methods=["POST"])
def toggle_favorit(id):
    destination = db.session.get(Destination, id)
    if destination is None:
        return jsonify({"error": "Destinasi tidak ditemukan"}), 404

    key = get_session_key()
    existing = Favorite.query.filter_by(session_key=key, destination_id=id).first()

    if existing:
        db.session.delete(existing)
        db.session.commit()
        is_favorite = False
    else:
        db.session.add(Favorite(session_key=key, destination_id=id))
        db.session.commit()
        is_favorite = True

    count = Favorite.query.filter_by(session_key=key).count()

    if request.headers.get("X-Requested-With") == "XMLHttpRequest" or "application/json" in request.headers.get("Accept", ""):
        return jsonify({
            "destination_id": id,
            "is_favorite": is_favorite,
            "favorite_count": count,
        })

    next_url = request.form.get("next") or request.referrer or url_for("destinasi")
    return redirect(next_url)

@app.route("/favorit/clear", methods=["POST"])
def clear_favorit():
    key = get_session_key()
    Favorite.query.filter_by(session_key=key).delete()
    db.session.commit()
    return redirect(url_for("favorit"))

@app.route("/rekomendasi", methods=["GET", "POST"])
def rekomendasi():
    hasil = None
    preferensi = {}

    if request.method == "POST":
        preferensi = {
            "kategori": request.form.get("kategori", ""),
            "budget": request.form.get("budget", ""),
            "durasi": request.form.get("durasi", ""),
            "aktivitas": request.form.get("aktivitas", ""),
            "aktivitas_kedua": request.form.get("aktivitas_kedua", ""),
            "wilayah": request.form.get("wilayah", ""),
            "bulan": request.form.get("bulan", ""),
            "gaya_perjalanan": request.form.get("gaya_perjalanan", ""),
            "partner": request.form.get("partner", ""),
        }

        destinations = Destination.query.all()
        hasil = hitung_rekomendasi(destinations, preferensi)

    return render_template(
        "rekomendasi.html",
        hasil=hasil,
        preferensi=preferensi,
    )

@app.route("/itinerary/<int:id>", methods=["GET", "POST"])
def itinerary(id):
    destination = db.session.get(Destination, id)
    if destination is None:
        return "Destinasi tidak ditemukan", 404

    jumlah_hari = destination.duration_min
    jumlah_orang = 1
    hasil_itinerary = None

    if request.method == "POST":
        raw_hari = request.form.get("jumlah_hari", destination.duration_min)
        try:
            jumlah_hari = int(raw_hari)
        except (TypeError, ValueError):
            jumlah_hari = destination.duration_min
        jumlah_hari = max(1, min(jumlah_hari, 7))

        raw_orang = request.form.get("jumlah_orang", 1)
        try:
            jumlah_orang = int(raw_orang)
        except (TypeError, ValueError):
            jumlah_orang = 1
        jumlah_orang = max(1, min(jumlah_orang, 100))

        hasil_itinerary = buat_itinerary(destination, jumlah_hari)

    estimasi_biaya = {
        "jumlah_orang": jumlah_orang,
        "per_orang_min": destination.budget_min,
        "per_orang_max": destination.budget_max,
        "total_min": destination.budget_min * jumlah_orang,
        "total_max": destination.budget_max * jumlah_orang,
        "total_rata_rata": ((destination.budget_min + destination.budget_max) // 2) * jumlah_orang,
    }

    return render_template(
        "itinerary.html",
        destination=destination,
        jumlah_hari=jumlah_hari,
        jumlah_orang=jumlah_orang,
        hasil_itinerary=hasil_itinerary,
        estimasi_biaya=estimasi_biaya,
    )

@app.route("/tentang")
def tentang():
    return render_template("tentang.html")

if __name__ == "__main__":
    app.run(debug=True)
