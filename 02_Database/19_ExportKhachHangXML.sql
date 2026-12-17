-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 19_ExportKhachHangXML.sql
-- Chuc nang: Xuat du lieu khach hang sang XML
-- =====================================================

USE QLThoiTrangSeWa;
GO

-- =====================================================
-- 1. KIEM TRA DU LIEU KHACH HANG
-- =====================================================

SELECT *
FROM dbo.KhachHang
ORDER BY MaKH;
GO

-- =====================================================
-- 2. KIEM TRA SO LUONG KHACH HANG
-- =====================================================

SELECT
    COUNT(*) AS TongKhachHang,
    SUM(DiemTichLuy) AS TongDiemTichLuy
FROM dbo.KhachHang;
GO

-- =====================================================
-- 3. XUAT DU LIEU KHACH HANG SANG XML
-- =====================================================

SELECT
    KH.MaKH AS [@MaKH],
    KH.HoTen AS [HoTen],
    KH.SoDienThoai AS [SoDienThoai],
    KH.Email AS [Email],
    KH.DiemTichLuy AS [DiemTichLuy]

FROM dbo.KhachHang KH

ORDER BY KH.MaKH

FOR XML PATH('KhachHang'),
        ROOT('DanhSachKhachHang'),
        TYPE;
GO

PRINT N'Xuất dữ liệu khách hàng sang XML thành công!';
GO