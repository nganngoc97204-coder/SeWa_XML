-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 18_ExportSanPhamXML.sql
-- Chuc nang: Xuat san pham va bien the sang XML
-- =====================================================

USE QLThoiTrangSeWa;
GO

-- =====================================================
-- 1. KIEM TRA DU LIEU SAN PHAM
-- =====================================================

SELECT *
FROM dbo.SanPham
ORDER BY MaSP;
GO

-- =====================================================
-- 2. KIEM TRA DU LIEU BIEN THE
-- =====================================================

SELECT *
FROM dbo.BienTheSanPham
ORDER BY MaBT;
GO

-- =====================================================
-- 3. KIEM TRA SO LUONG DU LIEU
-- =====================================================

SELECT
    (SELECT COUNT(*)
     FROM dbo.SanPham) AS TongSanPham,

    (SELECT COUNT(*)
     FROM dbo.BienTheSanPham) AS TongBienThe,

    (SELECT SUM(SoLuongTon)
     FROM dbo.BienTheSanPham) AS TongHangTonKho;
GO

-- =====================================================
-- 4. XUAT SAN PHAM VA BIEN THE SANG XML
-- =====================================================

SELECT
    SP.MaSP AS [@MaSP],
    SP.MaDM AS [@MaDM],

    SP.TenSP AS [TenSP],
    SP.ChatLieu AS [ChatLieu],
    SP.GioiTinh AS [GioiTinh],
    SP.MoTa AS [MoTa],
    SP.HinhAnh AS [HinhAnh],
    SP.NgayTao AS [NgayTao],
    SP.TrangThai AS [TrangThai],

    (
        SELECT
            BT.MaBT AS [@MaBT],
            BT.KichThuoc AS [KichThuoc],
            BT.MauSac AS [MauSac],
            BT.GiaNhap AS [GiaNhap],
            BT.GiaBan AS [GiaBan],
            BT.SoLuongTon AS [SoLuongTon],
            BT.TrangThai AS [TrangThai]

        FROM dbo.BienTheSanPham BT

        WHERE BT.MaSP = SP.MaSP

        ORDER BY BT.MaBT

        FOR XML PATH('BienThe'),
                ROOT('DanhSachBienThe'),
                TYPE
    )

FROM dbo.SanPham SP

ORDER BY SP.MaSP

FOR XML PATH('SanPham'),
        ROOT('DanhSachSanPham'),
        TYPE;
GO

PRINT N'Xuất sản phẩm và biến thể sang XML thành công!';
GO