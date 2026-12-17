-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 13_CreateViews.sql
-- =====================================================

USE QLThoiTrangSeWa;
GO

-- =====================================================
-- 1. VIEW DANH SACH SAN PHAM
-- =====================================================

CREATE OR ALTER VIEW dbo.vw_DanhSachSanPham
AS
SELECT
    SP.MaSP,
    SP.TenSP,
    DM.TenDM,
    SP.ChatLieu,
    SP.GioiTinh,
    SP.MoTa,
    SP.HinhAnh,
    COUNT(BT.MaBT) AS SoBienThe,
    MIN(BT.GiaBan) AS GiaBanThapNhat,
    MAX(BT.GiaBan) AS GiaBanCaoNhat,
    ISNULL(SUM(BT.SoLuongTon), 0) AS TongTonKho,
    SP.TrangThai
FROM dbo.SanPham SP
INNER JOIN dbo.DanhMuc DM
    ON SP.MaDM = DM.MaDM
LEFT JOIN dbo.BienTheSanPham BT
    ON SP.MaSP = BT.MaSP
GROUP BY
    SP.MaSP,
    SP.TenSP,
    DM.TenDM,
    SP.ChatLieu,
    SP.GioiTinh,
    SP.MoTa,
    SP.HinhAnh,
    SP.TrangThai;
GO

-- =====================================================
-- 2. VIEW QUAN LY TON KHO
-- =====================================================

CREATE OR ALTER VIEW dbo.vw_TonKho
AS
SELECT
    BT.MaBT,
    SP.MaSP,
    SP.TenSP,
    BT.KichThuoc,
    BT.MauSac,
    BT.GiaNhap,
    BT.GiaBan,
    BT.SoLuongTon,

    BT.SoLuongTon * BT.GiaNhap AS GiaTriTonKho,

    CASE
        WHEN BT.SoLuongTon = 0
            THEN N'Hết hàng'
        WHEN BT.SoLuongTon <= 5
            THEN N'Sắp hết hàng'
        ELSE N'Còn hàng'
    END AS TinhTrangTonKho,

    BT.TrangThai
FROM dbo.BienTheSanPham BT
INNER JOIN dbo.SanPham SP
    ON BT.MaSP = SP.MaSP;
GO

-- =====================================================
-- 3. VIEW CHI TIET HOA DON
-- =====================================================

CREATE OR ALTER VIEW dbo.vw_ChiTietHoaDon
AS
SELECT
    HD.MaHD,
    HD.NgayLap,

    ISNULL(KH.HoTen, N'Khách vãng lai')
        AS TenKhachHang,

    NV.HoTen AS TenNhanVien,
    SP.MaSP,
    SP.TenSP,
    BT.MaBT,
    BT.KichThuoc,
    BT.MauSac,
    CT.SoLuong,
    CT.DonGia,
    CT.ThanhTien,
    HD.PhuongThucThanhToan,
    HD.TrangThai
FROM dbo.HoaDon HD
INNER JOIN dbo.ChiTietHoaDon CT
    ON HD.MaHD = CT.MaHD
INNER JOIN dbo.BienTheSanPham BT
    ON CT.MaBT = BT.MaBT
INNER JOIN dbo.SanPham SP
    ON BT.MaSP = SP.MaSP
INNER JOIN dbo.NhanVien NV
    ON HD.MaNV = NV.MaNV
LEFT JOIN dbo.KhachHang KH
    ON HD.MaKH = KH.MaKH;
GO

-- =====================================================
-- 4. VIEW DOANH THU THEO NGAY
-- =====================================================

CREATE OR ALTER VIEW dbo.vw_DoanhThuTheoNgay
AS
SELECT
    CAST(NgayLap AS DATE) AS Ngay,
    COUNT(*) AS SoHoaDon,
    SUM(TongTien) AS TongTienHang,
    SUM(GiamGia) AS TongGiamGia,
    SUM(ThanhTien) AS DoanhThu
FROM dbo.HoaDon
WHERE TrangThai = N'Đã thanh toán'
GROUP BY CAST(NgayLap AS DATE);
GO

-- =====================================================
-- 5. VIEW DOANH THU THEO THANG
-- =====================================================

CREATE OR ALTER VIEW dbo.vw_DoanhThuTheoThang
AS
SELECT
    YEAR(NgayLap) AS Nam,
    MONTH(NgayLap) AS Thang,
    COUNT(*) AS SoHoaDon,
    SUM(TongTien) AS TongTienHang,
    SUM(GiamGia) AS TongGiamGia,
    SUM(ThanhTien) AS DoanhThu
