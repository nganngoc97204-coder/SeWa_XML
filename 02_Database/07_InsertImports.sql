
-- ==================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 07_InsertImports.sql
-- ==================================================

USE QLThoiTrangSeWa;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

-- ==================================================
-- 1. TAO 5 PHIEU NHAP
-- ==================================================

INSERT INTO PhieuNhap
(
    MaPN,
    MaNCC,
    MaNV,
    NgayNhap,
    GhiChu
)
VALUES
('PN001', 'NCC001', 'NV005',
 SYSDATETIME(), N'Nhập áo và quần nữ'),

('PN002', 'NCC002', 'NV005',
 SYSDATETIME(), N'Nhập chân váy và đầm nữ'),

('PN003', 'NCC003', 'NV005',
 SYSDATETIME(), N'Nhập áo khoác và set thời trang'),

('PN004', 'NCC004', 'NV005',
 SYSDATETIME(), N'Nhập túi xách và phụ kiện'),

('PN005', 'NCC005', 'NV005',
 SYSDATETIME(), N'Nhập giày dép nữ');


-- ==================================================
-- 2. THEM CHI TIET PHIEU NHAP
-- ==================================================

-- PN001: Ao va quan nu

INSERT INTO ChiTietPhieuNhap
(MaPN, MaBT, SoLuong, DonGiaNhap)
SELECT
    'PN001',
    MaBT,
    20,
    GiaNhap
FROM BienTheSanPham
WHERE MaSP BETWEEN 'SP001' AND 'SP005';


-- PN002: Chan vay va dam nu

INSERT INTO ChiTietPhieuNhap
(MaPN, MaBT, SoLuong, DonGiaNhap)
SELECT
    'PN002',
    MaBT,
    15,
    GiaNhap
FROM BienTheSanPham
WHERE MaSP BETWEEN 'SP006' AND 'SP010';


-- PN003: Ao khoac va set thoi trang

INSERT INTO ChiTietPhieuNhap
(MaPN, MaBT, SoLuong, DonGiaNhap)
SELECT
    'PN003',
    MaBT,
    12,
    GiaNhap
FROM BienTheSanPham
WHERE MaSP BETWEEN 'SP011' AND 'SP014';


-- PN004: Tui xach va phu kien

INSERT INTO ChiTietPhieuNhap
(MaPN, MaBT, SoLuong, DonGiaNhap)
SELECT
    'PN004',
    MaBT,
    25,
    GiaNhap
FROM BienTheSanPham
WHERE MaSP IN
(
    'SP015', 'SP016',
    'SP019', 'SP020'
);


-- PN005: Giay dep

INSERT INTO ChiTietPhieuNhap
(MaPN, MaBT, SoLuong, DonGiaNhap)
SELECT
    'PN005',
    MaBT,
    18,
    GiaNhap
FROM BienTheSanPham
WHERE MaSP IN ('SP017', 'SP018');


-- ==================================================
-- 3. XAC NHAN NHAP HANG
-- ==================================================

EXEC sp_XacNhanNhapHang 'PN001';
EXEC sp_XacNhanNhapHang 'PN002';
EXEC sp_XacNhanNhapHang 'PN003';
EXEC sp_XacNhanNhapHang 'PN004';
EXEC sp_XacNhanNhapHang 'PN005';

    COMMIT TRANSACTION;

    PRINT N'Hoàn thành dữ liệu nhập hàng SeWa!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO


-- ==================================================
-- 4. KIEM TRA DU LIEU
-- ==================================================

SELECT *
FROM PhieuNhap
ORDER BY MaPN;

SELECT *
FROM ChiTietPhieuNhap
ORDER BY MaPN, MaBT;

SELECT
    MaBT,
    MaSP,
    KichThuoc,
    MauSac,
    GiaNhap,
    GiaBan,
    SoLuongTon
FROM BienTheSanPham
ORDER BY MaBT;


-- THONG KE TONG HOP

SELECT COUNT(*) AS TongPhieuNhap
FROM PhieuNhap;

SELECT COUNT(*) AS TongChiTietPhieuNhap
FROM ChiTietPhieuNhap;

SELECT SUM(SoLuongTon) AS TongHangTonKho
FROM BienTheSanPham;

SELECT SUM(TongTien) AS TongTienNhapHang
FROM PhieuNhap
WHERE TrangThai = N'Đã nhập hàng';
GO
