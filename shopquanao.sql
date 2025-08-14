-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 05, 2025 at 11:20 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shopquanao`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `id` int(11) NOT NULL,
  `user` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_vietnamese_ci;

--
-- Dumping data for table `account`
--

INSERT INTO `account` (`id`, `user`, `password`) VALUES
(1, 'user', '123');

-- --------------------------------------------------------

--
-- Table structure for table `chitiethd`
--

CREATE TABLE `chitiethd` (
  `MAHD` varchar(10) NOT NULL,
  `MASP` varchar(10) NOT NULL,
  `SOLUONG` int(10) NOT NULL,
  `DONGIA` int(10) NOT NULL,
  `THANHTIEN` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chitiethd`
--

INSERT INTO `chitiethd` (`MAHD`, `MASP`, `SOLUONG`, `DONGIA`, `THANHTIEN`) VALUES
('HD01', 'SP01', 2, 500000, 1000000),
('HD02', 'SP04', 3, 50000, 150000),
('HD03', 'SP08', 5, 5000000, 25000000),
('HD04', 'SP06', 4, 800000, 3200000),
('HD05', 'SP07', 6, 300000, 1800000),
('HD06', 'SP06', 10, 210000, 2100000);

-- --------------------------------------------------------

--
-- Table structure for table `chitietsp`
--

