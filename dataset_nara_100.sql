-- Dataset NARA: 100 destinasi wisata Indonesia
-- Struktur disesuaikan dengan models.py
DROP TABLE IF EXISTS destinations;
CREATE TABLE destinations (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    province VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    budget_min INTEGER NOT NULL,
    budget_max INTEGER NOT NULL,
    duration_min INTEGER NOT NULL,
    duration_max INTEGER NOT NULL,
    best_time VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    activities_raw TEXT NOT NULL,
    latitude REAL NOT NULL,
    longitude REAL NOT NULL
);

INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (1, 'Gunung Bromo', 'Jawa Timur', 'Alam', 500000, 1500000, 2, 3, 'April - Oktober', 'Gunung Bromo merupakan salah satu destinasi wisata alam terkenal di Jawa Timur. Pengunjung dapat menikmati matahari terbit, lautan pasir, serta pemandangan pegunungan.', 'Menikmati sunrise
Naik jeep
Mengunjungi lautan pasir
Mengunjungi Kawah Bromo', -7.9425, 112.953);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (2, 'Raja Ampat', 'Papua Barat', 'Bahari', 3000000, 7000000, 4, 7, 'Oktober - April', 'Raja Ampat merupakan kawasan kepulauan yang terkenal dengan keindahan laut, pulau-pulau tropis, dan kehidupan bawah lautnya.', 'Snorkeling
Diving
Island hopping
Menikmati pemandangan laut', -0.5, 130.5);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (3, 'Labuan Bajo', 'Nusa Tenggara Timur', 'Bahari', 2000000, 5000000, 3, 4, 'April - Oktober', 'Labuan Bajo menawarkan keindahan laut, pulau-pulau eksotis, serta pengalaman melihat komodo di habitat alaminya.', 'Mengunjungi Pulau Komodo
Snorkeling
Island hopping
Menikmati sunset', -8.487, 119.889);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (4, 'Ubud', 'Bali', 'Budaya', 1500000, 4000000, 3, 4, 'April - Oktober', 'Ubud dikenal sebagai salah satu pusat seni dan budaya Bali dengan suasana yang tenang, persawahan, seni tradisional, dan berbagai kuliner.', 'Mengunjungi tempat seni
Menikmati persawahan
Wisata kuliner
Mengunjungi pura', -8.5069, 115.2625);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (5, 'Candi Borobudur', 'Jawa Tengah', 'Budaya', 500000, 1500000, 1, 2, 'April - Oktober', 'Candi Borobudur merupakan salah satu destinasi budaya terkenal di Indonesia yang memiliki nilai sejarah dan arsitektur yang menarik.', 'Mengunjungi candi
Wisata sejarah
Fotografi
Menikmati pemandangan', -7.6079, 110.2038);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (6, 'Kepulauan Derawan', 'Kalimantan Timur', 'Bahari', 2000000, 4000000, 3, 4, 'Maret - Oktober', 'Kepulauan Derawan menawarkan pantai tropis, air laut yang jernih, serta berbagai aktivitas wisata bahari.', 'Snorkeling
Diving
Berenang
Menikmati pantai', 2.283, 118.243);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (7, 'Danau Toba', 'Sumatera Utara', 'Alam', 1000000, 3000000, 3, 4, 'Mei - September', 'Danau Toba merupakan danau vulkanik terbesar di Indonesia, dikelilingi budaya Batak dan pemandangan alam yang megah, dengan Pulau Samosir di tengahnya.', 'Mengunjungi Pulau Samosir
Menikmati pemandangan danau
Wisata budaya Batak
Berkeliling dengan perahu', 2.6845, 98.8756);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (8, 'Kawah Putih', 'Jawa Barat', 'Alam', 300000, 800000, 1, 2, 'April - Oktober', 'Kawah Putih adalah danau kawah vulkanik dengan air berwarna putih kehijauan yang unik, dikelilingi hutan pinus yang sejuk di dataran tinggi Bandung Selatan.', 'Menikmati kawah vulkanik
Fotografi
Trekking ringan
Menikmati udara sejuk pegunungan', -7.1661, 107.3999);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (9, 'Gili Trawangan', 'Nusa Tenggara Barat', 'Bahari', 1500000, 4000000, 3, 5, 'April - Oktober', 'Gili Trawangan adalah pulau kecil bebas kendaraan bermotor dengan pantai pasir putih, terumbu karang, dan suasana santai yang populer di kalangan wisatawan.', 'Snorkeling
Bersepeda keliling pulau
Menikmati sunset
Diving', -8.3495, 116.0367);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (10, 'Malioboro', 'DI Yogyakarta', 'Budaya', 500000, 1500000, 1, 2, 'Sepanjang Tahun', 'Malioboro adalah kawasan ikonik di Yogyakarta yang terkenal dengan pusat perbelanjaan, kuliner khas, dan suasana budaya Jawa yang kental.', 'Wisata kuliner
Belanja oleh-oleh khas
Menikmati suasana malam
Naik andong atau becak', -7.7925, 110.3654);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (11, 'Taman Nasional Bunaken', 'Sulawesi Utara', 'Bahari', 2000000, 5000000, 3, 5, 'Mei - Oktober', 'Taman Nasional Bunaken menawarkan ekosistem terumbu karang bawah laut yang sangat kaya, menjadikannya salah satu destinasi diving terbaik di Indonesia.', 'Diving
Snorkeling
Island hopping
Melihat kehidupan bawah laut', 1.6222, 124.7575);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (12, 'Wakatobi', 'Sulawesi Tenggara', 'Bahari', 3000000, 6000000, 4, 6, 'April - Oktober', 'Wakatobi merupakan surga bawah laut dengan keanekaragaman terumbu karang dan biota laut yang menjadikannya destinasi diving kelas dunia.', 'Diving
Snorkeling
Island hopping
Menikmati pantai', -5.3444, 123.7568);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (13, 'Tana Toraja', 'Sulawesi Selatan', 'Budaya', 1500000, 3500000, 3, 4, 'Juni - September', 'Tana Toraja terkenal dengan tradisi pemakaman unik, rumah adat Tongkonan, dan budaya leluhur yang masih terjaga hingga kini.', 'Mengunjungi situs pemakaman adat
Melihat rumah Tongkonan
Wisata budaya
Trekking pedesaan', -3.0875, 119.8241);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (14, 'Dataran Tinggi Dieng', 'Jawa Tengah', 'Alam', 500000, 1500000, 2, 3, 'Juni - September', 'Dataran Tinggi Dieng menawarkan pemandangan pegunungan, kawah vulkanik aktif, kompleks candi Hindu tertua di Jawa, serta fenomena embun es.', 'Mengunjungi kompleks candi
Melihat kawah vulkanik
Menikmati sunrise Bukit Sikunir
Wisata alam pegunungan', -7.201, 109.9147);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (15, 'Pulau Weh (Sabang)', 'Aceh', 'Bahari', 2000000, 4500000, 3, 5, 'Maret - Oktober', 'Pulau Weh adalah titik paling barat Indonesia dengan perairan jernih dan terumbu karang yang masih alami, populer untuk aktivitas menyelam.', 'Diving
Snorkeling
Mengunjungi Tugu Kilometer Nol
Menikmati pantai', 5.833, 95.3238);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (16, 'Pangandaran', 'Jawa Barat', 'Bahari', 500000, 1500000, 2, 3, 'April - Oktober', 'Pangandaran menawarkan pantai landai yang cocok untuk keluarga, cagar alam, serta pemandangan matahari terbit dan terbenam di satu lokasi yang sama.', 'Bersantai di pantai
Mengunjungi cagar alam
Menikmati sunrise dan sunset
Wisata kuliner seafood', -7.683, 108.6503);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (17, 'Karimunjawa', 'Jawa Tengah', 'Bahari', 1500000, 3500000, 3, 4, 'April - Oktober', 'Karimunjawa adalah gugusan kepulauan dengan laut jernih, terumbu karang, dan suasana tenang yang cocok untuk healing dari hiruk pikuk kota.', 'Snorkeling
Island hopping
Menikmati pantai
Melihat penangkaran hiu', -5.825, 110.437);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (18, 'Nusa Penida', 'Bali', 'Bahari', 1000000, 3000000, 2, 3, 'April - Oktober', 'Nusa Penida menawarkan tebing dramatis, pantai tersembunyi, dan spot foto ikonik seperti Kelingking Beach yang populer di media sosial.', 'Fotografi di tebing
Snorkeling
Island hopping
Mengunjungi pantai tersembunyi', -8.7274, 115.5444);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (19, 'Taman Nasional Kelimutu', 'Nusa Tenggara Timur', 'Alam', 1500000, 3500000, 3, 4, 'Juni - September', 'Taman Nasional Kelimutu terkenal dengan tiga danau kawah berwarna berbeda yang dapat berubah warna seiring waktu, fenomena alam yang unik.', 'Menikmati sunrise di puncak
Melihat tiga danau berwarna
Trekking ringan
Fotografi', -8.769, 121.817);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (20, 'Pulau Belitung', 'Kepulauan Bangka Belitung', 'Bahari', 1500000, 3500000, 3, 4, 'April - Oktober', 'Pulau Belitung dikenal dengan pantai berbatu granit besar, air laut jernih, dan menjadi lokasi syuting film Laskar Pelangi.', 'Island hopping
Snorkeling
Mengunjungi museum kata
Menikmati pantai berbatu granit', -2.741, 107.6465);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (21, 'Kawah Ijen', 'Jawa Timur', 'Alam', 700000, 1800000, 2, 3, 'April - Oktober', 'Kawah vulkanik terkenal dengan panorama pegunungan dan fenomena api biru yang menarik perhatian wisatawan.', 'Trekking
Sunrise
Fotografi
Menikmati kawah', -8.058, 114.242);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (22, 'Gunung Semeru', 'Jawa Timur', 'Alam', 1000000, 2500000, 3, 4, 'April - Oktober', 'Kawasan pegunungan dengan jalur pendakian dan panorama alam yang menarik bagi pencinta trekking.', 'Trekking
Fotografi
Sunrise
Menikmati pemandangan pegunungan', -8.107, 112.922);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (23, 'Gunung Merapi', 'Jawa Tengah', 'Alam', 500000, 1500000, 2, 3, 'April - Oktober', 'Destinasi pegunungan dengan panorama Gunung Merapi dan berbagai aktivitas wisata alam di sekitarnya.', 'Trekking
Sunrise
Fotografi
Jeep tour', -7.5407, 110.4457);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (24, 'Gunung Prau', 'Jawa Tengah', 'Alam', 400000, 1200000, 2, 3, 'April - September', 'Gunung dengan panorama matahari terbit dan hamparan pegunungan yang populer untuk pendakian singkat.', 'Trekking
Sunrise
Fotografi
Camping', -7.185, 109.925);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (25, 'Telaga Warna Dieng', 'Jawa Tengah', 'Alam', 300000, 900000, 1, 2, 'April - Oktober', 'Danau pegunungan dengan warna air yang menarik dan suasana sejuk khas dataran tinggi.', 'Fotografi
Trekking
Menikmati pemandangan
Santai', -7.216, 109.918);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (26, 'Goa Pindul', 'DI Yogyakarta', 'Alam', 400000, 1000000, 1, 2, 'April - Oktober', 'Wisata gua dengan pengalaman cave tubing dan suasana alam yang unik di kawasan Gunungkidul.', 'Trekking
Susur gua
Fotografi
Petualangan', -7.927, 110.65);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (27, 'Pantai Parangtritis', 'DI Yogyakarta', 'Bahari', 300000, 900000, 1, 2, 'April - Oktober', 'Pantai populer di selatan Yogyakarta dengan garis pantai luas dan suasana matahari terbenam.', 'Pantai
Sunset
Fotografi
Santai / Healing', -8.0256, 110.3292);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (28, 'Gunung Kidul Beach', 'DI Yogyakarta', 'Bahari', 400000, 1200000, 2, 3, 'April - Oktober', 'Kawasan pesisir dengan banyak pantai berpasir putih dan tebing yang cocok untuk eksplorasi.', 'Pantai
Fotografi
Snorkeling
Santai / Healing', -8.15, 110.6);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (29, 'Pantai Timang', 'DI Yogyakarta', 'Bahari', 500000, 1300000, 1, 2, 'April - Oktober', 'Pantai dengan tebing batu dan panorama laut yang cocok untuk wisata petualangan dan fotografi.', 'Pantai
Fotografi
Petualangan
Menikmati pemandangan', -8.176, 110.666);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (30, 'Keraton Yogyakarta', 'DI Yogyakarta', 'Budaya', 300000, 900000, 1, 2, 'Sepanjang Tahun', 'Kompleks budaya yang menjadi salah satu pusat sejarah dan tradisi Kesultanan Yogyakarta.', 'Budaya & Sejarah
Fotografi
Wisata sejarah
Kuliner', -7.8053, 110.3642);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (31, 'Prambanan', 'DI Yogyakarta', 'Budaya', 400000, 1200000, 1, 2, 'April - Oktober', 'Kompleks candi Hindu bersejarah dengan arsitektur yang menarik dan pertunjukan budaya.', 'Budaya & Sejarah
Fotografi
Wisata sejarah
Sunset', -7.752, 110.4915);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (32, 'Lawang Sewu', 'Jawa Tengah', 'Budaya', 300000, 800000, 1, 2, 'Sepanjang Tahun', 'Bangunan bersejarah di Semarang yang dikenal dengan arsitektur kolonial dan nilai sejarahnya.', 'Budaya & Sejarah
Fotografi
Wisata sejarah
Kuliner', -6.9838, 110.4101);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (33, 'Kota Lama Semarang', 'Jawa Tengah', 'Budaya', 300000, 900000, 1, 2, 'Sepanjang Tahun', 'Kawasan kota tua dengan bangunan bersejarah, kafe, dan spot fotografi yang menarik.', 'Fotografi
Budaya & Sejarah
Kuliner
Santai / Healing', -6.9683, 110.4266);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (34, 'Pantai Menganti', 'Jawa Tengah', 'Bahari', 400000, 1100000, 1, 2, 'April - Oktober', 'Pantai dengan tebing hijau dan panorama laut yang cocok untuk bersantai dan fotografi.', 'Pantai
Fotografi
Sunset
Santai / Healing', -7.744, 109.417);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (35, 'Dieng Sikunir', 'Jawa Tengah', 'Alam', 350000, 900000, 1, 2, 'Juni - September', 'Bukit populer untuk menikmati sunrise dengan panorama pegunungan di kawasan Dieng.', 'Sunrise
Trekking
Fotografi
Menikmati pemandangan', -7.242, 109.919);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (36, 'Batu Malang', 'Jawa Timur', 'Alam', 700000, 2000000, 2, 3, 'April - Oktober', 'Kota wisata pegunungan dengan udara sejuk dan beragam atraksi keluarga.', 'Fotografi
Kuliner
Santai / Healing
Menikmati pemandangan', -7.8833, 112.5333);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (37, 'Jatim Park', 'Jawa Timur', 'Budaya', 700000, 1800000, 1, 2, 'Sepanjang Tahun', 'Kawasan rekreasi edukatif dan keluarga dengan berbagai wahana dan museum.', 'Budaya & Sejarah
Fotografi
Santai / Healing
Kuliner', -7.883, 112.529);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (38, 'Taman Nasional Baluran', 'Jawa Timur', 'Alam', 600000, 1500000, 2, 3, 'April - Oktober', 'Kawasan konservasi dengan savana luas dan pemandangan alam yang khas di ujung timur Jawa.', 'Fotografi
Menikmati pemandangan
Sunrise
Trekking', -7.835, 114.389);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (39, 'Pantai Papuma', 'Jawa Timur', 'Bahari', 500000, 1300000, 1, 2, 'April - Oktober', 'Pantai dengan pasir putih dan formasi batu karang yang menarik untuk fotografi.', 'Pantai
Fotografi
Sunset
Santai / Healing', -8.373, 113.557);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (40, 'Teluk Hijau', 'Jawa Timur', 'Bahari', 500000, 1400000, 2, 3, 'April - Oktober', 'Pantai tersembunyi dengan air laut kehijauan dan suasana alam yang masih asri.', 'Pantai
Trekking
Fotografi
Santai / Healing', -8.55, 113.99);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (41, 'Kawah Wurung', 'Jawa Timur', 'Alam', 500000, 1200000, 2, 3, 'April - Oktober', 'Perbukitan hijau dengan lanskap terbuka yang cocok untuk fotografi dan trekking ringan.', 'Trekking
Fotografi
Sunrise
Menikmati pemandangan', -7.94, 114.05);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (42, 'Pantai Kuta Bali', 'Bali', 'Bahari', 1000000, 3000000, 2, 4, 'April - Oktober', 'Pantai populer dengan suasana santai, matahari terbenam, dan berbagai pilihan kuliner.', 'Pantai
Sunset
Kuliner
Santai / Healing', -8.7185, 115.1686);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (43, 'Tanah Lot', 'Bali', 'Budaya', 1000000, 3000000, 1, 2, 'April - Oktober', 'Pura di atas batu karang dengan panorama laut dan matahari terbenam yang terkenal.', 'Budaya & Sejarah
Sunset
Fotografi
Menikmati pemandangan', -8.6212, 115.0868);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (44, 'Tegallalang', 'Bali', 'Alam', 1000000, 2500000, 1, 2, 'April - Oktober', 'Persawahan bertingkat yang menawarkan panorama hijau dan suasana pedesaan Bali.', 'Fotografi
Trekking
Santai / Healing
Kuliner', -8.4315, 115.2792);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (45, 'Pura Ulun Danu Beratan', 'Bali', 'Budaya', 1000000, 2800000, 1, 2, 'April - Oktober', 'Pura ikonik di tepi Danau Beratan dengan suasana sejuk dan panorama pegunungan.', 'Budaya & Sejarah
Fotografi
Menikmati pemandangan
Santai / Healing', -8.275, 115.1668);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (46, 'Nusa Lembongan', 'Bali', 'Bahari', 1500000, 4000000, 3, 4, 'April - Oktober', 'Pulau kecil dengan pantai, tebing, dan perairan jernih yang cocok untuk wisata bahari.', 'Snorkeling
Diving
Island Hopping
Pantai', -8.674, 115.45);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (47, 'Nusa Ceningan', 'Bali', 'Bahari', 1500000, 3500000, 2, 4, 'April - Oktober', 'Pulau kecil di dekat Nusa Lembongan dengan panorama laut dan suasana santai.', 'Snorkeling
Pantai
Fotografi
Santai / Healing', -8.695, 115.44);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (48, 'Amed', 'Bali', 'Bahari', 1500000, 3500000, 3, 5, 'April - Oktober', 'Kawasan pesisir Bali timur dengan terumbu karang dan suasana desa nelayan.', 'Diving
Snorkeling
Pantai
Sunrise', -8.333, 115.65);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (49, 'Menjangan', 'Bali', 'Bahari', 1500000, 4000000, 2, 4, 'April - Oktober', 'Pulau di kawasan Bali Barat yang dikenal dengan perairan jernih dan spot diving.', 'Diving
Snorkeling
Island Hopping
Pantai', -8.093, 114.497);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (50, 'Sidemen', 'Bali', 'Alam', 1000000, 2800000, 2, 3, 'April - Oktober', 'Kawasan pedesaan Bali dengan sawah, bukit, dan suasana tenang untuk melepas penat.', 'Trekking
Fotografi
Santai / Healing
Kuliner', -8.47, 115.44);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (51, 'Kintamani', 'Bali', 'Alam', 1000000, 2500000, 1, 2, 'April - Oktober', 'Dataran tinggi dengan panorama Gunung dan Danau Batur serta udara yang sejuk.', 'Sunrise
Fotografi
Menikmati pemandangan
Kuliner', -8.25, 115.33);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (52, 'Danau Batur', 'Bali', 'Alam', 1000000, 2500000, 1, 2, 'April - Oktober', 'Danau vulkanik di kawasan Kintamani dengan panorama pegunungan dan desa sekitar.', 'Fotografi
Menikmati pemandangan
Trekking
Santai / Healing', -8.25, 115.38);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (53, 'Gili Air', 'Nusa Tenggara Barat', 'Bahari', 1500000, 3500000, 3, 5, 'April - Oktober', 'Pulau tropis dengan suasana santai, pantai berpasir putih, dan perairan jernih.', 'Snorkeling
Diving
Pantai
Santai / Healing', -8.35, 116.06);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (54, 'Gili Meno', 'Nusa Tenggara Barat', 'Bahari', 1500000, 3500000, 3, 5, 'April - Oktober', 'Pulau tenang dengan pantai indah dan spot snorkeling yang cocok untuk liburan santai.', 'Snorkeling
Pantai
Diving
Santai / Healing', -8.35, 116.06);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (55, 'Gunung Rinjani', 'Nusa Tenggara Barat', 'Alam', 2000000, 4500000, 3, 5, 'April - Oktober', 'Gunung dengan jalur pendakian menantang dan panorama Danau Segara Anak.', 'Trekking
Sunrise
Fotografi
Camping', -8.411, 116.457);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (56, 'Pantai Tanjung Aan', 'Nusa Tenggara Barat', 'Bahari', 800000, 2000000, 2, 3, 'April - Oktober', 'Pantai berpasir putih dengan air jernih dan suasana tropis di kawasan Lombok.', 'Pantai
Fotografi
Snorkeling
Santai / Healing', -8.9, 116.32);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (57, 'Sembalun', 'Nusa Tenggara Barat', 'Alam', 1000000, 2500000, 2, 3, 'April - Oktober', 'Lembah pegunungan dengan panorama bukit dan udara sejuk di kaki Rinjani.', 'Trekking
Fotografi
Sunrise
Santai / Healing', -8.369, 116.533);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (58, 'Pulau Moyo', 'Nusa Tenggara Barat', 'Bahari', 2000000, 5000000, 3, 5, 'April - Oktober', 'Pulau dengan air laut jernih, air terjun, dan suasana alam yang relatif tenang.', 'Snorkeling
Diving
Island Hopping
Trekking', -8.218, 117.57);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (59, 'Taman Nasional Komodo', 'Nusa Tenggara Timur', 'Alam', 2500000, 6000000, 3, 5, 'April - Oktober', 'Kawasan konservasi dengan komodo, perbukitan, pantai, dan panorama kepulauan yang khas.', 'Trekking
Island Hopping
Fotografi
Menikmati pemandangan', -8.65, 119.5);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (60, 'Pulau Padar', 'Nusa Tenggara Timur', 'Alam', 2000000, 5000000, 2, 4, 'April - Oktober', 'Pulau dengan bukit ikonik dan panorama tiga teluk yang menjadi spot fotografi populer.', 'Trekking
Sunrise
Fotografi
Island Hopping', -8.654, 119.614);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (61, 'Pink Beach Lombok', 'Nusa Tenggara Barat', 'Bahari', 1000000, 2500000, 2, 3, 'April - Oktober', 'Pantai dengan pasir bernuansa merah muda dan air laut jernih yang menarik untuk fotografi.', 'Pantai
Snorkeling
Fotografi
Santai / Healing', -8.86, 116.52);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (62, 'Sumba', 'Nusa Tenggara Timur', 'Budaya', 2000000, 4500000, 4, 6, 'April - Oktober', 'Pulau dengan budaya Marapu, rumah adat, perbukitan, dan pantai yang khas.', 'Budaya & Sejarah
Fotografi
Trekking
Pantai', -9.65, 120.25);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (63, 'Waingapu', 'Nusa Tenggara Timur', 'Budaya', 1500000, 3500000, 3, 5, 'April - Oktober', 'Kawasan Sumba Timur dengan desa adat, tenun, dan lanskap savana.', 'Budaya & Sejarah
Fotografi
Trekking
Menikmati pemandangan', -9.656, 120.264);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (64, 'Pulau Alor', 'Nusa Tenggara Timur', 'Bahari', 2000000, 4500000, 4, 6, 'April - Oktober', 'Kepulauan dengan terumbu karang, pantai, dan kehidupan bawah laut yang menarik.', 'Diving
Snorkeling
Island Hopping
Pantai', -8.26, 124.54);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (65, 'Morotai', 'Maluku Utara', 'Bahari', 2000000, 4500000, 4, 6, 'April - Oktober', 'Pulau dengan pantai tropis, sejarah Perang Dunia II, dan perairan yang jernih.', 'Snorkeling
Diving
Budaya & Sejarah
Island Hopping', 2.33, 128.33);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (66, 'Ternate', 'Maluku Utara', 'Budaya', 1500000, 3500000, 3, 5, 'April - Oktober', 'Kota pulau dengan gunung api, benteng sejarah, dan panorama laut.', 'Budaya & Sejarah
Trekking
Fotografi
Kuliner', 0.79, 127.38);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (67, 'Tidore', 'Maluku Utara', 'Budaya', 1500000, 3500000, 3, 5, 'April - Oktober', 'Pulau dengan sejarah kesultanan, benteng, dan lanskap gunung serta laut.', 'Budaya & Sejarah
Fotografi
Trekking
Menikmati pemandangan', 0.68, 127.4);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (68, 'Ora Beach', 'Maluku', 'Bahari', 2000000, 5000000, 4, 6, 'April - Oktober', 'Pantai tropis dengan air jernih dan penginapan yang berada dekat dengan laut.', 'Snorkeling
Diving
Pantai
Santai / Healing', -3.04, 129.48);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (69, 'Banda Neira', 'Maluku', 'Budaya', 2000000, 4500000, 4, 6, 'April - Oktober', 'Kepulauan bersejarah dengan benteng, rempah-rempah, dan pemandangan laut yang indah.', 'Budaya & Sejarah
Diving
Fotografi
Kuliner', -4.523, 129.9);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (70, 'Ambon', 'Maluku', 'Bahari', 1500000, 3500000, 3, 5, 'April - Oktober', 'Kota kepulauan dengan pantai, teluk, kuliner, dan sejarah yang beragam.', 'Pantai
Kuliner
Snorkeling
Budaya & Sejarah', -3.695, 128.1814);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (71, 'Wakatobi Hoga', 'Sulawesi Tenggara', 'Bahari', 2500000, 5000000, 4, 6, 'April - Oktober', 'Pulau kecil dengan pasir putih dan perairan jernih yang cocok untuk eksplorasi bawah laut.', 'Diving
Snorkeling
Island Hopping
Pantai', -5.47, 123.76);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (72, 'Togean Islands', 'Sulawesi Tengah', 'Bahari', 2000000, 4500000, 4, 6, 'April - Oktober', 'Kepulauan tropis dengan laguna, terumbu karang, dan suasana pulau yang tenang.', 'Snorkeling
Diving
Island Hopping
Santai / Healing', -0.38, 121.7);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (73, 'Bantimurung', 'Sulawesi Selatan', 'Alam', 500000, 1500000, 1, 2, 'April - Oktober', 'Kawasan karst dan air terjun yang terkenal dengan keanekaragaman kupu-kupu.', 'Trekking
Fotografi
Menikmati air terjun
Menikmati pemandangan', -5.017, 119.672);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (74, 'Rammang-Rammang', 'Sulawesi Selatan', 'Alam', 500000, 1500000, 1, 2, 'April - Oktober', 'Kawasan karst dengan sungai dan perbukitan batu yang cocok untuk wisata alam dan fotografi.', 'Fotografi
Island Hopping
Trekking
Menikmati pemandangan', -4.938, 119.615);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (75, 'Makassar', 'Sulawesi Selatan', 'Budaya', 800000, 2000000, 2, 3, 'Sepanjang Tahun', 'Kota pesisir dengan kuliner khas, benteng bersejarah, dan akses menuju berbagai destinasi Sulawesi Selatan.', 'Kuliner
Budaya & Sejarah
Fotografi
Pantai', -5.1477, 119.4327);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (76, 'Toraja Utara', 'Sulawesi Selatan', 'Budaya', 1500000, 3500000, 3, 5, 'Juni - September', 'Wilayah budaya Toraja dengan rumah adat, lanskap pegunungan, dan tradisi yang kuat.', 'Budaya & Sejarah
Trekking
Fotografi
Kuliner', -2.97, 119.9);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (77, 'Bunaken Siladen', 'Sulawesi Utara', 'Bahari', 2000000, 5000000, 3, 5, 'Mei - Oktober', 'Pulau kecil di kawasan Bunaken dengan pantai dan spot snorkeling serta diving.', 'Diving
Snorkeling
Island Hopping
Pantai', -1.61, 124.79);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (78, 'Likupang', 'Sulawesi Utara', 'Bahari', 1000000, 3000000, 2, 4, 'April - Oktober', 'Kawasan pesisir dengan pantai tropis dan air laut jernih di Sulawesi Utara.', 'Pantai
Snorkeling
Fotografi
Santai / Healing', 1.73, 125.06);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (79, 'Tomohon', 'Sulawesi Utara', 'Alam', 1000000, 2500000, 2, 3, 'April - Oktober', 'Kota sejuk di pegunungan dengan danau, bunga, dan panorama Gunung Lokon.', 'Trekking
Fotografi
Kuliner
Menikmati pemandangan', 1.32, 124.84);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (80, 'Taman Laut Tumbak', 'Sulawesi Utara', 'Bahari', 1500000, 3500000, 3, 5, 'April - Oktober', 'Kawasan pesisir dengan terumbu karang dan pulau kecil yang cocok untuk wisata bahari.', 'Snorkeling
Diving
Island Hopping
Pantai', 0.96, 124.77);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (81, 'Danau Poso', 'Sulawesi Tengah', 'Alam', 1000000, 2500000, 3, 5, 'April - Oktober', 'Danau luas dengan air jernih dan panorama pegunungan di sekitarnya.', 'Fotografi
Menikmati pemandangan
Santai / Healing
Trekking', -1.75, 120.65);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (82, 'Lore Lindu', 'Sulawesi Tengah', 'Alam', 1000000, 2500000, 3, 5, 'April - Oktober', 'Taman nasional dengan hutan, danau, satwa, dan peninggalan megalit yang menarik.', 'Trekking
Fotografi
Budaya & Sejarah
Menikmati pemandangan', -1.33, 120.18);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (83, 'Tanjung Bira', 'Sulawesi Selatan', 'Bahari', 1000000, 2500000, 2, 4, 'April - Oktober', 'Pantai berpasir putih dengan air biru jernih dan suasana pesisir yang santai.', 'Pantai
Snorkeling
Fotografi
Sunset', -5.612, 120.46);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (84, 'Bira Bulukumba', 'Sulawesi Selatan', 'Budaya', 1000000, 2500000, 2, 4, 'April - Oktober', 'Kawasan pesisir yang juga terkenal dengan tradisi pembuatan kapal Phinisi.', 'Budaya & Sejarah
Pantai
Fotografi
Kuliner', -5.55, 120.42);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (85, 'Labengki', 'Sulawesi Tenggara', 'Bahari', 2000000, 4500000, 3, 5, 'April - Oktober', 'Kepulauan dengan teluk kecil, laguna, dan perairan jernih yang cocok untuk eksplorasi.', 'Snorkeling
Island Hopping
Pantai
Fotografi', -3.95, 122.68);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (86, 'Pulau Hoga', 'Sulawesi Tenggara', 'Bahari', 2000000, 4500000, 4, 6, 'April - Oktober', 'Pulau dengan pantai putih dan terumbu karang yang cocok untuk snorkeling serta diving.', 'Snorkeling
Diving
Pantai
Santai / Healing', -5.47, 123.76);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (87, 'Danau Sentani', 'Papua', 'Alam', 1500000, 3500000, 3, 5, 'April - Oktober', 'Danau luas dekat Jayapura dengan pulau-pulau kecil dan budaya masyarakat setempat.', 'Fotografi
Island Hopping
Budaya & Sejarah
Menikmati pemandangan', -2.61, 140.57);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (88, 'Jayapura', 'Papua', 'Budaya', 1500000, 3500000, 3, 5, 'Sepanjang Tahun', 'Kota pesisir dengan teluk, pantai, dan berbagai lokasi bersejarah di Papua.', 'Pantai
Budaya & Sejarah
Kuliner
Fotografi', -2.5337, 140.7181);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (89, 'Lembah Baliem', 'Papua Pegunungan', 'Budaya', 2500000, 5500000, 4, 7, 'Juni - Agustus', 'Lembah pegunungan dengan lanskap alam dan tradisi masyarakat yang khas.', 'Budaya & Sejarah
Trekking
Fotografi
Menikmati pemandangan', -4.083, 138.95);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (90, 'Teluk Cenderawasih', 'Papua Barat', 'Bahari', 2500000, 6000000, 4, 7, 'April - Oktober', 'Kawasan laut dengan pulau tropis dan kesempatan melihat keanekaragaman hayati laut.', 'Diving
Snorkeling
Island Hopping
Pantai', -2.3, 135.3);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (91, 'Misool', 'Papua Barat', 'Bahari', 3500000, 7000000, 5, 7, 'Oktober - April', 'Kepulauan dengan laguna, karang, dan pulau-pulau batu yang terkenal di Raja Ampat.', 'Diving
Snorkeling
Island Hopping
Fotografi', -1.87, 130.02);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (92, 'Wayag', 'Papua Barat', 'Bahari', 3500000, 7000000, 5, 7, 'Oktober - April', 'Gugusan pulau karst dengan panorama laut yang ikonik dan cocok untuk island hopping.', 'Island Hopping
Fotografi
Snorkeling
Trekking', -0.56, 129.9);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (93, 'Bukit Lawang', 'Sumatera Utara', 'Alam', 1000000, 2500000, 2, 4, 'April - Oktober', 'Kawasan hutan yang menjadi pintu masuk untuk menikmati alam dan melihat satwa di habitatnya.', 'Trekking
Fotografi
Menikmati pemandangan
Petualangan', 3.55, 98.08);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (94, 'Berastagi', 'Sumatera Utara', 'Alam', 800000, 2000000, 2, 3, 'April - Oktober', 'Kota dataran tinggi dengan udara sejuk, perkebunan, dan panorama pegunungan.', 'Trekking
Fotografi
Kuliner
Santai / Healing', 3.194, 98.51);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (95, 'Pulau Samosir', 'Sumatera Utara', 'Budaya', 1000000, 2500000, 2, 4, 'Mei - September', 'Pulau di tengah Danau Toba dengan desa tradisional dan budaya Batak yang kuat.', 'Budaya & Sejarah
Fotografi
Berkeliling pulau
Kuliner', 2.67, 98.86);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (96, 'Bukittinggi', 'Sumatera Barat', 'Budaya', 800000, 2000000, 2, 3, 'Sepanjang Tahun', 'Kota dataran tinggi dengan Jam Gadang, kuliner Minang, dan akses ke berbagai objek wisata alam.', 'Budaya & Sejarah
Kuliner
Fotografi
Menikmati pemandangan', -0.305, 100.369);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (97, 'Ngarai Sianok', 'Sumatera Barat', 'Alam', 500000, 1500000, 1, 2, 'Sepanjang Tahun', 'Lembah hijau dengan tebing tinggi yang cocok untuk menikmati panorama dan fotografi.', 'Fotografi
Trekking
Menikmati pemandangan
Santai / Healing', -0.305, 100.365);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (98, 'Lembah Harau', 'Sumatera Barat', 'Alam', 600000, 1500000, 1, 2, 'April - Oktober', 'Lembah dengan tebing batu dan air terjun yang menawarkan suasana alam yang sejuk.', 'Trekking
Fotografi
Menikmati air terjun
Santai / Healing', -0.11, 100.66);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (99, 'Mentawai', 'Sumatera Barat', 'Bahari', 2500000, 5500000, 4, 7, 'April - Oktober', 'Kepulauan dengan pantai tropis dan ombak yang terkenal di kalangan peselancar.', 'Pantai
Surfing
Island Hopping
Santai / Healing', -2.0, 99.7);
INSERT INTO destinations (id, name, province, category, budget_min, budget_max, duration_min, duration_max, best_time, description, activities_raw, latitude, longitude) VALUES (100, 'Pesisir Selatan', 'Sumatera Barat', 'Bahari', 1000000, 2500000, 2, 4, 'April - Oktober', 'Kawasan pesisir dengan pulau-pulau kecil dan pantai yang menarik untuk eksplorasi.', 'Pantai
Island Hopping
Snorkeling
Fotografi', -1.5, 100.9);

SELECT COUNT(*) AS total_destinations FROM destinations;
SELECT id, name, province, category FROM destinations ORDER BY id;
