-- Database Backup
-- Tanggal: 2026-03-05 04:12:58
-- --------------------------------------------------

SET FOREIGN_KEY_CHECKS = 0;


-- Struktur tabel `anggota`
DROP TABLE IF EXISTS `anggota`;
CREATE TABLE `anggota` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_anggota` varchar(20) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `alamat` text,
  `telepon` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `pekerjaan` varchar(50) DEFAULT NULL,
  `ktp` varchar(20) DEFAULT NULL,
  `foto_ktp` varchar(255) DEFAULT NULL,
  `rekening_bank` varchar(100) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif',
  `tanggal_daftar` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_anggota` (`kode_anggota`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `anggota_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

-- Data tabel `anggota`
INSERT INTO `anggota` (`id`, `kode_anggota`, `nama_lengkap`, `alamat`, `telepon`, `email`, `tempat_lahir`, `tanggal_lahir`, `jenis_kelamin`, `pekerjaan`, `ktp`, `foto_ktp`, `rekening_bank`, `user_id`, `status`, `tanggal_daftar`, `created_at`) VALUES
(1, 64534225, ''smp2 siak'', '''', '''', '''', '''', NULL, ''L'', '''', '''', '''', '''', 7, ''aktif'', ''2026-03-05'', ''2026-02-24 23:38:57'');

--------------------------------------------------

-- Struktur tabel `angsuran`
DROP TABLE IF EXISTS `angsuran`;
CREATE TABLE `angsuran` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pinjaman_id` int(11) NOT NULL,
  `angsuran_ke` int(11) NOT NULL,
  `jumlah_angsuran` decimal(15,2) NOT NULL,
  `pokok` decimal(15,2) NOT NULL,
  `bunga` decimal(15,2) NOT NULL,
  `denda` decimal(15,2) DEFAULT '0.00',
  `tanggal_jatuh_tempo` date NOT NULL,
  `tanggal_bayar` date DEFAULT NULL,
  `status` enum('belum_bayar','lunas','telat') DEFAULT 'belum_bayar',
  `keterlambatan_hari` int(11) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `pinjaman_id` (`pinjaman_id`),
  CONSTRAINT `angsuran_ibfk_1` FOREIGN KEY (`pinjaman_id`) REFERENCES `pinjaman` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


--------------------------------------------------

-- Struktur tabel `jenis_pinjaman`
DROP TABLE IF EXISTS `jenis_pinjaman`;
CREATE TABLE `jenis_pinjaman` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_jenis` varchar(10) NOT NULL,
  `nama_jenis` varchar(50) NOT NULL,
  `maksimal_pinjaman` decimal(15,2) NOT NULL,
  `tenor_max` int(11) NOT NULL,
  `bunga` decimal(5,2) NOT NULL,
  `deskripsi` text,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_jenis` (`kode_jenis`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

-- Data tabel `jenis_pinjaman`
INSERT INTO `jenis_pinjaman` (`id`, `kode_jenis`, `nama_jenis`, `maksimal_pinjaman`, `tenor_max`, `bunga`, `deskripsi`, `status`, `created_at`) VALUES
(1, ''UMUM'', ''Pinjaman Umum'', 5000000.00, 12, 12.00, ''Pinjaman untuk keperluan umum'', ''aktif'', ''2025-10-26 10:24:29''),
(2, ''PENDID'', ''Pinjaman Pendidikan'', 10000000.00, 24, 8.00, ''Pinjaman untuk biaya pendidikan'', ''aktif'', ''2025-10-26 10:24:29''),
(3, ''USAHA'', ''Pinjaman Usaha'', 20000000.00, 36, 10.00, ''Pinjaman untuk modal usaha'', ''aktif'', ''2025-10-26 10:24:29''),
(4, ''MDRH'', ''Pinjaman Mendesak'', 3000000.00, 6, 15.00, ''Pinjaman untuk kebutuhan mendesak'', ''aktif'', ''2025-10-26 10:24:29'');

--------------------------------------------------

-- Struktur tabel `jenis_simpanan`
DROP TABLE IF EXISTS `jenis_simpanan`;
CREATE TABLE `jenis_simpanan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_jenis` varchar(10) NOT NULL,
  `nama_jenis` varchar(50) NOT NULL,
  `deskripsi` text,
  `minimum` decimal(15,2) DEFAULT '0.00',
  `maksimum` decimal(15,2) DEFAULT '0.00',
  `bagi_hasil` decimal(5,2) DEFAULT '0.00',
  `status` enum('aktif','nonaktif') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_jenis` (`kode_jenis`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

-- Data tabel `jenis_simpanan`
INSERT INTO `jenis_simpanan` (`id`, `kode_jenis`, `nama_jenis`, `deskripsi`, `minimum`, `maksimum`, `bagi_hasil`, `status`, `created_at`) VALUES
(1, ''POKOK'', ''Simpanan Pokok'', ''Simpanan pokok anggota'', 50000.00, 1000000.00, 0.00, ''aktif'', ''2025-10-26 09:02:45''),
(2, ''WAJIB'', ''Simpanan Wajib'', ''Simpanan wajib bulanan'', 25000.00, 1000000.00, 0.00, ''aktif'', ''2025-10-26 09:02:45''),
(3, ''SUKARELA'', ''Simpanan Sukarela'', ''Simpanan sukarela'', 50000.00, 1000000.00, 0.00, ''aktif'', ''2025-10-26 09:02:45''),
(4, ''DEPOSITO'', ''Deposito'', ''Simpanan berjangka'', 1000000.00, 20000000.00, 0.50, ''aktif'', ''2025-10-26 09:02:45''),
(5, ''HAJI'', ''Haji'', ''Simpanan haji'', 5000.00, 1000000.00, 0.00, ''aktif'', ''2025-10-26 09:02:45''),
(6, ''UMROH'', ''Umroh'', ''Simpanan umroh'', 300000.00, 1000000.00, 10.00, ''aktif'', ''2025-10-26 09:02:45''),
(7, ''ANG'', ''Pembayaran Angsuran'', ''Pembayaran angsuran pinjaman'', 0.00, 0.00, 0.00, ''aktif'', ''2026-03-01 22:16:35'');

--------------------------------------------------

-- Struktur tabel `kas`
DROP TABLE IF EXISTS `kas`;
CREATE TABLE `kas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `transaksi_id` int(11) NOT NULL,
  `jenis` enum('masuk','keluar') NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `saldo_sebelum` decimal(15,2) NOT NULL,
  `saldo_sesudah` decimal(15,2) NOT NULL,
  `keterangan` text,
  `tanggal` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `transaksi_id` (`transaksi_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

-- Data tabel `kas`
INSERT INTO `kas` (`id`, `transaksi_id`, `jenis`, `jumlah`, `saldo_sebelum`, `saldo_sesudah`, `keterangan`, `tanggal`) VALUES
(1, 1, ''masuk'', 10000000.00, 0.00, 10000000.00, '''', ''2026-03-05 10:04:45''),
(2, 2, ''masuk'', 50000.00, 10000000.00, 10050000.00, ''Pembelian Waserda - WSD-20260305-5323 (1 item)'', ''2026-03-05 10:10:48''),
(3, 2, ''keluar'', 5000000.00, 10050000.00, 5050000.00, ''Rapat RKM'', ''2026-03-05 10:11:26'');

--------------------------------------------------

-- Struktur tabel `koperasi`
DROP TABLE IF EXISTS `koperasi`;
CREATE TABLE `koperasi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) NOT NULL,
  `alamat` text,
  `logo` varchar(255) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `rekening_bank` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

-- Data tabel `koperasi`
INSERT INTO `koperasi` (`id`, `nama`, `alamat`, `logo`, `telepon`, `email`, `rekening_bank`, `created_at`) VALUES
(1, ''Koperasi Simpan Pinjam Sejahtera'', ''Jl. Koperasi No. 123, Jakarta'', ''logo_1771843672.png'', ''(021) 123-4567'', ''info@koperasi.com'', 745367534, ''2025-10-26 09:02:45'');

--------------------------------------------------

-- Struktur tabel `log_koreksi`
DROP TABLE IF EXISTS `log_koreksi`;
CREATE TABLE `log_koreksi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `transaksi_id` int(11) NOT NULL,
  `jumlah_lama` decimal(15,2) NOT NULL,
  `jumlah_baru` decimal(15,2) NOT NULL,
  `selisih` decimal(15,2) NOT NULL,
  `keterangan` text,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `transaksi_id` (`transaksi_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `log_koreksi_ibfk_1` FOREIGN KEY (`transaksi_id`) REFERENCES `transaksi` (`id`),
  CONSTRAINT `log_koreksi_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


--------------------------------------------------

-- Struktur tabel `pembelian_indihome`
DROP TABLE IF EXISTS `pembelian_indihome`;
CREATE TABLE `pembelian_indihome` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_transaksi` varchar(20) NOT NULL,
  `anggota_id` int(11) NOT NULL,
  `no_pelanggan` varchar(50) NOT NULL,
  `paket_layanan` varchar(100) NOT NULL,
  `bulan_tagihan` date NOT NULL,
  `total_bayar` decimal(15,2) NOT NULL,
  `metode_bayar` enum('tunai','transfer') NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_transaksi` (`kode_transaksi`),
  KEY `anggota_id` (`anggota_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `pembelian_indihome_ibfk_1` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`),
  CONSTRAINT `pembelian_indihome_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


--------------------------------------------------

-- Struktur tabel `pembelian_listrik`
DROP TABLE IF EXISTS `pembelian_listrik`;
CREATE TABLE `pembelian_listrik` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_transaksi` varchar(20) NOT NULL,
  `anggota_id` int(11) NOT NULL,
  `nomor_token` varchar(50) NOT NULL,
  `jumlah_kwh` decimal(10,2) NOT NULL,
  `harga_per_kwh` decimal(10,2) NOT NULL,
  `total_bayar` decimal(15,2) NOT NULL,
  `metode_bayar` enum('tunai','transfer') NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_transaksi` (`kode_transaksi`),
  KEY `anggota_id` (`anggota_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `pembelian_listrik_ibfk_1` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`),
  CONSTRAINT `pembelian_listrik_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


--------------------------------------------------

-- Struktur tabel `pengajuan_pinjaman`
DROP TABLE IF EXISTS `pengajuan_pinjaman`;
CREATE TABLE `pengajuan_pinjaman` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_pengajuan` varchar(20) NOT NULL,
  `anggota_id` int(11) NOT NULL,
  `jenis_pinjaman_id` int(11) NOT NULL,
  `jumlah_pinjaman` decimal(15,2) NOT NULL,
  `tenor` int(11) NOT NULL,
  `bunga` decimal(5,2) NOT NULL,
  `tujuan_pinjaman` text,
  `status` enum('menunggu','disetujui','ditolak') DEFAULT 'menunggu',
  `catatan_admin` text,
  `admin_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `tanggal_pengajuan` datetime DEFAULT CURRENT_TIMESTAMP,
  `tanggal_persetujuan` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_pengajuan` (`kode_pengajuan`),
  KEY `anggota_id` (`anggota_id`),
  KEY `jenis_pinjaman_id` (`jenis_pinjaman_id`),
  KEY `admin_id` (`admin_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `pengajuan_pinjaman_ibfk_1` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`),
  CONSTRAINT `pengajuan_pinjaman_ibfk_2` FOREIGN KEY (`jenis_pinjaman_id`) REFERENCES `jenis_pinjaman` (`id`),
  CONSTRAINT `pengajuan_pinjaman_ibfk_3` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`),
  CONSTRAINT `pengajuan_pinjaman_ibfk_4` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


--------------------------------------------------

-- Struktur tabel `periode`
DROP TABLE IF EXISTS `periode`;
CREATE TABLE `periode` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tahun` year(4) NOT NULL,
  `bulan` tinyint(4) NOT NULL,
  `status` enum('aktif','nonaktif') DEFAULT 'nonaktif',
  `tanggal_buka` date DEFAULT NULL,
  `tanggal_tutup` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


--------------------------------------------------

-- Struktur tabel `pinjaman`
DROP TABLE IF EXISTS `pinjaman`;
CREATE TABLE `pinjaman` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pengajuan_id` int(11) NOT NULL,
  `kode_pinjaman` varchar(20) NOT NULL,
  `anggota_id` int(11) NOT NULL,
  `jenis_pinjaman_id` int(11) NOT NULL,
  `jumlah_pinjaman` decimal(15,2) NOT NULL,
  `sisa_pokok` decimal(15,2) NOT NULL,
  `tenor` int(11) NOT NULL,
  `bunga` decimal(5,2) NOT NULL,
  `total_pinjaman` decimal(15,2) NOT NULL,
  `angsuran_per_bulan` decimal(15,2) NOT NULL,
  `tanggal_pencairan` date NOT NULL,
  `jatuh_tempo` date NOT NULL,
  `status` enum('aktif','lunas','macet') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_pinjaman` (`kode_pinjaman`),
  KEY `pengajuan_id` (`pengajuan_id`),
  KEY `anggota_id` (`anggota_id`),
  KEY `jenis_pinjaman_id` (`jenis_pinjaman_id`),
  CONSTRAINT `pinjaman_ibfk_1` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuan_pinjaman` (`id`),
  CONSTRAINT `pinjaman_ibfk_2` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`),
  CONSTRAINT `pinjaman_ibfk_3` FOREIGN KEY (`jenis_pinjaman_id`) REFERENCES `jenis_pinjaman` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


--------------------------------------------------

-- Struktur tabel `settings`
DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


--------------------------------------------------

-- Struktur tabel `simpanan`
DROP TABLE IF EXISTS `simpanan`;
CREATE TABLE `simpanan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `anggota_id` int(11) NOT NULL,
  `jenis_simpanan_id` int(11) NOT NULL,
  `saldo` decimal(15,2) DEFAULT '0.00',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_anggota_jenis` (`anggota_id`,`jenis_simpanan_id`),
  KEY `jenis_simpanan_id` (`jenis_simpanan_id`),
  CONSTRAINT `simpanan_ibfk_1` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`),
  CONSTRAINT `simpanan_ibfk_2` FOREIGN KEY (`jenis_simpanan_id`) REFERENCES `jenis_simpanan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

-- Data tabel `simpanan`
INSERT INTO `simpanan` (`id`, `anggota_id`, `jenis_simpanan_id`, `saldo`, `created_at`, `updated_at`) VALUES
(1, 1, 4, 5000000.00, ''2026-03-05 10:04:36'', ''2026-03-05 10:11:26'');

--------------------------------------------------

-- Struktur tabel `transaksi`
DROP TABLE IF EXISTS `transaksi`;
CREATE TABLE `transaksi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_transaksi` varchar(20) NOT NULL,
  `anggota_id` int(11) NOT NULL,
  `jenis_simpanan_id` int(11) NOT NULL,
  `jenis_transaksi` enum('setoran','penarikan') NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `saldo_sebelum` decimal(15,2) NOT NULL,
  `saldo_sesudah` decimal(15,2) NOT NULL,
  `keterangan` text,
  `user_id` int(11) NOT NULL,
  `tanggal_transaksi` datetime DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_transaksi` (`kode_transaksi`),
  KEY `anggota_id` (`anggota_id`),
  KEY `jenis_simpanan_id` (`jenis_simpanan_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`),
  CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`jenis_simpanan_id`) REFERENCES `jenis_simpanan` (`id`),
  CONSTRAINT `transaksi_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

-- Data tabel `transaksi`
INSERT INTO `transaksi` (`id`, `kode_transaksi`, `anggota_id`, `jenis_simpanan_id`, `jenis_transaksi`, `jumlah`, `saldo_sebelum`, `saldo_sesudah`, `keterangan`, `user_id`, `tanggal_transaksi`, `created_at`) VALUES
(1, ''SET-20260305-2275'', 1, 4, ''setoran'', 10000000.00, 0.00, 10000000.00, '''', 1, ''2026-03-05 10:04:45'', ''2026-03-05 10:04:45''),
(2, ''TAR-20260305-2695'', 1, 4, ''penarikan'', 5000000.00, 10000000.00, 5000000.00, ''Rapat RKM'', 1, ''2026-03-05 10:11:26'', ''2026-03-05 10:11:26'');

--------------------------------------------------

-- Struktur tabel `users`
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `role` enum('admin','teller','anggota') NOT NULL,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif',
  `last_login` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

-- Data tabel `users`
INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `role`, `status`, `last_login`, `created_at`) VALUES
(1, ''admin'', ''$2y$10$TmC51loUtY.HKkEp04ip/.g3et9ECT1PklcUK5AxHECnefjs16uEq'', ''Administrator'', ''admin'', ''aktif'', ''2026-03-05 07:46:11'', ''2025-10-26 09:02:45''),
(4, ''santoso'', ''$2y$10$M1zq6dKYV7UINrI78evnrufm1d8ehEakw.QSjQML1IStUcTkNpEG6'', ''santoso ambles'', ''teller'', ''aktif'', ''2026-03-03 23:32:35'', ''2025-10-26 15:26:19''),
(5, ''LUTFILLAH'', ''$2y$10$5iBi1JxmNnD8VjoBLKBDSe1q8DYyvjfKjZHjmoi0R87K/qgfani7e'', ''LUTFILLAH'', ''teller'', ''aktif'', NULL, ''2026-02-24 23:26:11''),
(7, 64534225, ''$2y$10$faB90MTiVklwaaVF7B4v3OQNW/2yz7kmOEry8Nzd710qVUp.jq/Oy'', ''smp2 siak'', ''anggota'', ''aktif'', ''2026-03-03 23:33:10'', ''2026-02-24 23:38:57'');

--------------------------------------------------

-- Struktur tabel `waserda_transaksi`
DROP TABLE IF EXISTS `waserda_transaksi`;
CREATE TABLE `waserda_transaksi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_transaksi` varchar(20) NOT NULL,
  `anggota_id` int(11) NOT NULL,
  `items` text NOT NULL,
  `total_bayar` decimal(15,2) NOT NULL,
  `metode_bayar` enum('tunai','transfer') NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_transaksi` (`kode_transaksi`),
  KEY `anggota_id` (`anggota_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `waserda_transaksi_ibfk_1` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`),
  CONSTRAINT `waserda_transaksi_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

-- Data tabel `waserda_transaksi`
INSERT INTO `waserda_transaksi` (`id`, `kode_transaksi`, `anggota_id`, `items`, `total_bayar`, `metode_bayar`, `user_id`, `created_at`) VALUES
(2, ''WSD-20260305-5323'', 1, ''[{\"nama\":\"beras\",\"harga\":50000,\"jumlah\":1,\"subtotal\":50000}]'', 50000.00, ''tunai'', 1, ''2026-03-05 10:10:48'');

--------------------------------------------------

SET FOREIGN_KEY_CHECKS = 1;
