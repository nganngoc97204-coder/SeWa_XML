-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 17_ExportDanhMucXML.sql
-- Chuc nang: Xuat du lieu danh muc sang XML
-- =====================================================

USE QLThoiTrangSeWa;
GO

-- =====================================================
-- 1. KIEM TRA DU LIEU DANH MUC
-- =====================================================

SELECT *
FROM dbo.DanhMuc
ORDER BY MaDM;
GO

-- =====================================================
-- 2. KIEM TRA SO LUONG DANH MUC
-- =====================================================

SELECT COUNT(*) AS TongDanhMuc
FROM dbo.DanhMuc;
GO

-- =====================================================
-- 3. CHUYEN DOI DU LIEU SANG XML
-- =====================================================

SELECT
    MaDM AS [@MaDM],
    TenDM AS [TenDM],
    MoTa AS [MoTa],
    TrangThai AS [TrangThai]
FROM dbo.DanhMuc
ORDER BY MaDM
FOR XML PATH('DanhMuc'),
        ROOT('DanhSachDanhMuc'),
        TYPE;
GO

PRINT N'Xuất dữ liệu danh mục sang XML thành công!';
GO