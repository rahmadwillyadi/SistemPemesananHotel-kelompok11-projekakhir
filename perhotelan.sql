CREATE DATABASE IF NOT EXISTS db_hotelpbd;
USE db_hotelpbd;

CREATE TABLE admin (
id_admin INT AUTO_INCREMENT PRIMARY KEY,
nama VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
kata_sandi VARCHAR(255) NOT NULL,
dibuat_pada DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pelanggan (
id_pelanggan INT AUTO_INCREMENT PRIMARY KEY,
nama VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
kata_sandi VARCHAR(255) NOT NULL,
dibuat_pada DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hotel (
id_hotel INT AUTO_INCREMENT PRIMARY KEY,
nama_hotel VARCHAR(150) NOT NULL,
alamat TEXT NOT NULL,
kota VARCHAR(100) NOT NULL,
peringkat_bintang INT DEFAULT 3,
dibuat_pada DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tipe_kamar (
id_tipe_kamar INT AUTO_INCREMENT PRIMARY KEY,
id_hotel INT NOT NULL,
nama_tipe ENUM('Standar', 'Deluxe', 'Suite') NOT NULL,
harga_per_malam DECIMAL(10,2) NOT NULL,
kapasitas INT DEFAULT 2,
FOREIGN KEY (id_hotel) REFERENCES hotel(id_hotel) ON DELETE CASCADE
);

CREATE TABLE kamar (
id_kamar INT AUTO_INCREMENT PRIMARY KEY,
id_tipe_kamar INT NOT NULL,
nomor_kamar VARCHAR(10) NOT NULL,
status ENUM('Tersedia', 'Terisi', 'Maintenance') DEFAULT 'Tersedia',
FOREIGN KEY (id_tipe_kamar) REFERENCES tipe_kamar(id_tipe_kamar) ON DELETE CASCADE
);

CREATE TABLE pemesanan (
id_pemesanan INT AUTO_INCREMENT PRIMARY KEY,
id_pelanggan INT NOT NULL,
waktu_pesan DATETIME DEFAULT CURRENT_TIMESTAMP,
status ENUM('Menunggu', 'Dikonfirmasi', 'Dibatalkan', 'Selesai') DEFAULT 'Menunggu',
catatan_umum TEXT,
FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan) ON DELETE RESTRICT
);

CREATE TABLE detail_pemesanan (
id_detail INT AUTO_INCREMENT PRIMARY KEY,
id_pemesanan INT NOT NULL,
id_kamar INT NOT NULL,
tanggal_masuk DATE NOT NULL,
tanggal_keluar DATE NOT NULL,
jumlah_tamu INT NOT NULL,
subtotal_harga DECIMAL(10,2) NOT NULL,
FOREIGN KEY (id_pemesanan) REFERENCES pemesanan(id_pemesanan) ON DELETE CASCADE,
FOREIGN KEY (id_kamar) REFERENCES kamar(id_kamar) ON DELETE RESTRICT
);

CREATE TABLE pembayaran (
id_pembayaran INT AUTO_INCREMENT PRIMARY KEY,
id_pemesanan INT NOT NULL,
id_admin INT NULL,
jumlah_bayar DECIMAL(10,2) NOT NULL,
metode_pembayaran ENUM('Transfer Bank', 'Kartu Kredit', 'E-Wallet', 'Tunai') NOT NULL,
status_pembayaran ENUM('Menunggu', 'Sukses', 'Gagal', 'Dikembalikan') DEFAULT 'Menunggu',
tanggal_pembayaran DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (id_pemesanan) REFERENCES pemesanan(id_pemesanan) ON DELETE RESTRICT,
FOREIGN KEY (id_admin) REFERENCES admin(id_admin) ON DELETE SET NULL
);

INSERT INTO admin (id_admin, nama, email, kata_sandi) VALUES
(1, 'Fahrul Admin', 'admin1@hotel.com', 'admin123'),
(2, 'Rahmad Admin', 'admin2@hotel.com', 'admin123'),
(3, 'Mustofa Admin', 'admin3@hotel.com', 'admin123'),
(4, 'Anang Admin', 'admin4@hotel.com', 'admin123'),
(5, 'Fasial Admin', 'admin5@hotel.com', 'admin123'),
(6, 'Wildan Admin', 'admin6@hotel.com', 'admin123'),
(7, 'Irwan Admin', 'admin7@hotel.com', 'admin123'),
(8, 'Kafka Admin', 'admin8@hotel.com', 'admin123'),
(9, 'Iqbal Admin', 'admin9@hotel.com', 'admin123'),
(10, 'Adriyan Admin', 'admin10@hotel.com', 'admin123');

INSERT INTO pelanggan (id_pelanggan, nama, email, kata_sandi) VALUES
(1, 'Andi Wijaya', 'andi@hotel.com', 'user123'), (2, 'Rina Melati', 'rina@hotel.com', 'user123'),
(3, 'Budi Santoso', 'budi@hotel.com', 'user123'), (4, 'Maya Sari', 'maya@hotel.com', 'user123'),
(5, 'Joko Anwar', 'joko@hotel.com', 'user123'), (6, 'Dian Sastro', 'dian@hotel.com', 'user123'),
(7, 'Kevin Sanjaya', 'kevin@hotel.com', 'user123'), (8, 'Reza Rahadian', 'reza@hotel.com', 'user123'),
(9, 'Agnes Monica', 'agnes@hotel.com', 'user123'), (10, 'Luna Maya', 'luna@hotel.com', 'user123'),
(11, 'Tulus', 'tulus@hotel.com', 'user123'), (12, 'Raisa Andriana', 'raisa@hotel.com', 'user123'),
(13, 'Ariel Noah', 'ariel@hotel.com', 'user123'), (14, 'Maudy Ayunda', 'maudy@hotel.com', 'user123'),
(15, 'Iqbaal Ramadhan', 'iqbaal@hotel.com', 'user123'), (16, 'Chelsea Islan', 'chelsea@hotel.com', 'user123'),
(17, 'Tara Basro', 'tara@hotel.com', 'user123'), (18, 'Nicholas Saputra', 'nicholas@hotel.com', 'user123'),
(19, 'Vidi Aldiano', 'vidi@hotel.com', 'user123'), (20, 'Isyana Sarasvati', 'isyana@hotel.com', 'user123'),
(21, 'Afgansyah Reza', 'afgan@hotel.com', 'user123'), (22, 'Yura Yunita', 'yura@hotel.com', 'user123'),
(23, 'Chicco Jerikho', 'chicco@hotel.com', 'user123'), (24, 'Rio Dewanto', 'rio@hotel.com', 'user123'),
(25, 'Putri Marino', 'putri@hotel.com', 'user123');

INSERT INTO hotel (id_hotel, nama_hotel, alamat, kota, peringkat_bintang) VALUES
(1, 'JW Marriott Surabaya', 'Jl. Embong Malang No.85', 'Surabaya', 5),
(2, 'Hotel Majapahit', 'Jl. Tunjungan No.65', 'Surabaya', 5),
(3, 'Aston Inn', 'Jl. Jemursari No.111', 'Surabaya', 3),
(4, 'Harris Hotel', 'Jl. Bangka No.8', 'Surabaya', 4),
(5, 'Bumi Surabaya City Resort', 'Jl. Jend. Basuki Rakhmat No.106', 'Surabaya', 5),
(6, 'Novotel Samator', 'Jl. Kedung Baruk No.26', 'Surabaya', 4),
(7, 'Wyndham Surabaya', 'Jl. Basuki Rahmat No.67', 'Surabaya', 5),
(8, 'Vasa Hotel', 'Jl. HR Muhammad No.31', 'Surabaya', 5),
(9, 'Grand Darmo Suite', 'Jl. Progo No.1', 'Surabaya', 4),
(10, 'Crown Prince Hotel', 'Jl. Basuki Rahmat No.123', 'Surabaya', 4),
(11, 'Sahid Surabaya', 'Jl. Sumatera No.1', 'Surabaya', 3),
(12, 'Elmi Hotel', 'Jl. Panglima Sudirman No.42', 'Surabaya', 3),
(13, 'Pop! Hotel Gubeng', 'Jl. Bangka No.8-15', 'Surabaya', 2),
(14, 'G Suites Hotel', 'Jl. Raya Gubeng No.43', 'Surabaya', 3),
(15, 'Mercure Grand Mirama', 'Jl. Raya Darmo No.68', 'Surabaya', 4),
(16, 'Swiss-Belinn Tunjungan', 'Jl. Tunjungan No.101', 'Surabaya', 3),
(17, 'Zest Hotel Jemursari', 'Jl. Raya Prapen No.266', 'Surabaya', 2),
(18, 'Best Western Papilio', 'Jl. Ahmad Yani No.176', 'Surabaya', 4),
(19, 'Yello Hotel Jemursari', 'Jl. Raya Jemursari No.176', 'Surabaya', 3);

INSERT INTO tipe_kamar (id_tipe_kamar, id_hotel, nama_tipe, harga_per_malam, kapasitas) VALUES
(1, 1, 'Deluxe', 1500000, 4), (2, 1, 'Suite', 3500000, 4),
(3, 2, 'Standar', 700000, 2), (4, 3, 'Deluxe', 1200000, 2),
(5, 4, 'Suite', 2000000, 2), (6, 5, 'Deluxe', 1600000, 2),
(7, 6, 'Standar', 800000, 2), (8, 7, 'Suite', 2500000, 4),
(9, 8, 'Deluxe', 1400000, 2), (10, 9, 'Standar', 600000, 2),
(11, 10, 'Standar', 650000, 2), (12, 11, 'Standar', 500000, 2),
(13, 12, 'Standar', 550000, 2), (14, 13, 'Standar', 400000, 2),
(15, 14, 'Standar', 450000, 2), (16, 15, 'Deluxe', 1100000, 2),
(17, 16, 'Standar', 500000, 2), (18, 17, 'Standar', 400000, 2),
(19, 18, 'Deluxe', 1300000, 2), (20, 19, 'Standar', 450000, 2);

INSERT INTO kamar (id_kamar, id_tipe_kamar, nomor_kamar, status) VALUES
(1, 1, '101', 'Terisi'), (2, 1, '102', 'Tersedia'),
(3, 2, 'VIP-1', 'Terisi'), (4, 3, '201', 'Tersedia'),
(5, 4, '301', 'Maintenance'), (6, 5, '401', 'Terisi');

INSERT INTO kamar (id_tipe_kamar, nomor_kamar, status) VALUES
(1, '103', 'Terisi'), (1, '104', 'Terisi'), (1, '105', 'Tersedia'), (1, '106', 'Terisi'), (1, '107', 'Maintenance'), (1, '108', 'Terisi'), 
(2, 'VIP-2', 'Terisi'), (2, 'VIP-3', 'Tersedia'), (2, 'VIP-4', 'Terisi'), (2, 'VIP-5', 'Terisi'), (2, 'VIP-6', 'Maintenance'), (2, 'VIP-7', 'Terisi'),
(3, '202', 'Terisi'), (3, '203', 'Terisi'), (3, '204', 'Tersedia'), (3, '205', 'Maintenance'), (3, '206', 'Terisi'), 
(3, '207', 'Terisi'), (3, '208', 'Tersedia'), (3, '209', 'Terisi'), (3, '210', 'Terisi'),
(4, '302', 'Terisi'), (4, '303', 'Tersedia'), (4, '304', 'Terisi'), (4, '305', 'Terisi'), (4, '306', 'Tersedia'), 
(4, '307', 'Maintenance'), (4, '308', 'Terisi'), (4, '309', 'Tersedia'), (4, '310', 'Terisi'),
(5, '402', 'Terisi'), (5, '403', 'Terisi'), (5, '404', 'Tersedia'), (5, '405', 'Terisi'), (5, '406', 'Maintenance'), 
(5, '407', 'Terisi'), (5, '408', 'Terisi'), (5, '409', 'Tersedia'), (5, '410', 'Terisi'),
(6, '501', 'Terisi'), (6, '502', 'Terisi'), (6, '503', 'Tersedia'), (6, '504', 'Terisi'), (6, '505', 'Terisi'), (6, '506', 'Tersedia'), 
(6, '507', 'Terisi'), (6, '508', 'Maintenance'), (6, '509', 'Terisi'), (6, '510', 'Tersedia'), (6, '511', 'Terisi'), (6, '512', 'Terisi'),
(7, '601', 'Terisi'), (7, '602', 'Tersedia'), (7, '603', 'Terisi'), (7, '604', 'Terisi'), (7, '605', 'Maintenance'),
(7, '606', 'Terisi'), (7, '607', 'Terisi'), (7, '608', 'Tersedia'), (7, '609', 'Terisi'), (7, '610', 'Tersedia'),
(8, '701', 'Terisi'), (8, '702', 'Terisi'), (8, '703', 'Tersedia'), (8, '704', 'Terisi'), (8, '705', 'Terisi'),
(8, '706', 'Tersedia'), (8, '707', 'Terisi'), (8, '708', 'Maintenance'), (8, '709', 'Terisi'), (8, '710', 'Tersedia'),
(8, '711', 'Terisi'), (8, '712', 'Terisi'), (8, '713', 'Tersedia'), (8, '714', 'Terisi'), (8, '715', 'Terisi'),
(9, '801', 'Terisi'), (9, '802', 'Terisi'), (9, '803', 'Tersedia'), (9, '804', 'Terisi'), (9, '805', 'Tersedia'),
(9, '806', 'Terisi'), (9, '807', 'Terisi'), (9, '808', 'Maintenance'), (9, '809', 'Terisi'), (9, '810', 'Tersedia'),
(10, '901', 'Terisi'), (10, '902', 'Tersedia'), (10, '903', 'Terisi'), (10, '904', 'Maintenance'), (10, '905', 'Terisi'),
(10, '906', 'Tersedia'), (10, '907', 'Terisi'), (10, '908', 'Terisi'), (10, '909', 'Tersedia'), (10, '910', 'Terisi'),
(11, '1001', 'Terisi'), (11, '1002', 'Terisi'), (11, '1003', 'Tersedia'), (11, '1004', 'Terisi'), (11, '1005', 'Maintenance'),
(11, '1006', 'Terisi'), (11, '1007', 'Terisi'), (11, '1008', 'Tersedia'), (11, '1009', 'Terisi'), (11, '1010', 'Tersedia'), (11, '1011', 'Terisi'),
(12, '1101', 'Terisi'), (12, '1102', 'Tersedia'), (12, '1103', 'Terisi'), (12, '1104', 'Terisi'), (12, '1105', 'Maintenance'),
(12, '1106', 'Terisi'), (12, '1107', 'Terisi'), (12, '1108', 'Tersedia'), (12, '1109', 'Terisi'), (12, '1110', 'Tersedia'),
(13, '1201', 'Tersedia'), (13, '1202', 'Terisi'), (13, '1203', 'Terisi'), (13, '1204', 'Tersedia'), (13, '1205', 'Terisi'),
(13, '1206', 'Maintenance'), (13, '1207', 'Terisi'), (13, '1208', 'Terisi'), (13, '1209', 'Tersedia'), (13, '1210', 'Terisi'),
(14, '1301', 'Terisi'), (14, '1302', 'Terisi'), (14, '1303', 'Tersedia'), (14, '1304', 'Terisi'), (14, '1305', 'Maintenance'),
(14, '1306', 'Terisi'), (14, '1307', 'Tersedia'), (14, '1308', 'Terisi'), (14, '1309', 'Terisi'), (14, '1310', 'Tersedia'),
(15, '1401', 'Terisi'), (15, '1402', 'Tersedia'), (15, '1403', 'Terisi'), (15, '1404', 'Terisi'), (15, '1405', 'Maintenance'),
(15, '1406', 'Terisi'), (15, '1407', 'Terisi'), (15, '1408', 'Tersedia'), (15, '1409', 'Terisi'), (15, '1410', 'Terisi'),
(16, '1501', 'Tersedia'), (16, '1502', 'Terisi'), (16, '1503', 'Terisi'), (16, '1504', 'Tersedia'), (16, '1505', 'Terisi'),
(16, '1506', 'Maintenance'), (16, '1507', 'Terisi'), (16, '1508', 'Terisi'), (16, '1509', 'Tersedia'), (16, '1510', 'Terisi'),
(16, '1511', 'Terisi'), (16, '1512', 'Tersedia'),
(17, '1601', 'Terisi'), (17, '1602', 'Terisi'), (17, '1603', 'Maintenance'), (17, '1604', 'Terisi'), (17, '1605', 'Tersedia'),
(17, '1606', 'Terisi'), (17, '1607', 'Terisi'), (17, '1608', 'Tersedia'), (17, '1609', 'Terisi'), (17, '1610', 'Terisi'),
(18, '1701', 'Tersedia'), (18, '1702', 'Terisi'), (18, '1703', 'Terisi'), (18, '1704', 'Terisi'), (18, '1705', 'Maintenance'),
(18, '1706', 'Terisi'), (18, '1707', 'Tersedia'), (18, '1708', 'Terisi'), (18, '1709', 'Terisi'), (18, '1710', 'Tersedia'),
(19, '1801', 'Terisi'), (19, '1802', 'Terisi'), (19, '1803', 'Tersedia'), (19, '1804', 'Terisi'), (19, '1805', 'Terisi'),
(19, '1806', 'Maintenance'), (19, '1807', 'Terisi'), (19, '1808', 'Tersedia'), (19, '1809', 'Terisi'), (19, '1810', 'Terisi'),
(19, '1811', 'Tersedia'), (19, '1812', 'Terisi'), (19, '1813', 'Terisi'), (19, '1814', 'Tersedia'),
(20, '1901', 'Tersedia'), (20, '1902', 'Terisi'), (20, '1903', 'Terisi'), (20, '1904', 'Terisi'), (20, '1905', 'Maintenance'),
(20, '1906', 'Terisi'), (20, '1907', 'Tersedia'), (20, '1908', 'Terisi'), (20, '1909', 'Terisi'), (20, '1910', 'Terisi');

-- Data Induk Pemesanan yang sudah ditambahkan 'catatan_umum' kembali
INSERT INTO pemesanan (id_pemesanan, id_pelanggan, status, catatan_umum) VALUES
(1, 1, 'Selesai', 'View kota'), 
(2, 1, 'Selesai', 'Pesan 2 kamar untuk keluarga'), 
(3, 1, 'Dikonfirmasi', 'Late check-in'), 
(4, 1, 'Dibatalkan', NULL),
(5, 2, 'Selesai', 'Honeymoon setup'), 
(6, 2, 'Dikonfirmasi', 'Kamar connecting jika ada'),
(7, 3, 'Dikonfirmasi', 'Check-in malam'), 
(8, 3, 'Selesai', 'Dekat lift'), 
(9, 3, 'Dibatalkan', 'Batal karena sakit'),
(10, 4, 'Selesai', 'Liburan keluarga'),
(11, 5, 'Selesai', 'Bawa bayi'), 
(12, 5, 'Dikonfirmasi', 'Minta sarapan di kamar'),
(13, 6, 'Dikonfirmasi', 'Dekat tangga darurat'), 
(14, 6, 'Menunggu', NULL), 
(15, 6, 'Selesai', 'Lantai atas'),
(16, 7, 'Selesai', 'Kunjungan dinas'), 
(17, 7, 'Dikonfirmasi', 'Non-smoking room'), 
(18, 7, 'Selesai', NULL), 
(19, 7, 'Selesai', 'Extra bed 1'), 
(20, 7, 'Selesai', NULL),
(21, 8, 'Dikonfirmasi', 'View kolam renang'), 
(22, 8, 'Dibatalkan', NULL),
(23, 9, 'Selesai', 'Pesan lewat resepsionis'),
(24, 10, 'Selesai', 'Ulang tahun pernikahan'), 
(25, 10, 'Dikonfirmasi', NULL), 
(26, 10, 'Selesai', 'Minta tambahan handuk'),
(27, 11, 'Selesai', 'Check-in pagi'), 
(28, 11, 'Selesai', NULL),
(29, 12, 'Dikonfirmasi', 'Honeymoon surprise'),
(30, 13, 'Selesai', 'Tanpa jendela tidak apa'), 
(31, 13, 'Dibatalkan', 'Ubah jadwal dinas'),
(32, 14, 'Selesai', 'Pembayaran via kasir'), 
(33, 14, 'Selesai', NULL), 
(34, 14, 'Dikonfirmasi', 'Bawa anak kecil'), 
(35, 14, 'Menunggu', NULL),
(36, 15, 'Selesai', 'Dekat lobby'),
(37, 16, 'Dikonfirmasi', 'Pindah jadwal dinas'), 
(38, 16, 'Selesai', NULL),
(39, 17, 'Selesai', 'Lantai atas'), 
(40, 17, 'Selesai', NULL),
(41, 18, 'Dibatalkan', 'Batal datang'), 
(42, 18, 'Selesai', '-'), 
(43, 18, 'Selesai', 'Pesan dadakan'), 
(44, 18, 'Dikonfirmasi', NULL),
(45, 19, 'Selesai', 'Late check-out'), 
(46, 19, 'Selesai', NULL),
(47, 20, 'Dikonfirmasi', 'Kunjungan bisnis'),
(48, 21, 'Selesai', 'Non-smoking room'), 
(49, 21, 'Dibatalkan', NULL),
(50, 22, 'Selesai', 'Extra bed 2'),
(51, 23, 'Dikonfirmasi', 'Check-in jam 10 pagi'), 
(52, 23, 'Selesai', NULL),
(53, 24, 'Selesai', 'Bawa bayi'),
(54, 25, 'Dikonfirmasi', 'Minta kamar yang tenang');

INSERT INTO detail_pemesanan (id_detail, id_pemesanan, id_kamar, tanggal_masuk, tanggal_keluar, jumlah_tamu, subtotal_harga) VALUES
(1, 1, 1, '2026-01-10', '2026-01-12', 2, 3000000),
(2, 2, 7, '2026-03-15', '2026-03-17', 2, 3000000),
(3, 2, 8, '2026-03-15', '2026-03-17', 2, 3000000), 
(4, 3, 20, '2026-05-01', '2026-05-03', 1, 1400000),
(5, 4, 30, '2026-06-10', '2026-06-11', 2, 1200000),
(6, 5, 2, '2026-02-05', '2026-02-08', 2, 4500000),
(7, 6, 40, '2026-07-20', '2026-07-25', 1, 4000000),
(8, 7, 50, '2026-01-20', '2026-01-22', 2, 3200000),
(9, 7, 51, '2026-01-20', '2026-01-22', 2, 3200000), 
(10, 7, 52, '2026-01-20', '2026-01-22', 2, 3200000), 
(11, 8, 60, '2026-08-01', '2026-08-03', 2, 1600000),
(12, 9, 3, '2026-09-10', '2026-09-11', 2, 3500000),
(13, 10, 70, '2026-04-12', '2026-04-15', 2, 4200000),
(14, 11, 80, '2026-03-05', '2026-03-07', 2, 5000000),
(15, 12, 90, '2026-10-10', '2026-10-15', 1, 3000000),
(16, 13, 100, '2026-11-01', '2026-11-03', 2, 1300000),
(17, 14, 110, '2026-12-20', '2026-12-25', 2, 2500000),
(18, 15, 120, '2026-05-22', '2026-05-28', 2, 550000), 
(19, 16, 130, '2026-01-05', '2026-01-07', 2, 800000),
(20, 16, 131, '2026-01-05', '2026-01-07', 2, 800000), 
(21, 17, 140, '2026-06-10', '2026-06-12', 2, 900000),
(22, 18, 150, '2026-08-15', '2026-08-18', 2, 3300000),
(23, 19, 160, '2026-09-01', '2026-09-02', 1, 500000),
(24, 20, 170, '2026-11-11', '2026-11-13', 2, 800000),
(25, 21, 180, '2026-07-07', '2026-07-10', 2, 3900000),
(26, 22, 190, '2026-10-01', '2026-10-05', 2, 1800000),
(27, 23, 4, '2026-02-14', '2026-02-16', 2, 1400000),
(28, 24, 15, '2026-03-20', '2026-03-22', 2, 3000000),
(29, 24, 16, '2026-03-20', '2026-03-22', 2, 3000000), 
(30, 25, 25, '2026-08-08', '2026-08-10', 1, 1400000),
(31, 26, 35, '2026-12-01', '2026-12-05', 2, 4800000),
(32, 27, 45, '2026-04-10', '2026-04-12', 2, 4000000),
(33, 28, 55, '2026-09-15', '2026-09-17', 2, 1600000),
(34, 29, 65, '2026-05-24', '2026-05-28', 2, 5000000), 
(35, 30, 75, '2026-01-15', '2026-01-18', 2, 4200000),
(36, 31, 85, '2026-07-10', '2026-07-11', 2, 1400000),
(37, 32, 95, '2026-02-20', '2026-02-22', 2, 1200000),
(38, 33, 105, '2026-06-05', '2026-06-08', 2, 1950000),
(39, 34, 115, '2026-10-20', '2026-10-22', 2, 1000000),
(40, 34, 116, '2026-10-20', '2026-10-22', 2, 1000000), 
(41, 35, 125, '2026-12-10', '2026-12-15', 2, 2750000),
(42, 36, 135, '2026-03-10', '2026-03-12', 2, 800000),
(43, 37, 145, '2026-08-20', '2026-08-23', 2, 1350000),
(44, 38, 155, '2026-11-05', '2026-11-07', 2, 2200000),
(45, 39, 165, '2026-04-20', '2026-04-22', 2, 1000000),
(46, 40, 175, '2026-09-10', '2026-09-12', 2, 800000),
(47, 41, 185, '2026-01-25', '2026-01-27', 2, 2600000),
(48, 42, 195, '2026-05-10', '2026-05-15', 2, 2250000),
(49, 43, 5, '2026-07-20', '2026-07-22', 2, 2400000),
(50, 44, 10, '2026-12-25', '2026-12-28', 2, 10500000),
(51, 45, 20, '2026-02-10', '2026-02-12', 2, 1400000),
(52, 46, 30, '2026-08-05', '2026-08-07', 2, 2400000),
(53, 47, 40, '2026-03-20', '2026-03-22', 2, 4000000),
(54, 48, 50, '2026-10-15', '2026-10-17', 2, 3200000),
(55, 49, 60, '2026-06-20', '2026-06-22', 2, 1600000),
(56, 50, 70, '2026-11-10', '2026-11-12', 2, 5000000),
(57, 51, 80, '2026-04-05', '2026-04-07', 2, 5000000),
(58, 52, 90, '2026-09-20', '2026-09-25', 1, 7000000),
(59, 53, 100, '2026-01-10', '2026-01-12', 2, 1300000),
(60, 54, 110, '2026-07-15', '2026-07-18', 2, 3000000);

INSERT INTO pembayaran (id_pembayaran, id_pemesanan, id_admin, jumlah_bayar, metode_pembayaran, status_pembayaran) VALUES
(1, 1, 1, 3000000, 'Transfer Bank', 'Sukses'),
(2, 2, 1, 6000000, 'Kartu Kredit', 'Sukses'),
(3, 3, 2, 1400000, 'E-Wallet', 'Menunggu'),
(4, 4, 1, 1200000, 'Transfer Bank', 'Dikembalikan'),
(5, 5, 2, 4500000, 'Kartu Kredit', 'Sukses'),
(6, 6, 1, 4000000, 'Transfer Bank', 'Sukses'),
(7, 7, 2, 9600000, 'Kartu Kredit', 'Sukses'),
(8, 8, 1, 1600000, 'Transfer Bank', 'Sukses'),
(9, 9, 2, 3500000, 'E-Wallet', 'Dikembalikan'),
(10, 10, 1, 4200000, 'Kartu Kredit', 'Sukses'),
(11, 11, 2, 5000000, 'Transfer Bank', 'Sukses'),
(12, 12, 1, 3000000, 'E-Wallet', 'Menunggu'),
(13, 13, 2, 1300000, 'Tunai', 'Sukses'),
(14, 14, 1, 2500000, 'Transfer Bank', 'Menunggu'),
(15, 15, 2, 550000, 'Tunai', 'Sukses'),
(16, 16, 1, 1600000, 'Kartu Kredit', 'Sukses'),
(17, 17, 2, 900000, 'Transfer Bank', 'Sukses'),
(18, 18, 1, 3300000, 'E-Wallet', 'Sukses'),
(19, 19, 2, 500000, 'Tunai', 'Sukses'),
(20, 20, 1, 800000, 'Transfer Bank', 'Sukses'),
(21, 21, 2, 3900000, 'Kartu Kredit', 'Sukses'),
(22, 22, 1, 1800000, 'E-Wallet', 'Dikembalikan'),
(23, 23, 2, 1400000, 'Transfer Bank', 'Sukses'),
(24, 24, 1, 6000000, 'Kartu Kredit', 'Sukses'),
(25, 25, 2, 1400000, 'E-Wallet', 'Menunggu'),
(26, 26, 1, 4800000, 'Transfer Bank', 'Sukses'),
(27, 27, 2, 4000000, 'Kartu Kredit', 'Sukses'),
(28, 28, 1, 1600000, 'Transfer Bank', 'Sukses'),
(29, 29, 2, 5000000, 'E-Wallet', 'Menunggu'),
(30, 30, 1, 4200000, 'Tunai', 'Sukses'),
(31, 31, 2, 1400000, 'Transfer Bank', 'Dikembalikan'),
(32, 32, 1, 1200000, 'Kartu Kredit', 'Sukses'),
(33, 33, 2, 1950000, 'Transfer Bank', 'Sukses'),
(34, 34, 1, 2000000, 'E-Wallet', 'Sukses'),
(35, 35, 2, 2750000, 'Tunai', 'Menunggu'),
(36, 36, 1, 800000, 'Transfer Bank', 'Sukses'),
(37, 37, 2, 1350000, 'Kartu Kredit', 'Sukses'),
(38, 38, 1, 2200000, 'E-Wallet', 'Sukses'),
(39, 39, 2, 1000000, 'Tunai', 'Sukses'),
(40, 40, 1, 800000, 'Transfer Bank', 'Sukses'),
(41, 41, 2, 2600000, 'Kartu Kredit', 'Dikembalikan'),
(42, 42, 1, 2250000, 'Transfer Bank', 'Sukses'),
(43, 43, 2, 2400000, 'E-Wallet', 'Sukses'),
(44, 44, 1, 10500000, 'Kartu Kredit', 'Sukses'),
(45, 45, 2, 1400000, 'Tunai', 'Sukses'),
(46, 46, 1, 2400000, 'Transfer Bank', 'Sukses'),
(47, 47, 2, 4000000, 'E-Wallet', 'Menunggu'),
(48, 48, 1, 3200000, 'Kartu Kredit', 'Sukses'),
(49, 49, 2, 1600000, 'Transfer Bank', 'Dikembalikan'),
(50, 50, 1, 5000000, 'Tunai', 'Sukses'),
(51, 51, 2, 5000000, 'E-Wallet', 'Menunggu'),
(52, 52, 1, 7000000, 'Kartu Kredit', 'Sukses'),
(53, 53, 2, 1300000, 'Transfer Bank', 'Sukses'),
(54, 54, 1, 3000000, 'Tunai', 'Sukses');

SELECT h.nama_hotel,
COUNT(k.id_kamar) AS total_kapasitas_kamar,
SUM(CASE WHEN k.status = 'Tersedia' THEN 1 ELSE 0 END) AS jumlah_tersedia,
SUM(CASE WHEN k.status = 'Terisi' THEN 1 ELSE 0 END) AS jumlah_terisi,
SUM(CASE WHEN k.status = 'Maintenance' THEN 1 ELSE 0 END) AS jumlah_maintenance
FROM hotel h
LEFT JOIN tipe_kamar tk ON h.id_hotel = tk.id_hotel
LEFT JOIN kamar k ON tk.id_tipe_kamar = k.id_tipe_kamar
GROUP BY h.id_hotel, h.nama_hotel
ORDER BY h.id_hotel ASC;

SELECT p.nama AS nama_pelanggan,
COUNT(ps.id_pemesanan) AS jumlah_kali_pesan,
SUM(CASE WHEN dp.id_kamar IS NOT NULL THEN 1 ELSE 0 END) AS total_kamar_dipesan
FROM pelanggan p
LEFT JOIN pemesanan ps ON p.id_pelanggan = ps.id_pelanggan
LEFT JOIN detail_pemesanan dp ON ps.id_pemesanan = dp.id_pemesanan
GROUP BY p.id_pelanggan, p.nama
ORDER BY jumlah_kali_pesan DESC, p.nama ASC;

SELECT k.nomor_kamar,
tk.nama_tipe,
h.nama_hotel,
p.nama AS nama_tamu,
dp.tanggal_masuk,
dp.tanggal_keluar
FROM detail_pemesanan dp
JOIN pemesanan ps ON dp.id_pemesanan = ps.id_pemesanan
JOIN kamar k ON dp.id_kamar = k.id_kamar
JOIN tipe_kamar tk ON k.id_tipe_kamar = tk.id_tipe_kamar
JOIN hotel h ON tk.id_hotel = h.id_hotel
JOIN pelanggan p ON ps.id_pelanggan = p.id_pelanggan
WHERE CURRENT_DATE >= dp.tanggal_masuk 
AND CURRENT_DATE <= dp.tanggal_keluar
AND ps.status IN ('Dikonfirmasi', 'Selesai');
  
CREATE VIEW view_pembayaran AS
SELECT pembayaran.id_pembayaran,
pelanggan.nama,
pembayaran.jumlah_bayar,
pembayaran.metode_pembayaran,
pembayaran.status_pembayaran
FROM pembayaran
JOIN pemesanan ON pembayaran.id_pemesanan = pemesanan.id_pemesanan
JOIN pelanggan ON pemesanan.id_pelanggan = pelanggan.id_pelanggan
WHERE pembayaran.status_pembayaran IN ('Menunggu', 'Sukses', 'Dikembalikan');

CREATE VIEW view_kamar_tipe_kamar AS
SELECT
kamar.nomor_kamar,
kamar.status,
tipe_kamar.nama_tipe,
tipe_kamar.harga_per_malam
FROM kamar
JOIN tipe_kamar ON kamar.id_tipe_kamar = tipe_kamar.id_tipe_kamar
WHERE kamar.status IN ('Tersedia', 'Terisi', 'Maintenance');

CREATE VIEW view_pemesanan AS
SELECT pemesanan.id_pemesanan,
pelanggan.nama,
detail_pemesanan.tanggal_masuk,
detail_pemesanan.tanggal_keluar,
detail_pemesanan.subtotal_harga,
pemesanan.status
FROM pemesanan
JOIN pelanggan ON pemesanan.id_pelanggan = pelanggan.id_pelanggan
JOIN detail_pemesanan ON pemesanan.id_pemesanan = detail_pemesanan.id_pemesanan
WHERE pemesanan.status IN ('Menunggu', 'Dikonfirmasi', 'Selesai');

CREATE VIEW view_detail_pemesanan AS
SELECT pemesanan.id_pemesanan,
pelanggan.nama,
hotel.nama_hotel,
tipe_kamar.nama_tipe,
kamar.nomor_kamar,
detail_pemesanan.tanggal_masuk,
detail_pemesanan.tanggal_keluar,
detail_pemesanan.subtotal_harga,
pembayaran.status_pembayaran
FROM pemesanan
JOIN pelanggan ON pemesanan.id_pelanggan = pelanggan.id_pelanggan
JOIN detail_pemesanan ON pemesanan.id_pemesanan = detail_pemesanan.id_pemesanan
JOIN kamar ON detail_pemesanan.id_kamar = kamar.id_kamar
JOIN tipe_kamar ON kamar.id_tipe_kamar = tipe_kamar.id_tipe_kamar
JOIN hotel ON tipe_kamar.id_hotel = hotel.id_hotel
JOIN pembayaran ON pemesanan.id_pemesanan = pembayaran.id_pemesanan
WHERE pemesanan.status IN ('Menunggu', 'Dikonfirmasi', 'Selesai');

SELECT * FROM view_pembayaran;
SELECT * FROM view_kamar_tipe_kamar;
SELECT * FROM view_pemesanan;
SELECT * FROM view_detail_pemesanan;

-- DML
UPDATE kamar 
SET status = 'Maintenance' 
WHERE nomor_kamar = '102';

-- mengubah nama pelanggan yang memiliki ID 1
UPDATE pelanggan 
SET nama = 'Andi Wijaya Kusuma' 
WHERE id_pelanggan = 1;

-- menghapus data admin dengan ID 10 (Agus Admin)
DELETE FROM admin 
WHERE id_admin = 10;

-- menghapus catatan kamar jika ada nomor kamar '999'
DELETE FROM kamar 
WHERE nomor_kamar = '999';

-- menampilkan nama dan email pelanggan yang PERNAH membatalkan pesanan (status = 'Dibatalkan')
SELECT nama, email 
FROM pelanggan 
WHERE id_pelanggan IN (
SELECT id_pelanggan 
FROM pemesanan 
WHERE status = 'Dibatalkan'
);

-- mencari pelanggan loyal yang sudah memesan lebih dari 2 kali.
SELECT p.nama AS nama_pelanggan,
COUNT(ps.id_pemesanan) AS jumlah_kali_pesan
FROM pelanggan p
LEFT JOIN pemesanan ps ON p.id_pelanggan = ps.id_pelanggan
GROUP BY p.id_pelanggan, p.nama
HAVING COUNT(ps.id_pemesanan) > 2;

-- menampilkan tipe kamar yang harganya di atas rata-rata harga seluruh tipe kamar
SELECT nama_tipe, harga_per_malam 
FROM tipe_kamar 
WHERE harga_per_malam > (
SELECT AVG(harga_per_malam) 
FROM tipe_kamar
);

-- mencari pelanggan yang belum pernah melakukan pemesanan sama sekali.
SELECT p.nama 
FROM pelanggan p
LEFT JOIN pemesanan ps ON p.id_pelanggan = ps.id_pelanggan
WHERE ps.id_pemesanan IS NULL;

-- Pengecekan Mutasi Bank oleh Tim Keuangan
SELECT nama, jumlah_bayar 
FROM view_pembayaran 
WHERE metode_pembayaran = 'Transfer Bank' 
AND status_pembayaran = 'Menunggu';

-- Menawarkan Upgrade Kamar oleh Resepsionis
SELECT nomor_kamar, harga_per_malam 
FROM view_kamar_tipe_kamar 
WHERE nama_tipe = 'Suite' 
AND status = 'Tersedia'
ORDER BY nomor_kamar ASC;

-- Laporan Pendapatan Kotor oleh Manajer Hotel
SELECT nama, SUM(subtotal_harga) AS total_pendapatan_kotor
FROM view_pemesanan 
WHERE status = 'Selesai'
GROUP BY nama
ORDER BY total_pendapatan_kotor DESC;

-- Persiapan Kedatangan Tamu VIP oleh Housekeeping
SELECT nama AS nama_tamu, nomor_kamar, nama_tipe, tanggal_masuk 
FROM view_detail_pemesanan 
WHERE nama_hotel = 'Hotel Majapahit' 
AND status_pembayaran = 'Sukses'
ORDER BY tanggal_masuk ASC;

-- KASUS 1: Laporan Keuangan Cepat untuk Manajer (Menggunakan VIEW)
-- Manajer meminta laporan seluruh pembayaran tamu yang statusnya "Sukses" hari ini.
SELECT nama, jumlah_bayar, metode_pembayaran 
FROM view_pembayaran 
WHERE status_pembayaran = 'Sukses';

-- KASUS 2: Menentukan Strategi Promo
-- Tim Marketing butuh daftar tipe kamar mewah (harga di atas rata-rata hotel) untuk promo diskon.
SELECT nama_tipe, harga_per_malam 
FROM tipe_kamar 
WHERE harga_per_malam > (
SELECT AVG(harga_per_malam) 
FROM tipe_kamar
);

-- KASUS 3: Follow-Up Pelanggan Batal
-- Customer Service butuh daftar kontak pelanggan yang membatalkan pesanan untuk ditelepon dan dievaluasi.
SELECT nama, email 
FROM pelanggan 
WHERE id_pelanggan IN (
SELECT id_pelanggan 
FROM pemesanan 
WHERE status = 'Dibatalkan'
);

-- KASUS 4: Operasional Housekeeping (DML UPDATE)
-- AC di kamar 102 bocor setelah tamu check-out. Status kamar harus segera dikunci agar tidak bisa di-booking.
UPDATE kamar 
SET status = 'Maintenance' 
WHERE nomor_kamar = '102';

-- KASUS 5: Keamanan Akses Pegawai (DML DELETE)
-- Admin bernama Agus (ID: 10) dipecat oleh HRD karena pelanggaran. Akses database-nya harus dihapus permanen.
DELETE FROM admin 
WHERE id_admin = 10;