CREATE TABLE `chitietsp` (
  `MASP` varchar(10) NOT NULL,
  `THUONGHIEU` varchar(50) NOT NULL,
  `MAUSAC` varchar(50) NOT NULL,
  `KICHCO` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chitietsp`
--

INSERT INTO `chitietsp` (`MASP`, `THUONGHIEU`, `MAUSAC`, `KICHCO`) VALUES
('SP08', 'Adidas', 'Den', 'XL'),
('SP07', 'Nike', 'Trang', 'L'),
('SP04', 'Kenzo', 'Do', 'M'),
('SP05', 'Evisu', 'Xanh', 'L'),
('SP01', 'Balenciaga', 'Den', 'XL'),
('SP02', 'Louis Vuitton', 'Vang', 'XXL'),
('SP03', 'Dior', 'Trang', 'S'),
('SP06', 'Versace', 'Hong', 'L');

-- --------------------------------------------------------

--
-- Table structure for table `ctctkmhoadon`
--

CREATE TABLE `ctctkmhoadon` (
  `MAHD` varchar(10) NOT NULL,
  `MAKM` varchar(10) NOT NULL,
  `TILEGIAM` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ctctkmhoadon`
--

INSERT INTO `ctctkmhoadon` (`MAHD`, `MAKM`, `TILEGIAM`) VALUES
('HD01', 'KM02', ''),
('HD01', 'KM02', ''),
('HD01', 'KM03', ''),
('HD02', 'KM03', ''),
('HD06', 'KM02', ''),
('HD05', 'KM01', '');

-- --------------------------------------------------------

--
-- Table structure for table `ctctkmsanpham`
--

CREATE TABLE `ctctkmsanpham` (
  `MASP` varchar(10) NOT NULL,
  `MAKM` varchar(10) NOT NULL,
  `TILEGIAM` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ctctkmsanpham`
--

INSERT INTO `ctctkmsanpham` (`MASP`, `MAKM`, `TILEGIAM`) VALUES
('SP02', 'KM03', ''),
('SP01', 'KM04', ''),
('SP04', 'KM01', ''),
('SP08', 'KM01', ''),
('SP06', 'KM03', ''),
('SP03', 'KM03', '');

-- --------------------------------------------------------

--
-- Table structure for table `ctphieunhap`
--

CREATE TABLE `ctphieunhap` (
  `MAPN` varchar(10) NOT NULL,
  `DONGIA` int(10) NOT NULL,
  `SOLUONG` int(10) NOT NULL,
  `THANHTIEN` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ctphieunhap`
--

INSERT INTO `ctphieunhap` (`MAPN`, `DONGIA`, `SOLUONG`, `THANHTIEN`) VALUES
('PN01', 45000, 50, 2250000),
('PN02', 60000, 50, 3000000),
('PN03', 20000, 200, 4000000),
('PN04', 100, 100000, 10000000);

-- --------------------------------------------------------

--
-- Table structure for table `cuahang`
--

CREATE TABLE `cuahang` (
  `MACH` varchar(10) NOT NULL,
  `DIACHI` varchar(50) NOT NULL,
  `SOHD` varchar(20) NOT NULL,
  `SOFAX` int(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cuahang`
--

INSERT INTO `cuahang` (`MACH`, `DIACHI`, `SOHD`, `SOFAX`) VALUES
('CH01', '456 Bui Vien', 'HD05', 12345),
('CH02', '123 Pham Ngu Lao', 'HD03', 12345),
('CH03', '123 ton duc thang', 'HD01', 1234),
('CH04', '27 Dao Su Tich', 'HD10', 12346),
('CH05', '56 Pham Hung', 'HD08', 12347),
('CH06', '67 Le Van Luong', 'HD05', 1232131),
('CH07', '45 Tran Hung Dao', 'HD04', 1236456),
('CH08', '238 An Duong Vuong', 'HD45', 1238956),
('CH09', '329 Ta Quang Buu', 'HD32', 124685),
('CH10', '564 Hoang Dieu', 'HD57', 124654);

-- --------------------------------------------------------

--
-- Table structure for table `hoadon`
--

CREATE TABLE `hoadon` (
  `MAHD` varchar(10) NOT NULL,
  `NGAYLAP` date NOT NULL,
  `MANV` varchar(10) NOT NULL,
  `MAKM` varchar(10) NOT NULL,
  `THANHTIEN` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hoadon`
--

INSERT INTO `hoadon` (`MAHD`, `NGAYLAP`, `MANV`, `MAKM`, `THANHTIEN`) VALUES
('HD01', '2025-05-04', 'NV01', 'KM01', 4500000),
('HD02', '2025-05-04', 'NV03', 'KM02', 30000000),
('HD03', '2025-05-02', 'NV04', 'KM01', 350000),
('HD04', '2025-05-01', 'NV02', 'KM02', 500000),
('HD05', '2025-05-04', 'NV04', 'KM02', 88000),
('HD06', '2025-04-30', 'NV03', 'KM01', 50000000),
('HD07', '2025-04-01', 'NV10', 'KM03', 500000),
('HD08', '2025-04-12', 'NV08', 'KM04', 6500000),
('HD09', '2025-04-20', 'NV06', 'KM02', 7500000),
('HD10', '2025-04-17', 'NV04', 'KM02', 3500000);

-- --------------------------------------------------------

--
-- Table structure for table `khachhang`
--

CREATE TABLE `khachhang` (
  `MAKH` varchar(10) NOT NULL,
  `HO` varchar(20) NOT NULL,
  `TEN` varchar(20) NOT NULL,
  `DIACHI` varchar(50) NOT NULL,
  `SDT` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `khachhang`
--

INSERT INTO `khachhang` (`MAKH`, `HO`, `TEN`, `DIACHI`, `SDT`) VALUES
('KH01', 'Nguyen', 'Nguyen', '123', 321),
('KH02', 'Van', 'Van', '456', 654),
('KH03', 'Thi', 'Thi', '789', 987),
('KH04', 'Lan', 'Lan', '890', 980),
('KH05', 'Dang', 'Dang', '124', 421),
('KH06', 'Luu', 'Luu', '231', 132),
('KH07', 'Le', 'Le', '543', 245),
('KH08', 'Tung', 'Tung', '675', 578),
('KH09', 'Giang', 'Giang', '753', 357),
('KH10', 'Hoang', 'Hoang', '246', 680);

-- --------------------------------------------------------

--
-- Table structure for table `khuyenmai`
--

CREATE TABLE `khuyenmai` (
  `MAKM` varchar(10) NOT NULL,
  `LOAIKM` varchar(50) NOT NULL,
  `NGAYBD` date NOT NULL,
  `NGAYKT` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `khuyenmai`
--

INSERT INTO `khuyenmai` (`MAKM`, `LOAIKM`, `NGAYBD`, `NGAYKT`) VALUES
('KM01', 'Khuyen mai hoa don', '2025-05-01', '2025-05-21'),
('KM02', 'Khuyen mai san pham', '2025-05-04', '2025-05-22'),
('KM03', 'Khuyen mai 30 thang 4', '2025-04-27', '2025-05-02'),
('KM04', 'Khuyen mai Gio to', '2025-04-13', '2025-04-20');

-- --------------------------------------------------------

--
-- Table structure for table `loaisp`
--

CREATE TABLE `loaisp` (
  `MALOAI` varchar(20) NOT NULL,
  `TENLOAI` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loaisp`
--

INSERT INTO `loaisp` (`MALOAI`, `TENLOAI`) VALUES
('LOAI02', 'Sweater'),
('LOAI1', 'Ao thun'),
('LOAI3', 'Ao tay dai'),
('LOAI4', 'Ao khoac'),
('LOAI5', 'Quan short'),
('LOAI6', 'Quan jean');

-- --------------------------------------------------------

--
-- Table structure for table `nhacungcap`
--

CREATE TABLE `nhacungcap` (
  `MANCC` varchar(10) NOT NULL,
  `MACH` varchar(10) NOT NULL,
  `SOLUONG` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nhacungcap`
--

INSERT INTO `nhacungcap` (`MANCC`, `MACH`, `SOLUONG`) VALUES
('NCC01', 'CH01', 778),
('NCC02', 'CH02', 2345),
('NCC03', 'CH02', 500),
('NCC04', 'CH09', 420),
('NCC05', 'CH06', 380),
('NCC06', 'CH09', 240),
('NCC07', 'CH05', 220),
('NCC08', 'CH07', 120),
('NCC09', 'CH08', 365),
('NCC10', 'CH03', 210);

-- --------------------------------------------------------

--
-- Table structure for table `nhanvien`
--

CREATE TABLE `nhanvien` (
  `MANV` varchar(10) NOT NULL,
  `HO` varchar(10) NOT NULL,
  `TEN` varchar(10) NOT NULL,
  `LUONG` int(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nhanvien`
--

INSERT INTO `nhanvien` (`MANV`, `HO`, `TEN`, `LUONG`) VALUES
('NV01', 'Nguyen', 'Van A', 5000000),
('NV02', 'Nguyen', 'Thi Lan', 6000000),
('NV03', 'Nguyen', 'Phuong Yen', 5500000),
('NV04', 'Le', 'Van B', 8000000),
('NV05', 'Nguyen', 'Van Luu', 5000000),
('NV06', 'Nguyen', 'Thi Lan', 4500000),
('NV07', 'Nguyen', 'Nhu', 6500000),
('NV08', 'Le', 'Hiha', 5500000),
('NV09', 'Lam', 'Linh', 9500000),
('NV10', 'Minh', 'Man', 10000000);

-- --------------------------------------------------------

--
-- Table structure for table `phieunhap`
--

CREATE TABLE `phieunhap` (
  `MAPN` varchar(10) NOT NULL,
  `NGAYNHAP` date NOT NULL,
  `MANV` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `phieunhap`
--

INSERT INTO `phieunhap` (`MAPN`, `NGAYNHAP`, `MANV`) VALUES
('PN01', '2025-04-23', 'NV02'),
('PN02', '2025-04-23', 'NV01'),
('PN03', '2025-05-02', 'NV04'),
('PN04', '2025-05-04', 'NV03');

-- --------------------------------------------------------

--
-- Table structure for table `sanpham`
--

CREATE TABLE `sanpham` (
  `MASP` varchar(10) NOT NULL,
  `TENSP` varchar(50) NOT NULL,
  `GIA` int(10) NOT NULL,
  `SL` int(10) NOT NULL,
  `ĐVT` varchar(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sanpham`
--

INSERT INTO `sanpham` (`MASP`, `TENSP`, `GIA`, `SL`, `ĐVT`) VALUES
('SP01', 'Ao Denim', 500000, 10, 'VND'),
('SP02', 'Ao thun', 350000, 20, 'VND'),
('SP03', 'Ao tay dai', 480000, 15, 'VND'),
('SP04', 'Ao hoodie', 570000, 40, 'VND'),
('SP05', 'Ao ba lo', 120000, 45, 'VND'),
('SP06', 'Ao tay lung', 220000, 30, 'VND'),
('SP07', 'Ao bombet', 330000, 20, 'VND'),
('SP08', 'Ao sweater', 350000, 20, 'VND');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chitiethd`
--
ALTER TABLE `chitiethd`
  ADD KEY `fk_chitiethd_hoadon` (`MAHD`),
  ADD KEY `fk_chitiethd_sanpham` (`MASP`);

--
-- Indexes for table `chitietsp`
--
ALTER TABLE `chitietsp`
  ADD KEY `fk_chitietsp_sanpham` (`MASP`);

--
-- Indexes for table `ctctkmhoadon`
--
ALTER TABLE `ctctkmhoadon`
  ADD KEY `fk_ctctkmhoadon_hoadon` (`MAHD`),
  ADD KEY `fk_ctctkmhoadon_khuyenmai` (`MAKM`);

--
-- Indexes for table `ctctkmsanpham`
--
ALTER TABLE `ctctkmsanpham`
  ADD KEY `fk_ctctkmsanpham_sanpham` (`MASP`),
  ADD KEY `fk_ctctkmsanpham_khuyenmai` (`MAKM`);

--
-- Indexes for table `ctphieunhap`
--
ALTER TABLE `ctphieunhap`
  ADD KEY `fk_ctphieunhap_phieunhap` (`MAPN`);

--
-- Indexes for table `cuahang`
--
ALTER TABLE `cuahang`
  ADD PRIMARY KEY (`MACH`);

--
-- Indexes for table `hoadon`
--
ALTER TABLE `hoadon`
  ADD PRIMARY KEY (`MAHD`),
  ADD KEY `fk_hoadon_nhanvien` (`MANV`),
  ADD KEY `fk_hoadon_khuyenmai` (`MAKM`);

--
-- Indexes for table `khachhang`
--
ALTER TABLE `khachhang`
  ADD PRIMARY KEY (`MAKH`);

--
-- Indexes for table `khuyenmai`
--
ALTER TABLE `khuyenmai`
  ADD PRIMARY KEY (`MAKM`);

--
-- Indexes for table `loaisp`
--
ALTER TABLE `loaisp`
  ADD PRIMARY KEY (`MALOAI`);

--
-- Indexes for table `nhacungcap`
--
ALTER TABLE `nhacungcap`
  ADD PRIMARY KEY (`MANCC`),
  ADD KEY `fk_nhacungcap_cuahang` (`MACH`);

--
-- Indexes for table `nhanvien`
--
ALTER TABLE `nhanvien`
  ADD PRIMARY KEY (`MANV`);

--
-- Indexes for table `phieunhap`
--
ALTER TABLE `phieunhap`
  ADD PRIMARY KEY (`MAPN`),
  ADD KEY `fk_phieunhap_nhanvien` (`MANV`);

--
-- Indexes for table `sanpham`
--
ALTER TABLE `sanpham`
  ADD PRIMARY KEY (`MASP`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `chitiethd`
--
ALTER TABLE `chitiethd`
  ADD CONSTRAINT `fk_chitiethd_hoadon` FOREIGN KEY (`MAHD`) REFERENCES `hoadon` (`MAHD`),
  ADD CONSTRAINT `fk_chitiethd_sanpham` FOREIGN KEY (`MASP`) REFERENCES `sanpham` (`MASP`);

--
-- Constraints for table `chitietsp`
--
ALTER TABLE `chitietsp`
  ADD CONSTRAINT `fk_chitietsp_sanpham` FOREIGN KEY (`MASP`) REFERENCES `sanpham` (`MASP`);

--
-- Constraints for table `ctctkmhoadon`
--
ALTER TABLE `ctctkmhoadon`
  ADD CONSTRAINT `fk_ctctkmhoadon_hoadon` FOREIGN KEY (`MAHD`) REFERENCES `hoadon` (`MAHD`),
  ADD CONSTRAINT `fk_ctctkmhoadon_khuyenmai` FOREIGN KEY (`MAKM`) REFERENCES `khuyenmai` (`MAKM`);

--
-- Constraints for table `ctctkmsanpham`
--
ALTER TABLE `ctctkmsanpham`
  ADD CONSTRAINT `fk_ctctkmsanpham_khuyenmai` FOREIGN KEY (`MAKM`) REFERENCES `khuyenmai` (`MAKM`),
  ADD CONSTRAINT `fk_ctctkmsanpham_sanpham` FOREIGN KEY (`MASP`) REFERENCES `sanpham` (`MASP`);

--
-- Constraints for table `ctphieunhap`
--
ALTER TABLE `ctphieunhap`
  ADD CONSTRAINT `fk_ctphieunhap_phieunhap` FOREIGN KEY (`MAPN`) REFERENCES `phieunhap` (`MAPN`);

--
-- Constraints for table `hoadon`
--
ALTER TABLE `hoadon`
  ADD CONSTRAINT `fk_hoadon_khuyenmai` FOREIGN KEY (`MAKM`) REFERENCES `khuyenmai` (`MAKM`),
  ADD CONSTRAINT `fk_hoadon_nhanvien` FOREIGN KEY (`MANV`) REFERENCES `nhanvien` (`MANV`);

--
-- Constraints for table `nhacungcap`
--
ALTER TABLE `nhacungcap`
  ADD CONSTRAINT `fk_nhacungcap_cuahang` FOREIGN KEY (`MACH`) REFERENCES `cuahang` (`MACH`);

--
-- Constraints for table `phieunhap`
--
ALTER TABLE `phieunhap`
  ADD CONSTRAINT `fk_phieunhap_nhanvien` FOREIGN KEY (`MANV`) REFERENCES `nhanvien` (`MANV`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
