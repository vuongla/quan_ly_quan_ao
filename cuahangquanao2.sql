-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 09, 2025 at 10:13 AM
-- Server version: 10.4.25-MariaDB
-- PHP Version: 8.1.10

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
-- Table structure for table `chitiethd`
--

CREATE TABLE `chitiethd` (
  `MAHD` varchar(10) NOT NULL,
  `MASP` varchar(10) NOT NULL,
  `SOLUONG` int(10) NOT NULL,
  `DONGIA` int(10) NOT NULL,
  `THANHTIEN` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `chitietsp`
--

CREATE TABLE `chitietsp` (
  `MASP` varchar(10) NOT NULL,
  `THUONGHIEU` varchar(50) NOT NULL,
  `MAUSAC` varchar(50) NOT NULL,
  `KICHCO` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `ctctkmhoadon`
--

CREATE TABLE `ctctkmhoadon` (
  `MAHD` varchar(10) NOT NULL,
  `MAKM` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `ctctkmsanpham`
--

CREATE TABLE `ctctkmsanpham` (
  `MASP` varchar(10) NOT NULL,
  `MAKM` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `ctphieunhap`
--

CREATE TABLE `ctphieunhap` (
  `MAPN` varchar(10) NOT NULL,
  `DONGIA` int(10) NOT NULL,
  `SOLUONG` int(10) NOT NULL,
  `THANHTIEN` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `cuahang`
--

CREATE TABLE `cuahang` (
  `MACH` varchar(10) NOT NULL,
  `DIACHI` varchar(50) NOT NULL,
  `SOHD` varchar(20) NOT NULL,
  `SOFAX` int(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `khuyenmai`
--

CREATE TABLE `khuyenmai` (
  `MAKM` varchar(10) NOT NULL,
  `LOAIKM` varchar(50) NOT NULL,
  `NGAYBD` date NOT NULL,
  `NGAYKT` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `loaisp`
--

CREATE TABLE `loaisp` (
  `MALOAI` varchar(20) NOT NULL,
  `TENLOAI` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `nhacungcap`
--

CREATE TABLE `nhacungcap` (
  `MANCC` varchar(10) NOT NULL,
  `MACH` varchar(10) NOT NULL,
  `SOLUONG` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `nhanvien`
--

CREATE TABLE `nhanvien` (
  `MANV` varchar(10) NOT NULL,
  `HO` varchar(10) NOT NULL,
  `TEN` varchar(10) NOT NULL,
  `LUONG` int(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `phieunhap`
--

CREATE TABLE `phieunhap` (
  `MAPN` varchar(10) NOT NULL,
  `NGAYNHAP` date NOT NULL,
  `MANV` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cuahang`
--
ALTER TABLE `cuahang`
  ADD PRIMARY KEY (`MACH`);

--
-- Indexes for table `hoadon`
--
ALTER TABLE `hoadon`
  ADD PRIMARY KEY (`MAHD`);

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
  ADD PRIMARY KEY (`MANCC`);

--
-- Indexes for table `nhanvien`
--
ALTER TABLE `nhanvien`
  ADD PRIMARY KEY (`MANV`);

--
-- Indexes for table `phieunhap`
--
ALTER TABLE `phieunhap`
  ADD PRIMARY KEY (`MAPN`);

--
-- Indexes for table `sanpham`
--
ALTER TABLE `sanpham`
  ADD PRIMARY KEY (`MASP`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- Thêm ràng buộc khóa ngoại

-- Khóa ngoại cho bảng chitiethd
ALTER TABLE `chitiethd`
ADD CONSTRAINT `fk_chitiethd_hoadon` FOREIGN KEY (`MAHD`) REFERENCES `hoadon`(`MAHD`),
ADD CONSTRAINT `fk_chitiethd_sanpham` FOREIGN KEY (`MASP`) REFERENCES `sanpham`(`MASP`);

-- Khóa ngoại cho bảng ctctkmhoadon
ALTER TABLE `ctctkmhoadon`
ADD CONSTRAINT `fk_ctctkmhoadon_hoadon` FOREIGN KEY (`MAHD`) REFERENCES `hoadon`(`MAHD`),
ADD CONSTRAINT `fk_ctctkmhoadon_khuyenmai` FOREIGN KEY (`MAKM`) REFERENCES `khuyenmai`(`MAKM`);

-- Khóa ngoại cho bảng ctctkmsanpham
ALTER TABLE `ctctkmsanpham`
ADD CONSTRAINT `fk_ctctkmsanpham_sanpham` FOREIGN KEY (`MASP`) REFERENCES `sanpham`(`MASP`),
ADD CONSTRAINT `fk_ctctkmsanpham_khuyenmai` FOREIGN KEY (`MAKM`) REFERENCES `khuyenmai`(`MAKM`);

-- Khóa ngoại cho bảng ctphieunhap
ALTER TABLE `ctphieunhap`
ADD CONSTRAINT `fk_ctphieunhap_phieunhap` FOREIGN KEY (`MAPN`) REFERENCES `phieunhap`(`MAPN`);

-- Khóa ngoại cho bảng hoadon
ALTER TABLE `hoadon`
ADD CONSTRAINT `fk_hoadon_nhanvien` FOREIGN KEY (`MANV`) REFERENCES `nhanvien`(`MANV`),
ADD CONSTRAINT `fk_hoadon_khuyenmai` FOREIGN KEY (`MAKM`) REFERENCES `khuyenmai`(`MAKM`);

-- Khóa ngoại cho bảng nhacungcap
ALTER TABLE `nhacungcap`
ADD CONSTRAINT `fk_nhacungcap_cuahang` FOREIGN KEY (`MACH`) REFERENCES `cuahang`(`MACH`);

-- Khóa ngoại cho bảng phieunhap
ALTER TABLE `phieunhap`
ADD CONSTRAINT `fk_phieunhap_nhanvien` FOREIGN KEY (`MANV`) REFERENCES `nhanvien`(`MANV`);

-- Thêm ràng buộc khóa ngoại cho các bảng khachhang, chitietsp, loaisp

-- Khóa ngoại cho bảng hoadon liên kết với khachhang (nếu có)

-- Khóa ngoại cho bảng chitietsp liên kết với bảng sanpham
ALTER TABLE `chitietsp`
ADD CONSTRAINT `fk_chitietsp_sanpham` FOREIGN KEY (`MASP`) REFERENCES `sanpham`(`MASP`);

-- Khóa ngoại cho bảng sanpham liên kết với bảng loaisp