FROM dbo.HoaDon
WHERE TrangThai = N'Đã thanh toán'
GROUP BY
    YEAR(NgayLap),
    MONTH(NgayLap);
GO

-- =====================================================
-- 6. VIEW SAN PHAM BAN CHAY
-- =====================================================

CREATE OR ALTER VIEW dbo.vw_SanPhamBanChay
AS
SELECT
    SP.MaSP,
    SP.TenSP,
    DM.TenDM,
    SUM(CT.SoLuong) AS TongSoLuongBan,
    SUM(CT.ThanhTien) AS TongTienHang
FROM dbo.ChiTietHoaDon CT
INNER JOIN dbo.HoaDon HD
    ON CT.MaHD = HD.MaHD
INNER JOIN dbo.BienTheSanPham BT
    ON CT.MaBT = BT.MaBT
INNER JOIN dbo.SanPham SP
    ON BT.MaSP = SP.MaSP
INNER JOIN dbo.DanhMuc DM
    ON SP.MaDM = DM.MaDM
WHERE HD.TrangThai = N'Đã thanh toán'
GROUP BY
    SP.MaSP,
    SP.TenSP,
    DM.TenDM;
GO

-- =====================================================
-- 7. VIEW KHACH HANG THAN THIET
-- =====================================================

CREATE OR ALTER VIEW dbo.vw_KhachHangThanThiet
AS
SELECT
    KH.MaKH,
    KH.HoTen,
    KH.SoDienThoai,
    KH.Email,
    KH.DiemTichLuy,

    COUNT(HD.MaHD) AS SoLanMuaHang,

    ISNULL(SUM(HD.ThanhTien), 0)
        AS TongChiTieu,

    CASE
        WHEN KH.DiemTichLuy >= 1000
            THEN N'Kim cương'
        WHEN KH.DiemTichLuy >= 500
            THEN N'Vàng'
        WHEN KH.DiemTichLuy >= 100
            THEN N'Bạc'
        ELSE N'Thành viên'
    END AS HangThanhVien

FROM dbo.KhachHang KH
LEFT JOIN dbo.HoaDon HD
    ON KH.MaKH = HD.MaKH
    AND HD.TrangThai = N'Đã thanh toán'
GROUP BY
    KH.MaKH,
    KH.HoTen,
    KH.SoDienThoai,
    KH.Email,
    KH.DiemTichLuy;
GO

-- =====================================================
-- 8. VIEW TONG QUAN HE THONG
-- =====================================================

CREATE OR ALTER VIEW dbo.vw_TongQuanHeThong
AS
SELECT

    (SELECT COUNT(*)
     FROM dbo.SanPham)
        AS TongSanPham,

    (SELECT COUNT(*)
     FROM dbo.BienTheSanPham)
        AS TongBienThe,

    (SELECT COUNT(*)
     FROM dbo.KhachHang)
        AS TongKhachHang,

    (SELECT COUNT(*)
     FROM dbo.NhanVien)
        AS TongNhanVien,

    (SELECT COUNT(*)
     FROM dbo.HoaDon
     WHERE TrangThai = N'Đã thanh toán')
        AS TongHoaDon,

    (SELECT COUNT(*)
     FROM dbo.PhieuNhap
     WHERE TrangThai = N'Đã nhập hàng')
        AS TongPhieuNhap,

    (SELECT ISNULL(SUM(SoLuongTon), 0)
     FROM dbo.BienTheSanPham)
        AS TongHangTonKho,

    (SELECT ISNULL(SUM(CT.SoLuong), 0)
     FROM dbo.ChiTietHoaDon CT
     INNER JOIN dbo.HoaDon HD
        ON CT.MaHD = HD.MaHD
     WHERE HD.TrangThai = N'Đã thanh toán')
        AS TongSanPhamDaBan,

    (SELECT ISNULL(SUM(ThanhTien), 0)
     FROM dbo.HoaDon
     WHERE TrangThai = N'Đã thanh toán')
        AS TongDoanhThu,

    (SELECT ISNULL(SUM(TongTien), 0)
     FROM dbo.PhieuNhap
     WHERE TrangThai = N'Đã nhập hàng')
        AS TongTienNhapHang,

    (SELECT COUNT(*)
     FROM dbo.BienTheSanPham
     WHERE SoLuongTon <= 5
       AND TrangThai = 1)
        AS SoBienTheSapHetHang;
GO

PRINT N'Tạo thành công 8 View thống kê!';
GO