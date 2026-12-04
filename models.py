from datetime import datetime
import re
import unicodedata
from flask_sqlalchemy import SQLAlchemy

db = SQLAlchemy()

class Destination(db.Model):
    __tablename__ = "destinations"

    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False)
    province = db.Column(db.String(100), nullable=False)
    category = db.Column(db.String(50), nullable=False)

    budget_min = db.Column(db.Integer, nullable=False)
    budget_max = db.Column(db.Integer, nullable=False)

    duration_min = db.Column(db.Integer, nullable=False)
    duration_max = db.Column(db.Integer, nullable=False)

    best_time = db.Column(db.String(100), nullable=False)
    description = db.Column(db.Text, nullable=False)

    activities_raw = db.Column(db.Text, nullable=False)

    latitude = db.Column(db.Float, nullable=False, default=0.0)
    longitude = db.Column(db.Float, nullable=False, default=0.0)

    @property
    def budget(self):
        low = f"Rp{self.budget_min:,}".replace(",", ".")
        high = f"Rp{self.budget_max:,}".replace(",", ".")
        return f"{low} - {high}"

    @property
    def duration(self):
        return f"{self.duration_min} - {self.duration_max} Hari"

    @property
    def activities(self):
        return self.activities_raw.split("\n")

    @property
    def image_path(self):
        text = unicodedata.normalize("NFKD", self.name).encode("ascii", "ignore").decode("ascii")
        slug = re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")
        return f"images/destinasi-{slug}.jpg"

    def __repr__(self):
        return f"<Destination {self.name}>"

class Favorite(db.Model):
    __tablename__ = "favorites"

    id = db.Column(db.Integer, primary_key=True)
    session_key = db.Column(db.String(64), nullable=False, index=True)
    destination_id = db.Column(db.Integer, db.ForeignKey("destinations.id"), nullable=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow, nullable=False)

    destination = db.relationship("Destination", backref=db.backref("favorites", lazy=True))

    __table_args__ = (
        db.UniqueConstraint("session_key", "destination_id", name="uq_session_destination"),
    )

    def __repr__(self):
        return f"<Favorite session={self.session_key} dest={self.destination_id}>"

Destinasi = Destination
