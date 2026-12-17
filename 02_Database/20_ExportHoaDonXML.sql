-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 20_ExportHoaDonXML.sql
-- Chuc nang: Xuat hoa don va chi tiet hoa don sang XML
-- =====================================================

USE QLThoiTrangSeWa;
GO

-- =====================================================
-- 1. KIEM TRA DU LIEU HOA DON
-- =====================================================

SELECT *
FROM dbo.HoaDon
ORDER BY MaHD;
GO

-- =====================================================
-- 2. KIEM TRA CHI TIET HOA DON
-- =====================================================

SELECT *
FROM dbo.ChiTietHoaDon
ORDER BY MaHD, MaBT;
GO

-- =====================================================
-- 3. THONG KE DU LIEU BAN HANG
-- =====================================================

SELECT
    COUNT(*) AS TongHoaDon,
    SUM(TongTien) AS TongTienHang,
    SUM(GiamGia) AS TongGiamGia,
    SUM(ThanhTien) AS TongDoanhThu
FROM dbo.HoaDon
WHERE TrangThai = N'Đã thanh toán';
GO

SELECT
    COUNT(*) AS TongChiTietHoaDon,
    SUM(CT.SoLuong) AS TongSanPhamDaBan
FROM dbo.ChiTietHoaDon CT
INNER JOIN dbo.HoaDon HD
    ON CT.MaHD = HD.MaHD
WHERE HD.TrangThai = N'Đã thanh toán';
GO

-- =====================================================
-- 4. XUAT HOA DON VA CHI TIET HOA DON SANG XML
-- =====================================================

SELECT
    HD.MaHD AS [@MaHD],
    HD.MaKH AS [@MaKH],
    HD.MaNV AS [@MaNV],

    KH.HoTen AS [TenKhachHang],
    NV.HoTen AS [TenNhanVien],

    HD.NgayLap AS [NgayLap],
    HD.TongTien AS [TongTien],
    HD.GiamGia AS [GiamGia],
    HD.ThanhTien AS [ThanhTien],

    HD.PhuongThucThanhToan AS [PhuongThucThanhToan],
    HD.TrangThai AS [TrangThai],
    ISNULL(HD.GhiChu, N'') AS [GhiChu],

    (
        SELECT
            CT.MaBT AS [@MaBT],
            SP.MaSP AS [@MaSP],

            SP.TenSP AS [TenSP],
            BT.KichThuoc AS [KichThuoc],
            BT.MauSac AS [MauSac],

            CT.SoLuong AS [SoLuong],
            CT.DonGia AS [DonGia],
            CT.ThanhTien AS [ThanhTien]

        FROM dbo.ChiTietHoaDon CT

        INNER JOIN dbo.BienTheSanPham BT
            ON CT.MaBT = BT.MaBT

        INNER JOIN dbo.SanPham SP
            ON BT.MaSP = SP.MaSP

        WHERE CT.MaHD = HD.MaHD

        ORDER BY CT.MaBT

        FOR XML PATH('ChiTiet'),
                ROOT('DanhSachChiTiet'),
                TYPE
    )

FROM dbo.HoaDon HD

LEFT JOIN dbo.KhachHang KH
    ON HD.MaKH = KH.MaKH

INNER JOIN dbo.NhanVien NV
    ON HD.MaNV = NV.MaNV

ORDER BY HD.MaHD

FOR XML PATH('HoaDon'),
        ROOT('DanhSachHoaDon'),
        TYPE;
GO

PRINT N'Xuất hóa đơn và chi tiết hóa đơn sang XML thành công!';
GO