-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 21_ExportPhieuNhapXML.sql
-- Chuc nang: Xuat phieu nhap va chi tiet phieu nhap XML
-- =====================================================

USE QLThoiTrangSeWa;
GO

-- =====================================================
-- 1. KIEM TRA DU LIEU PHIEU NHAP
-- =====================================================

SELECT *
FROM dbo.PhieuNhap
ORDER BY MaPN;
GO

-- =====================================================
-- 2. KIEM TRA CHI TIET PHIEU NHAP
-- =====================================================

SELECT *
FROM dbo.ChiTietPhieuNhap
ORDER BY MaPN, MaBT;
GO

-- =====================================================
-- 3. THONG KE DU LIEU NHAP HANG
-- =====================================================

SELECT
    COUNT(*) AS TongPhieuNhap,
    SUM(TongTien) AS TongTienNhapHang
FROM dbo.PhieuNhap
WHERE TrangThai = N'Đã nhập hàng';
GO

SELECT
    COUNT(*) AS TongChiTietPhieuNhap,
    SUM(CT.SoLuong) AS TongSoLuongNhap
FROM dbo.ChiTietPhieuNhap CT
INNER JOIN dbo.PhieuNhap PN
    ON CT.MaPN = PN.MaPN
WHERE PN.TrangThai = N'Đã nhập hàng';
GO

-- =====================================================
-- 4. XUAT PHIEU NHAP VA CHI TIET SANG XML
-- =====================================================

SELECT
    PN.MaPN AS [@MaPN],
    PN.MaNCC AS [@MaNCC],
    PN.MaNV AS [@MaNV],

    NCC.TenNCC AS [TenNhaCungCap],
    NV.HoTen AS [TenNhanVien],

    PN.NgayNhap AS [NgayNhap],
    PN.TongTien AS [TongTien],
    PN.TrangThai AS [TrangThai],
    ISNULL(PN.GhiChu, N'') AS [GhiChu],

    (
        SELECT
            CT.MaBT AS [@MaBT],
            SP.MaSP AS [@MaSP],

            SP.TenSP AS [TenSP],
            BT.KichThuoc AS [KichThuoc],
            BT.MauSac AS [MauSac],

            CT.SoLuong AS [SoLuong],
            CT.DonGiaNhap AS [DonGiaNhap],
            CT.ThanhTien AS [ThanhTien]

        FROM dbo.ChiTietPhieuNhap CT

        INNER JOIN dbo.BienTheSanPham BT
            ON CT.MaBT = BT.MaBT

        INNER JOIN dbo.SanPham SP
            ON BT.MaSP = SP.MaSP

        WHERE CT.MaPN = PN.MaPN

        ORDER BY CT.MaBT

        FOR XML PATH('ChiTiet'),
                ROOT('DanhSachChiTiet'),
                TYPE
    )

FROM dbo.PhieuNhap PN

INNER JOIN dbo.NhaCungCap NCC
    ON PN.MaNCC = NCC.MaNCC

INNER JOIN dbo.NhanVien NV
    ON PN.MaNV = NV.MaNV

ORDER BY PN.MaPN

FOR XML PATH('PhieuNhap'),
        ROOT('DanhSachPhieuNhap'),
        TYPE;
GO

PRINT N'Xuất phiếu nhập và chi tiết phiếu nhập sang XML thành công!';
GO