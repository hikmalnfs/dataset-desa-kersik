-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:8889
-- Waktu pembuatan: 09 Agu 2025 pada 14.27
-- Versi server: 5.7.39
-- Versi PHP: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dataaset`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barangs`
--

CREATE TABLE `barangs` (
  `id` int(11) NOT NULL,
  `nama` varchar(50) DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL,
  `tanggal` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `umur_penyusutan` int(11) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `barangs`
--

INSERT INTO `barangs` (`id`, `nama`, `gambar`, `stok`, `tanggal`, `umur_penyusutan`, `harga`, `created_at`, `updated_at`, `deleted_at`) VALUES
(78, 'rak kayu', '2ebb0036-2466-4f27-9d2a-069b9e9d63b0.jpg', 2, '2025-07-27 15:46:36', 5, 1000, '2023-07-07 10:24:48', '2023-07-07 10:43:00', NULL),
(79, 'A.C split', '28075e39-2668-498b-8f80-aa2a1445d1ff.jpg', 1, '2025-07-27 15:46:36', 4, 1000, '2023-07-07 10:25:21', '2025-06-28 04:57:52', NULL),
(80, 'meja kerja pegawai', '8d288629-3aa7-4b93-abaa-cbaade868370.jpg', 1, '2025-07-27 15:46:36', 5, 1000, '2023-07-07 10:25:49', '2023-07-13 01:05:45', NULL),
(81, 'kursi kerja pegawai', '74a3682c-d4b0-4488-a6d1-42d8454a2e81.jpg', 3, '2025-07-27 15:46:36', 3, 1000, '2023-07-07 10:26:32', '2025-06-28 04:59:09', NULL),
(82, 'kursi tamu', 'a8d94ea6-c441-4316-ad40-9890de2521a2.jpg', 4, '2025-07-27 15:46:36', 5, 1000, '2023-07-07 10:27:02', '2023-07-09 21:14:53', NULL),
(83, 'P.C Unit', 'bdeeee56-3b53-4cb5-b8d4-9f47435b3b8a.jpg', 3, '2025-07-27 15:46:36', 5, 1000, '2023-07-07 10:27:32', '2023-07-07 10:38:01', NULL),
(84, 'Laptop', '68e99f75-9178-4e65-81d9-d5f1d3c4310f.jpg', 2, '2025-07-27 15:46:36', 5, 1000, '2023-07-07 10:27:59', '2023-07-09 21:09:03', NULL),
(85, 'Printer', '4ca8fe04-9fd0-4999-9089-7a92d6728d2d.jpg', 3, '2025-07-27 15:46:36', 4, 1000, '2023-07-07 10:28:25', '2025-06-28 05:29:25', NULL),
(86, 'scanner', '16326d6d-a496-41d1-96fe-5591f06c50b6.jpg', 3, '2025-07-27 15:46:36', 4, 1000, '2023-07-07 10:28:55', '2025-06-28 05:30:27', NULL),
(87, 'Portable Hardisk', '4eb529ec-8954-4a0a-99dd-da15af2df3a5.jpg', 10, '2025-07-27 15:46:36', 4, 1000, '2023-07-07 10:29:26', '2025-06-28 05:33:53', NULL),
(88, 'papan tulis', '6c424b3e-4480-4f16-9fa1-ea324434c05e.jpg', 2, '2025-07-27 15:46:36', 5, 1000, '2023-07-09 21:08:04', '2025-06-28 05:36:06', NULL),
(89, 'pompa air', 'c5b945d8-e00b-4f18-8087-e40fa71401ee.jpg', 4, '2025-07-27 15:46:36', 5, 1000, '2023-07-09 21:08:04', '2025-07-14 09:25:25', NULL),
(90, 'Pintu', '58c08160-175e-4fdf-9223-82ac38c9242e.jpg', 2, '2025-07-27 15:46:36', 5, 1000, '2025-06-28 05:22:20', '2025-07-14 09:27:34', NULL),
(91, 'lampu', 'df0e2ffb-67a5-4c6d-b6b6-c259ea7ab0ee.jpg', 9, '2025-07-27 15:46:36', 3, 1000, '2025-06-28 05:48:25', '2025-07-11 06:53:59', NULL),
(92, 'sofa', '410714eb-2678-4498-b640-ce957299c163.jpg', 3, '2025-07-27 15:46:36', 5, 1000, '2025-06-28 05:51:25', '2025-07-11 06:20:50', NULL),
(93, 'kabel', '20abefd1-9ba9-43ec-8ca0-93994eca74f4.jpg', 2, '2025-07-27 15:46:36', 5, 1000, '2025-07-03 22:10:49', '2025-07-03 22:16:07', NULL),
(94, 'tangki sprayer', '89892b5f-6141-4ef0-ac2d-084f16618a74.jpg', 3, '2025-07-27 15:46:36', 3, 1000, '2025-07-05 05:48:22', '2025-07-14 09:26:38', NULL),
(95, 'traktor', '78e7c9b9-0af0-4283-8031-f10ec88b9a36.jpg', 3, '2025-07-27 15:46:36', 6, 1000, '2025-07-05 05:50:56', '2025-07-11 07:04:48', NULL),
(96, 'rol meter', 'c528f2ab-e0df-4e4b-aeea-8d3a4649059f.jpg', 2, '2025-07-27 15:46:36', 3, 1000, '2025-07-05 05:52:33', '2025-07-11 07:03:22', NULL),
(97, 'mesin pompa air', 'b1a8642a-290f-437e-89e1-7252fd30d856.jpg', 2, '2025-07-27 15:46:36', 6, 1000, '2025-07-05 05:54:22', '2025-07-11 07:11:36', NULL),
(98, 'volt meter high tension', '9ca3a1cc-f9c9-49a2-9d30-13b709c98768.jpg', 5, '2025-07-27 15:46:36', 7, 1000, '2025-07-05 05:58:30', '2025-07-11 07:16:24', NULL),
(99, 'alat ukur perbandingan', 'f42e2252-7d93-4804-98c5-3ba7bf34f8db.jpg', 2, '2025-07-27 15:46:36', 6, 1000, '2025-07-05 06:10:06', '2025-07-11 07:20:57', NULL),
(100, 'mesin ketik manual portable', '2c0e5298-01a7-4c3d-b78a-456d2ca78408.jpg', 2, '2025-07-27 15:46:36', 5, 1000, '2025-07-05 06:22:16', '2025-07-11 07:37:46', NULL),
(101, 'mesin penghitung kertas/pita cukai', '176056c6-de2b-450f-a699-36876efaa8e8.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-05 06:26:15', '2025-07-05 06:26:15', NULL),
(102, 'lemari besi', 'cfd5cb82-ffc3-4417-845d-2e24ec1a1548.jpg', NULL, '2025-07-27 15:46:36', 6, 1000, '2025-07-05 06:27:50', '2025-07-05 06:27:50', NULL),
(103, 'lemari kaca', 'db8351c1-1cf8-4b15-98b6-a1136919cdb5.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-05 06:32:35', '2025-07-05 06:32:35', NULL),
(104, 'lemari display', 'c67e35a2-23eb-40ba-b463-787dd02bd182.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-05 06:34:27', '2025-07-05 06:34:27', NULL),
(105, 'rambu rambu', 'aa55b4e6-4ab6-4504-be05-55a2bad60f7d.png', NULL, '2025-07-27 15:46:36', 6, 1000, '2025-07-05 06:42:56', '2025-07-05 06:42:56', NULL),
(106, 'papan visual/papan nama', '346a8e3f-f9da-4362-a4b2-d2ba8355d9f7.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-05 06:44:22', '2025-07-05 06:44:22', NULL),
(107, 'monitor panel with mimic board', '8d899294-fe34-4d15-bf70-0e5b90dd0f87.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-05 07:16:19', '2025-07-05 07:16:19', NULL),
(108, 'meja kerja kayu', 'cbc6f792-2901-462c-994a-263f30aaf913.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-05 07:17:54', '2025-07-05 07:17:54', NULL),
(109, 'kursi besi/metal', '91613647-510d-4593-9c9e-f8a13fec19a6.jpg', NULL, '2025-07-27 15:46:36', 6, 1000, '2025-07-05 07:20:20', '2025-07-05 07:20:20', NULL),
(110, 'kursi kayu', 'adccb4a5-b618-4b7e-9a87-83fcff77b2f3.jpg', NULL, '2025-07-27 15:46:36', 7, 1000, '2025-07-05 07:23:12', '2025-07-05 07:23:12', NULL),
(111, 'kursi fiber glass/plastik', '7b3c74f4-e443-4331-b5e4-629b2f485ec0.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-05 07:28:38', '2025-07-05 07:28:38', NULL),
(112, 'rak sepatu/aluminium', '2dd3c02b-e31a-4a71-b91a-1d075d05db87.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-05 07:29:52', '2025-07-05 07:29:52', NULL),
(113, 'kursi rapat', 'e835714e-90a0-4056-b815-426c09687de6.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-05 07:31:20', '2025-07-05 07:31:20', NULL),
(114, 'kursi putar', '1844b1e5-32b3-4e06-9acc-c02ce368b6ec.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-05 07:33:09', '2025-07-05 07:33:09', NULL),
(115, 'kursi biasa/plastik', '2cdef505-b444-4cfb-8dd5-8f89cc7327c1.jpg', NULL, '2025-07-27 15:46:36', 2, 1000, '2025-07-05 07:34:29', '2025-07-05 07:34:29', NULL),
(116, 'mesin pemotong rumput', 'f7b83988-ab11-4ae5-98a4-07415c6cc510.jpg', NULL, '2025-07-27 15:46:36', 2, 1000, '2025-07-05 07:38:26', '2025-07-05 07:38:26', NULL),
(117, 'lemari es', '432e1970-4602-455b-add1-9c7a0dd582ea.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-05 07:40:02', '2025-07-05 07:40:02', NULL),
(118, 'portable air conditioner/alat pendingin', '99942074-1728-48dd-aac3-d933fa3b5480.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-05 07:41:21', '2025-07-05 07:41:21', NULL),
(119, 'cold storage', 'd3aa412c-b54e-4a2f-93ce-b5c27687fee3.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-05 07:43:23', '2025-07-05 07:43:23', NULL),
(120, 'kompor gas', '9927203c-321e-496d-adba-7f9ccd2279fc.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-05 07:44:27', '2025-07-05 07:44:27', NULL),
(121, 'rice cooker', '5550808b-3517-42bb-a35c-31386b98e5c8.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-05 07:45:30', '2025-07-05 07:45:30', NULL),
(122, 'tandon air', '27d74299-b35a-4c2c-ad08-50bd49eed3de.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-05 07:54:26', '2025-07-05 07:54:26', NULL),
(123, 'bingkai foto', '3d8944c6-303b-4822-8632-289297a35b21.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-05 07:55:27', '2025-07-05 07:55:27', NULL),
(124, 'tangki air', '2bfffe32-7772-4153-a0a4-b88a231f125b.jpg', NULL, '2025-07-27 15:46:36', 6, 1000, '2025-07-05 07:57:57', '2025-07-05 07:57:57', NULL),
(125, 'tas kamera', '8e67ba2c-3bb4-428e-ba48-373f15c7306b.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-05 07:58:47', '2025-07-05 07:58:47', NULL),
(126, 'kamera style', '7874ca11-24ea-4417-be0d-6a761b08897a.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-05 07:59:38', '2025-07-05 07:59:38', NULL),
(127, 'mesin pemotong biasa tiga pisau', '91417184-e6ac-45b2-a795-b7de5529a67e.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-05 08:01:10', '2025-07-05 08:01:10', NULL),
(128, 'radio', 'b6cb6a6c-ee54-4aed-8b76-6f092637ff62.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-07 04:58:30', '2025-07-07 04:58:30', NULL),
(129, 'handphone encryption', 'fc0d20b5-b453-48a8-99e1-7e6f53307c97.jpg', NULL, '2025-07-27 15:46:36', 6, 1000, '2025-07-07 05:19:48', '2025-07-07 05:19:48', NULL),
(130, 'alat tenis meja', '1b765bea-f17a-4af1-afe6-bd67dcad3188.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-07 05:22:27', '2025-07-07 05:22:27', NULL),
(131, 'pralatan jaringan', 'b4bf1322-8aea-421c-9ffc-0b8f19d2d7ab.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-07 05:27:09', '2025-07-07 05:27:09', NULL),
(132, 'memori programmer', '39f5fdce-32e5-429b-866d-012073747738.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 05:52:54', '2025-07-08 05:52:54', NULL),
(133, 'telescope tile varieble', '690e57f0-39a0-49d1-be72-4642328f7d68.jpg', NULL, '2025-07-27 15:46:36', 6, 1000, '2025-07-08 05:54:04', '2025-07-08 05:54:04', NULL),
(134, 'partisi meja akrilik', 'fc81ba44-e720-4751-8e60-894c62524562.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-08 05:55:15', '2025-07-08 05:55:15', NULL),
(135, 'sutil', '1b878ad1-5e8a-449b-9abc-2e4315bce4e4.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 05:57:49', '2025-07-08 05:57:49', NULL),
(136, 'panci', '2602d41b-b8f9-49ee-90c3-adfc775eefe6.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 05:58:39', '2025-07-08 05:58:39', NULL),
(137, 'wajan', 'b80e955f-3b03-49f9-b145-68e4d5b9cbcd.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 05:59:33', '2025-07-08 05:59:33', NULL),
(138, 'gelas', 'bef1f40b-2934-45dc-911a-2f41c49684b0.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 06:00:34', '2025-07-08 06:00:34', NULL),
(139, 'piring', '3891d0a3-9aaf-4ad4-8f1f-f58b6574a399.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 06:01:31', '2025-07-08 06:01:31', NULL),
(140, 'talang', '3c500044-5173-48d3-99d6-e30caab4dceb.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 06:02:34', '2025-07-08 06:02:34', NULL),
(141, 'sendok makan', '49d93f34-dd34-4880-82eb-733e1bf9a319.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 06:03:17', '2025-07-08 06:03:17', NULL),
(142, 'timbangan berat badan', 'e172dc69-35cf-494f-8691-27d0706eba1c.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 06:04:17', '2025-07-08 06:04:17', NULL),
(143, 'gorden kantor', '6cb24452-7e15-4be2-8d3b-a780cc7fb7b3.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-08 07:36:04', '2025-07-08 07:36:04', NULL),
(144, 'tenda', '700e93e1-1dd6-4a34-bd83-17b997673e4d.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 07:36:59', '2025-07-08 07:36:59', NULL),
(145, 'mouse komputer', 'd74b9c75-21e3-463d-8762-7f6170851e29.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 07:38:01', '2025-07-08 07:38:01', NULL),
(146, 'ring mic', 'e713311e-75f6-4f51-a482-d3e5c0025bd4.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 07:38:50', '2025-07-08 07:38:50', NULL),
(147, 'kaki speaker', 'dbd18d5a-3176-4d91-99ff-4160f6ab1efc.jpg', NULL, '2025-07-27 15:46:36', 2, 1000, '2025-07-08 07:39:20', '2025-07-08 07:39:20', NULL),
(148, 'tensi digital microlife', '9821a313-c099-4072-a414-5db1a5bf1c39.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-08 07:39:54', '2025-07-08 07:39:54', NULL),
(149, 'sandisk 32gb', '5303fc87-7758-4b8d-9563-1eb1699f34b0.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 07:40:27', '2025-07-08 07:40:27', NULL),
(150, 'stetoscope', '1877d7cd-bc55-4818-a4e0-55f66db656ed.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 07:41:00', '2025-07-08 07:41:00', NULL),
(151, 'pita pengukur', 'e69bca93-fa95-4183-8f03-08a154009349.jpg', NULL, '2025-07-27 15:46:36', 2, 1000, '2025-07-08 07:41:38', '2025-07-08 07:41:38', NULL),
(152, 'rak dinding', 'f435a9dd-17df-4319-bf6b-dbdce674b608.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 07:42:28', '2025-07-08 07:42:28', NULL),
(153, 'plang nama rt', 'bbbac112-4d0e-4d61-806a-43f54f0b743e.jpg', NULL, '2025-07-27 15:46:36', 7, 1000, '2025-07-08 07:52:10', '2025-07-08 07:52:10', NULL),
(154, 'penutup parit', '9090eb6e-e593-4c2b-b933-56eca8fc0796.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 07:52:54', '2025-07-08 07:52:54', NULL),
(155, 'safety con', '46e17991-d455-4a32-b88d-ef247ba49fd6.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 07:53:31', '2025-07-08 07:53:31', NULL),
(156, 'pipa besi', '664951ab-4e19-4daf-9e88-b80dae3a5e40.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 07:54:31', '2025-07-08 07:54:31', NULL),
(157, 'modem GSM', 'f7580851-5ebd-46a0-bea9-e62ed1d03cce.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 07:55:08', '2025-07-08 07:55:08', NULL),
(158, 'antena', '5116b0cf-08a7-4acc-ae90-fa51802d3faa.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-08 07:55:58', '2025-07-08 07:55:58', NULL),
(159, 'sling', 'dec65e99-feba-4217-a266-26a5291a9852.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-08 07:56:42', '2025-07-08 07:56:42', NULL),
(160, 'crosover tweter', '4d0fc1c2-62a6-4f16-9afa-30ce41aa98c9.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 07:57:32', '2025-07-08 07:57:32', NULL),
(161, 'spull tweter', '20475448-df21-4b37-b2ad-01da9bdeae3e.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 07:58:44', '2025-07-08 07:58:44', NULL),
(162, 'kabel mic + jack', 'a01f5db6-f490-4c93-8712-354f33fbda52.jpg', NULL, '2025-07-27 15:46:36', 2, 1000, '2025-07-08 08:00:23', '2025-07-08 08:00:23', NULL),
(163, 'mic bma 58', 'a6088577-3b0d-44e1-898f-9ae8c2d7c2f7.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 08:01:01', '2025-07-08 08:01:01', NULL),
(164, 'mic eurofone', 'c76f7fd9-04f5-45d7-8751-83b9388dc897.png', NULL, '2025-07-27 15:46:36', 2, 1000, '2025-07-08 08:01:51', '2025-07-08 08:01:51', NULL),
(165, 'mic wireless q2', '49ef4b41-a471-4b83-a700-b369275fb5a5.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 08:02:42', '2025-07-08 08:02:42', NULL),
(166, 'timah', '62c5617f-10f0-46da-9d0c-20b923683716.jpg', NULL, '2025-07-27 15:46:36', 6, 1000, '2025-07-08 08:03:22', '2025-07-08 08:03:22', NULL),
(167, 'viar', 'b63b0700-1e9b-4df3-8f09-260de90c0890.jpg', NULL, '2025-07-27 15:46:36', 5, 1000, '2025-07-08 08:04:19', '2025-07-14 09:25:59', NULL),
(168, 'kabel hdmi', 'a9fdb277-8f02-44e9-a323-0e53461f3595.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-08 08:04:56', '2025-07-08 08:04:56', NULL),
(169, 'kursi taman', '972096a6-ae4c-4d73-8477-0ea63bb01efc.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 08:05:35', '2025-07-08 08:05:35', NULL),
(170, 'meja kerja rt', '5bd6b3ab-be9e-4544-ac6b-4f23922702cf.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-08 08:06:12', '2025-07-14 22:55:56', NULL),
(171, 'kursi tunggu desa', '6caa3b0f-e9fd-48de-9e08-e105a6066a70.jpg', NULL, '2025-07-27 15:46:36', 6, 1000, '2025-07-08 08:07:25', '2025-07-08 08:07:25', NULL),
(172, 'ayunan', '0884cbe7-abbb-4a4f-8470-438597ca1eaa.jpg', NULL, '2025-07-27 15:46:36', 4, 1000, '2025-07-12 06:55:15', '2025-07-12 06:55:15', NULL),
(173, 'penghapus', '30a5328b-8f48-425e-bce6-a21744c9690a.jpg', NULL, '2025-07-27 15:46:36', 2, 1000, '2025-07-14 08:41:57', '2025-07-14 09:13:41', NULL),
(174, 'jack ando', '7c53c6ab-e86b-4b1a-90d5-5ff2eeb7f284.jpg', NULL, '2025-07-27 15:46:36', 3, 1000, '2025-07-14 23:08:41', '2025-07-14 23:08:41', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang_lelang`
--

CREATE TABLE `barang_lelang` (
  `id` int(11) NOT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `lelang_id` int(11) NOT NULL,
  `barangs_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `barang_lelang`
--

INSERT INTO `barang_lelang` (`id`, `jumlah`, `created_at`, `updated_at`, `lelang_id`, `barangs_id`) VALUES
(21, 5, '2025-06-28 06:10:43', '2025-06-28 06:10:43', 13, 91),
(22, 1, '2025-06-28 20:13:46', '2025-06-28 20:13:46', 14, 90),
(23, 1, '2025-06-30 20:09:09', '2025-06-30 20:09:09', 15, 91),
(24, 1, '2025-07-03 22:25:51', '2025-07-03 22:25:51', 16, 93),
(25, 1, '2025-07-03 22:31:52', '2025-07-03 22:31:52', 16, 78),
(26, 1, '2025-07-03 22:34:28', '2025-07-03 22:34:28', 16, 87),
(27, 5, '2025-07-03 22:39:10', '2025-07-03 22:39:10', 13, 78),
(28, 5, '2025-07-03 22:40:29', '2025-07-03 22:40:29', 17, 78),
(29, 1, '2025-08-06 03:45:33', '2025-08-06 03:45:33', 13, 84);

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_pembelians`
--

CREATE TABLE `detail_pembelians` (
  `id` int(11) NOT NULL,
  `qty` int(11) DEFAULT NULL,
  `subtotal` int(11) DEFAULT NULL,
  `tanggal_beli` date DEFAULT NULL,
  `tanggal_expired` date DEFAULT NULL,
  `harga_beli` int(11) DEFAULT NULL,
  `qty_terjual` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `pembelians_id` int(11) NOT NULL,
  `barangs_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `detail_pembelians`
--

INSERT INTO `detail_pembelians` (`id`, `qty`, `subtotal`, `tanggal_beli`, `tanggal_expired`, `harga_beli`, `qty_terjual`, `created_at`, `updated_at`, `deleted_at`, `pembelians_id`, `barangs_id`) VALUES
(96, 3, 1200000, '2023-07-07', NULL, 400000, NULL, '2023-07-07 10:31:58', '2023-07-07 10:31:58', NULL, 105, 78),
(97, 2, 1000000, '2023-07-10', NULL, 500000, NULL, '2023-07-09 21:09:03', '2023-07-09 21:09:03', NULL, 106, 84),
(98, 1, 60000000, '2023-07-13', NULL, 60000000, NULL, '2023-07-13 01:05:45', '2023-07-13 01:05:45', NULL, 107, 80),
(99, 1, 500000, '2025-06-28', NULL, 500000, NULL, '2025-06-28 04:57:52', '2025-06-28 04:57:52', NULL, 108, 79),
(100, 3, 3000000, '2025-06-28', NULL, 1000000, NULL, '2025-06-28 04:59:09', '2025-06-28 04:59:09', NULL, 109, 81),
(101, 4, 2000000, '2025-06-28', NULL, 500000, NULL, '2025-06-28 05:23:23', '2025-06-28 05:23:23', NULL, 110, 90),
(102, 5, 5000000, '2025-06-28', NULL, 1000000, NULL, '2025-06-28 05:25:37', '2025-06-28 05:25:37', NULL, 111, 85),
(103, 3, 6000000, '2025-06-28', NULL, 2000000, NULL, '2025-06-28 05:30:27', '2025-06-28 05:30:27', NULL, 112, 86),
(104, 10, 10000000, '2025-06-28', NULL, 1000000, NULL, '2025-06-28 05:33:53', '2025-06-28 05:33:53', NULL, 113, 87),
(105, 2, 1000000, '2025-06-28', NULL, 500000, NULL, '2025-06-28 05:36:06', '2025-06-28 05:36:06', NULL, 114, 88),
(106, 2, 4000000, '2025-06-28', NULL, 2000000, NULL, '2025-06-28 05:38:40', '2025-06-28 05:38:40', NULL, 115, 89),
(107, 10, 300000, '2025-06-28', NULL, 30000, NULL, '2025-06-28 06:03:55', '2025-06-28 06:03:55', NULL, 116, 91),
(108, 2, 200000, '2025-06-29', NULL, 100000, NULL, '2025-06-28 20:07:53', '2025-06-28 20:07:53', NULL, 117, 90),
(109, 5, 250000, NULL, NULL, 50000, NULL, '2025-07-03 22:13:16', '2025-07-03 22:13:16', NULL, 119, 93),
(110, 3, 3000000, '2025-07-11', NULL, 1000000, NULL, '2025-07-11 06:20:50', '2025-07-11 06:20:50', NULL, 120, 92),
(111, 3, 1500000, '2025-07-11', NULL, 500000, NULL, '2025-07-11 06:58:46', '2025-07-11 06:58:46', NULL, 121, 89),
(112, 5, 5000000, '2025-07-11', NULL, 1000000, NULL, '2025-07-11 07:02:12', '2025-07-11 07:02:12', NULL, 122, 89),
(113, 2, 200000, '2025-07-11', NULL, 100000, NULL, '2025-07-11 07:03:22', '2025-07-11 07:03:22', NULL, 123, 96),
(114, 3, 6000000, '2025-07-11', NULL, 2000000, NULL, '2025-07-11 07:04:48', '2025-07-11 07:04:48', NULL, 124, 95),
(115, 4, 2000000, '2025-07-11', NULL, 500000, NULL, '2025-07-11 07:06:05', '2025-07-11 07:06:05', NULL, 125, 89),
(116, 2, 6000000, '2025-07-11', NULL, 3000000, NULL, '2025-07-11 07:11:36', '2025-07-11 07:11:36', NULL, 126, 97),
(117, 2, 1000000, '2025-07-11', NULL, 500000, NULL, '2025-07-11 07:12:27', '2025-07-11 07:12:27', NULL, 127, 89),
(118, 4, 800000, '2025-07-11', NULL, 200000, NULL, '2025-07-11 07:14:39', '2025-07-11 07:14:39', NULL, 128, 98),
(119, 1, 200000, '2025-07-11', NULL, 200000, NULL, '2025-07-11 07:16:24', '2025-07-11 07:16:24', NULL, 129, 98),
(120, 2, 2000000, '2025-07-11', NULL, 1000000, NULL, '2025-07-11 07:20:57', '2025-07-11 07:20:57', NULL, 130, 99),
(121, 2, 600000, '2025-07-11', NULL, 300000, NULL, '2025-07-11 07:29:57', '2025-07-11 07:29:57', NULL, 131, 89),
(122, 2, 600000, '2025-07-11', NULL, 300000, NULL, '2025-07-11 07:31:08', '2025-07-11 07:31:08', NULL, 132, 89),
(123, 2, 400000, '2025-07-11', NULL, 200000, NULL, '2025-07-11 07:33:56', '2025-07-11 07:33:56', NULL, 133, 89),
(124, 2, 600000, '2025-07-11', NULL, 300000, NULL, '2025-07-11 07:34:43', '2025-07-11 07:34:43', NULL, 134, 89),
(125, 2, 6000000, '2025-07-11', NULL, 3000000, NULL, '2025-07-11 07:37:46', '2025-07-11 07:37:46', NULL, 135, 100),
(126, 3, 900000, '2025-07-11', NULL, 300000, NULL, '2025-07-11 11:15:25', '2025-07-11 11:15:25', NULL, 136, 94);

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_penghapusan`
--

CREATE TABLE `detail_penghapusan` (
  `id` int(11) NOT NULL,
  `qty` int(11) DEFAULT NULL,
  `keterangan` varchar(50) DEFAULT NULL,
  `bukti` varchar(50) DEFAULT NULL,
  `subtotal` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `penghapusan_id` int(11) NOT NULL,
  `barangs_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `detail_penghapusan`
--

INSERT INTO `detail_penghapusan` (`id`, `qty`, `keterangan`, `bukti`, `subtotal`, `created_at`, `updated_at`, `deleted_at`, `penghapusan_id`, `barangs_id`) VALUES
(57, 1, 'rusak', '1b39d9aa-4eab-4e17-989c-5f9ecb834ed9.jpg', NULL, '2023-07-07 10:43:00', '2023-07-07 10:43:00', NULL, 181, 78),
(58, 2, 'rusak', '33a74d7b-2092-4244-a5b3-bfa6242dcde6.jpeg', NULL, '2025-06-28 05:24:17', '2025-06-28 05:24:17', NULL, 182, 90),
(59, 1, 'lelang', '0dfc4f31-c4ba-48c3-b80f-60e4f02ae77a.jpeg', NULL, '2025-06-28 05:28:27', '2025-06-28 05:28:27', NULL, 185, 85),
(60, 1, 'hilang', '7558c07b-dd5c-4b18-ba3d-0139debadc31.jpeg', NULL, '2025-06-28 05:29:25', '2025-06-28 05:29:25', NULL, 186, 85),
(61, 2, 'rusak', '05dc47d0-4463-4e12-9a82-f8fc1fdcd0c6.jpeg', NULL, '2025-06-28 05:39:41', '2025-06-28 05:39:41', NULL, 187, 90),
(62, 3, 'lelang', 'e153250d-3116-4b95-ab97-620ef116c022.jpg', NULL, '2025-07-03 22:16:07', '2025-07-03 22:16:07', NULL, 188, 93),
(63, 1, 'rusak', '85137850-2e3b-4d64-b4a7-3674225b5ad5.jpg', NULL, '2025-07-11 06:53:59', '2025-07-11 06:53:59', NULL, 191, 91),
(64, 20, 'rusak', '613b3a3e-18e6-4da1-a10c-43936beb6f02.jpg', NULL, '2025-07-12 07:10:16', '2025-07-12 07:10:16', NULL, 192, 89);

-- --------------------------------------------------------

--
-- Struktur dari tabel `lelang`
--

CREATE TABLE `lelang` (
  `id` int(11) NOT NULL,
  `no_paket` varchar(45) DEFAULT NULL,
  `tgl_deadline` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `users_id` int(11) NOT NULL,
  `is_done` tinyint(4) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `lelang`
--

INSERT INTO `lelang` (`id`, `no_paket`, `tgl_deadline`, `created_at`, `updated_at`, `users_id`, `is_done`) VALUES
(13, 'paket 01', '2025-06-27 16:00:00', '2025-06-28 06:10:12', '2025-06-28 06:10:12', 11, 1),
(14, 'paket 02', '2025-06-28 16:00:00', '2025-06-28 20:12:57', '2025-06-28 20:12:57', 11, 1),
(15, 'paket 03', '2025-06-30 16:00:00', '2025-06-30 20:07:37', '2025-06-30 20:07:37', 11, 1),
(16, 'paket 04', '2025-07-03 16:00:00', '2025-07-03 22:24:25', '2025-07-03 22:24:25', 11, 1),
(17, 'paket 05', '2025-07-03 16:00:00', '2025-07-03 22:38:48', '2025-07-03 22:38:48', 11, 1),
(19, 'paket 07', '2025-08-05 16:00:00', '2025-08-06 03:44:53', '2025-08-06 03:44:53', 11, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembelians`
--

CREATE TABLE `pembelians` (
  `id` int(11) NOT NULL,
  `tempat` varchar(45) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `supliers_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `pembelians`
--

INSERT INTO `pembelians` (`id`, `tempat`, `tanggal`, `total`, `created_at`, `updated_at`, `deleted_at`, `supliers_id`) VALUES
(105, NULL, '2023-07-07', 1200000, '2023-07-07 10:31:58', '2025-06-28 04:55:22', '2025-06-28 04:55:22', 10),
(106, NULL, '2023-07-10', 1000000, '2023-07-09 21:09:03', '2025-06-28 04:55:28', '2025-06-28 04:55:28', 11),
(107, NULL, '2023-07-13', 60000000, '2023-07-13 01:05:45', '2025-06-28 04:55:33', '2025-06-28 04:55:33', 9),
(108, NULL, '2025-06-28', 500000, '2025-06-28 04:57:52', '2025-06-28 04:57:52', NULL, 11),
(109, NULL, '2025-06-28', 3000000, '2025-06-28 04:59:09', '2025-06-28 04:59:09', NULL, 13),
(110, NULL, '2025-06-28', 2000000, '2025-06-28 05:23:23', '2025-06-28 05:23:23', NULL, 13),
(111, NULL, '2025-06-28', 5000000, '2025-06-28 05:25:37', '2025-06-28 05:25:37', NULL, 13),
(112, NULL, '2025-06-28', 6000000, '2025-06-28 05:30:27', '2025-06-28 05:30:27', NULL, 13),
(113, NULL, '2025-06-28', 10000000, '2025-06-28 05:33:53', '2025-06-28 05:33:53', NULL, 13),
(114, NULL, '2025-06-28', 1000000, '2025-06-28 05:36:06', '2025-06-28 05:36:06', NULL, 13),
(115, NULL, '2025-06-28', 4000000, '2025-06-28 05:38:40', '2025-06-28 05:38:40', NULL, 11),
(116, NULL, '2025-06-28', 300000, '2025-06-28 06:03:55', '2025-06-28 06:03:55', NULL, 14),
(117, NULL, '2025-06-29', 200000, '2025-06-28 20:07:53', '2025-06-28 20:07:53', NULL, 13),
(119, NULL, '2025-07-04', 250000, '2025-07-03 22:13:16', '2025-07-03 22:13:16', NULL, 14),
(120, NULL, '2025-07-11', 3000000, '2025-07-11 06:20:50', '2025-07-11 06:20:50', NULL, 13),
(121, NULL, '2025-07-11', 1500000, '2025-07-11 06:58:46', '2025-07-11 07:00:56', '2025-07-11 07:00:56', 13),
(122, NULL, '2025-07-11', 5000000, '2025-07-11 07:02:12', '2025-07-11 07:07:07', '2025-07-11 07:07:07', 14),
(123, NULL, '2025-07-11', 200000, '2025-07-11 07:03:22', '2025-07-11 07:03:22', NULL, 13),
(124, NULL, '2025-07-11', 6000000, '2025-07-11 07:04:48', '2025-07-11 07:04:48', NULL, 13),
(125, NULL, '2025-07-11', 2000000, '2025-07-11 07:06:05', '2025-07-11 07:06:56', '2025-07-11 07:06:56', 13),
(126, NULL, '2025-07-11', 6000000, '2025-07-11 07:11:36', '2025-07-11 07:11:36', NULL, 13),
(127, NULL, '2025-07-11', 1000000, '2025-07-11 07:12:27', '2025-07-11 07:28:58', '2025-07-11 07:28:58', 14),
(128, NULL, '2025-07-11', 800000, '2025-07-11 07:14:39', '2025-07-11 07:14:39', NULL, 13),
(129, NULL, '2025-07-11', 200000, '2025-07-11 07:16:24', '2025-07-11 07:16:24', NULL, 13),
(130, NULL, '2025-07-11', 2000000, '2025-07-11 07:20:57', '2025-07-11 07:20:57', NULL, 14),
(131, NULL, '2025-07-11', 600000, '2025-07-11 07:29:57', '2025-07-11 07:31:38', '2025-07-11 07:31:38', 13),
(132, NULL, '2025-07-11', 600000, '2025-07-11 07:31:08', '2025-07-11 07:31:29', '2025-07-11 07:31:29', 14),
(133, NULL, '2025-07-11', 400000, '2025-07-11 07:33:56', '2025-07-11 07:35:22', '2025-07-11 07:35:22', 14),
(134, NULL, '2025-07-11', 600000, '2025-07-11 07:34:43', '2025-07-11 07:34:43', NULL, 14),
(135, NULL, '2025-07-11', 6000000, '2025-07-11 07:37:46', '2025-07-11 07:37:46', NULL, 14),
(136, NULL, '2025-07-11', 900000, '2025-07-11 11:15:25', '2025-07-11 11:15:25', NULL, 14);

-- --------------------------------------------------------

--
-- Struktur dari tabel `penawaran`
--

CREATE TABLE `penawaran` (
  `id` int(11) NOT NULL,
  `harga_penawaran` bigint(225) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `lelang_id` int(11) NOT NULL,
  `users_id` int(11) NOT NULL,
  `is_selected` tinyint(4) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `penawaran`
--

INSERT INTO `penawaran` (`id`, `harga_penawaran`, `created_at`, `updated_at`, `lelang_id`, `users_id`, `is_selected`) VALUES
(14, 200000, '2023-07-07 10:34:37', '2023-07-07 10:34:37', 7, 9, 0),
(15, 3000000, '2023-07-07 10:35:36', '2023-07-07 10:36:14', 7, 8, 1),
(16, 1000000, '2023-07-09 19:36:16', '2023-07-09 21:11:41', 8, 8, 1),
(17, 500000, '2023-07-09 21:10:56', '2023-07-09 21:10:56', 8, 8, 0),
(18, 500000, '2025-05-31 06:15:42', '2025-05-31 06:15:42', 9, 8, 0),
(19, 1000000, '2025-05-31 06:17:45', '2025-05-31 06:19:15', 9, 12, 1),
(20, 40000, '2025-06-28 05:07:52', '2025-06-28 05:10:19', 10, 12, 1),
(21, 30000, '2025-06-28 05:09:23', '2025-06-28 05:09:23', 10, 8, 0),
(22, 50000, '2025-06-28 05:17:17', '2025-06-28 05:19:03', 11, 8, 1),
(23, 40000, '2025-06-28 05:18:19', '2025-06-28 05:18:19', 11, 12, 0),
(24, 500000, '2025-06-28 05:43:46', '2025-06-28 05:44:31', 12, 12, 1),
(25, 10000, '2025-06-28 06:11:21', '2025-06-28 06:11:50', 13, 12, 1),
(26, 50000, '2025-06-28 20:15:28', '2025-06-28 20:15:28', 14, 8, 0),
(27, 60000, '2025-06-28 20:16:46', '2025-06-28 20:18:26', 14, 12, 1),
(28, 50000, '2025-06-30 20:10:35', '2025-06-30 20:13:55', 15, 12, 1),
(29, 30000, '2025-06-30 20:13:19', '2025-06-30 20:13:19', 15, 8, 0),
(30, 25000, '2025-07-03 22:29:17', '2025-07-03 22:30:19', 16, 12, 1),
(31, 30000, '2025-07-03 22:40:57', '2025-07-03 22:40:57', 17, 8, 0),
(32, 40000, '2025-07-03 22:41:34', '2025-07-03 22:42:08', 17, 12, 1),
(33, 5000, '2025-08-06 03:46:28', '2025-08-06 03:47:04', 19, 12, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `penghapusan`
--

CREATE TABLE `penghapusan` (
  `id` int(11) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `pembayaran` int(11) DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `penghapusan`
--

INSERT INTO `penghapusan` (`id`, `tanggal`, `pembayaran`, `total`, `created_at`, `updated_at`, `deleted_at`) VALUES
(181, '2023-07-07', NULL, NULL, '2023-07-07 10:43:00', '2023-07-07 10:43:00', NULL),
(182, '2025-06-28', NULL, NULL, '2025-06-28 05:24:17', '2025-07-14 06:07:53', '2025-07-14 06:07:53'),
(185, '2025-06-28', NULL, NULL, '2025-06-28 05:28:27', '2025-07-14 06:07:58', '2025-07-14 06:07:58'),
(186, '2025-06-28', NULL, NULL, '2025-06-28 05:29:25', '2025-06-30 06:14:30', '2025-06-30 06:14:30'),
(187, '2025-06-28', NULL, NULL, '2025-06-28 05:39:41', '2025-06-30 06:14:10', '2025-06-30 06:14:10'),
(188, '2025-07-04', NULL, NULL, '2025-07-03 22:16:07', '2025-07-03 22:16:07', NULL),
(191, '2025-07-11', NULL, NULL, '2025-07-11 06:53:57', '2025-07-11 06:53:57', NULL),
(192, '2025-07-12', NULL, NULL, '2025-07-12 07:10:16', '2025-07-12 07:10:16', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `supliers`
--

CREATE TABLE `supliers` (
  `id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `alamat` varchar(100) DEFAULT NULL,
  `no_telp` int(15) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `supliers`
--

INSERT INTO `supliers` (`id`, `name`, `alamat`, `no_telp`, `created_at`, `updated_at`, `deleted_at`) VALUES
(9, 'saharuddin', 'kersik', 12344444, '2023-07-07 10:29:51', '2025-05-31 05:51:53', '2025-05-31 05:51:53'),
(10, 'putrain', 'rapak lama', 1223333, '2023-07-07 10:30:06', '2025-05-31 05:51:58', '2025-05-31 05:51:58'),
(11, 'sely', 'kersik', 1222213, '2023-07-07 10:30:23', '2025-07-12 06:52:42', NULL),
(12, 'salman', 'rapak dalam', 31312121, '2023-07-07 10:30:42', '2023-07-07 10:30:42', NULL),
(13, 'rahmat', 'kersik', 8555555, '2025-05-31 05:52:38', '2025-05-31 05:52:38', NULL),
(14, 'khairul', 'kersik', 8554632, '2025-06-28 05:53:32', '2025-06-28 05:53:32', NULL),
(15, 'Yadz', 'Datah Bilang', 3150, '2025-07-24 23:02:42', '2025-07-24 23:03:02', '2025-07-24 23:03:02');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `name` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updatwd_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(45) DEFAULT NULL,
  `level` varchar(50) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `level`, `email`, `password`, `created_at`, `updated_at`, `deleted_at`) VALUES
(7, 'admin', 'admin', 'admin@gmail.com', '$2y$10$KxFJwDQQqGK.ab128SHUYeJ69zo6LByxIELIZFIigOu1Tf/49mdjW', '2023-04-07 19:52:30', '2023-04-07 19:52:30', NULL),
(8, 'sopianto', 'user', 'sopianto@gmail.com', '$2y$10$bwB.FzfXGRlEARYpFahJL.zYIPNz1WnAij1sf4Maf85BBZ5hkXGTq', '2023-04-07 19:59:46', '2023-04-07 19:59:46', NULL),
(9, 'Herman', 'user', 'herman@gmail.com', '$2y$10$LYAB0X17b32Jcd223Gt5mO.WqQ1oYregP9I.oiZtJ0oFfpStWBcqK', '2023-04-07 23:42:46', '2023-04-07 23:42:46', NULL),
(10, 'khairil', NULL, 'khairil@gmailcom', '$2y$10$6uKMJYJ6dikpLe8C0QC1Se4whFD/c421fIlE3DcIpWAvcLSf460w6', '2025-04-28 07:20:13', '2025-04-28 07:20:13', NULL),
(11, 'rahmat khairil', 'admin', 'rahmatkhairil63@gmail.com', '$2y$10$pbND1RZW3Wb5VOL7SrHaI.S04BsWJRpc64vaQ/3v62.ZWTUghcxDG', '2025-05-31 05:44:57', '2025-05-31 05:44:57', NULL),
(12, 'ilham', 'user', 'ilham@gmail.com', '$2y$10$17etLElNsdICstX0LmoQveG7cC3Y6E6S/m/CjAITjng/3RljsmqxG', '2025-05-31 06:16:46', '2025-05-31 06:16:46', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `barangs`
--
ALTER TABLE `barangs`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `barang_lelang`
--
ALTER TABLE `barang_lelang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_barang_lelang_lelang_idx` (`lelang_id`),
  ADD KEY `fk_barang_lelang_barangs1_idx` (`barangs_id`);

--
-- Indeks untuk tabel `detail_pembelians`
--
ALTER TABLE `detail_pembelians`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_detail_pembelians_pembelians1_idx` (`pembelians_id`),
  ADD KEY `fk_detail_pembelians_barangs1_idx` (`barangs_id`);

--
-- Indeks untuk tabel `detail_penghapusan`
--
ALTER TABLE `detail_penghapusan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_detail_penjualans_barangs1_idx` (`barangs_id`),
  ADD KEY `fk_detail_penjualans_penjualans1_idx` (`penghapusan_id`) USING BTREE;

--
-- Indeks untuk tabel `lelang`
--
ALTER TABLE `lelang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_lelang_users1_idx` (`users_id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pembelians`
--
ALTER TABLE `pembelians`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pembelians_supliers1_idx` (`supliers_id`);

--
-- Indeks untuk tabel `penawaran`
--
ALTER TABLE `penawaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_penawaran_lelang1_idx` (`lelang_id`),
  ADD KEY `fk_penawaran_users1_idx` (`users_id`);

--
-- Indeks untuk tabel `penghapusan`
--
ALTER TABLE `penghapusan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `supliers`
--
ALTER TABLE `supliers`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `barangs`
--
ALTER TABLE `barangs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=175;

--
-- AUTO_INCREMENT untuk tabel `barang_lelang`
--
ALTER TABLE `barang_lelang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT untuk tabel `detail_pembelians`
--
ALTER TABLE `detail_pembelians`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;

--
-- AUTO_INCREMENT untuk tabel `detail_penghapusan`
--
ALTER TABLE `detail_penghapusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT untuk tabel `lelang`
--
ALTER TABLE `lelang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pembelians`
--
ALTER TABLE `pembelians`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT untuk tabel `penawaran`
--
ALTER TABLE `penawaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT untuk tabel `penghapusan`
--
ALTER TABLE `penghapusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT untuk tabel `supliers`
--
ALTER TABLE `supliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `barang_lelang`
--
ALTER TABLE `barang_lelang`
  ADD CONSTRAINT `fk_barang_lelang_barangs1` FOREIGN KEY (`barangs_id`) REFERENCES `barangs` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_barang_lelang_lelang` FOREIGN KEY (`lelang_id`) REFERENCES `lelang` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Ketidakleluasaan untuk tabel `lelang`
--
ALTER TABLE `lelang`
  ADD CONSTRAINT `fk_lelang_users1` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Ketidakleluasaan untuk tabel `penawaran`
--
ALTER TABLE `penawaran`
  ADD CONSTRAINT `fk_penawaran_lelang1` FOREIGN KEY (`lelang_id`) REFERENCES `lelang` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_penawaran_users1` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
