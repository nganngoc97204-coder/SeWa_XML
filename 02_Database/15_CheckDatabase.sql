-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 15_CheckDatabase.sql
-- Chuc nang: Kiem tra tong the co so du lieu
-- =====================================================

USE QLThoiTrangSeWa;
GO

SET NOCOUNT ON;
GO

-- =====================================================
-- 1. KIEM TRA CO SO DU LIEU
-- =====================================================

SELECT
    DB_NAME() AS TenCoSoDuLieu,
    SYSDATETIME() AS ThoiGianKiemTra;
GO

-- =====================================================
-- 2. KIEM TRA DANH SACH BANG
-- =====================================================

SELECT
    name AS TenBang
FROM sys.tables
WHERE is_ms_shipped = 0
ORDER BY name;

SELECT
    COUNT(*) AS TongSoBang
FROM sys.tables
WHERE is_ms_shipped = 0;
GO

-- =====================================================
-- 3. KIEM TRA SO LUONG DU LIEU
-- =====================================================

SELECT N'Danh mục' AS TenBang,
       COUNT(*) AS SoLuong
FROM dbo.DanhMuc

UNION ALL

SELECT N'Nhà cung cấp', COUNT(*)
FROM dbo.NhaCungCap

UNION ALL

SELECT N'Nhân viên', COUNT(*)
FROM dbo.NhanVien

UNION ALL

SELECT N'Tài khoản', COUNT(*)
FROM dbo.TaiKhoan

UNION ALL

SELECT N'Khách hàng', COUNT(*)
FROM dbo.KhachHang

UNION ALL

SELECT N'Sản phẩm', COUNT(*)
FROM dbo.SanPham

UNION ALL

SELECT N'Biến thể sản phẩm', COUNT(*)
FROM dbo.BienTheSanPham

UNION ALL

SELECT N'Phiếu nhập', COUNT(*)
FROM dbo.PhieuNhap

UNION ALL

SELECT N'Chi tiết phiếu nhập', COUNT(*)
FROM dbo.ChiTietPhieuNhap

UNION ALL

SELECT N'Hóa đơn', COUNT(*)
FROM dbo.HoaDon

UNION ALL

SELECT N'Chi tiết hóa đơn', COUNT(*)
FROM dbo.ChiTietHoaDon;
GO

-- =====================================================
-- 4. KIEM TRA STORED PROCEDURE
-- =====================================================

SELECT
    name AS TenThuTuc,
    create_date AS NgayTao,
    modify_date AS NgayCapNhat
FROM sys.procedures
WHERE is_ms_shipped = 0
ORDER BY name;

SELECT
    COUNT(*) AS TongSoThuTuc
FROM sys.procedures
WHERE is_ms_shipped = 0;
GO

-- =====================================================
-- 5. KIEM TRA VIEW
-- =====================================================

SELECT
    name AS TenView
FROM sys.views
WHERE is_ms_shipped = 0
ORDER BY name;

SELECT
    COUNT(*) AS TongSoView
FROM sys.views
WHERE is_ms_shipped = 0;
GO

-- =====================================================
-- 6. KIEM TRA TONG QUAN HE THONG
-- =====================================================

SELECT *
FROM dbo.vw_TongQuanHeThong;
GO

-- =====================================================
-- 7. DOI CHIEU SO LUONG HANG TON KHO
-- =====================================================

DECLARE @TongNhap INT;
DECLARE @TongBan INT;
DECLARE @TongTon INT;

SELECT @TongNhap = ISNULL(SUM(CT.SoLuong), 0)
FROM dbo.ChiTietPhieuNhap CT
INNER JOIN dbo.PhieuNhap PN
    ON CT.MaPN = PN.MaPN
WHERE PN.TrangThai = N'Đã nhập hàng';

SELECT @TongBan = ISNULL(SUM(CT.SoLuong), 0)
FROM dbo.ChiTietHoaDon CT
INNER JOIN dbo.HoaDon HD
    ON CT.MaHD = HD.MaHD
WHERE HD.TrangThai = N'Đã thanh toán';

SELECT @TongTon = ISNULL(SUM(SoLuongTon), 0)
FROM dbo.BienTheSanPham;

SELECT
    @TongNhap AS TongHangNhap,
    @TongBan AS TongHangDaBan,
    @TongNhap - @TongBan AS TonKhoDuKien,
    @TongTon AS TonKhoThucTe,

    CASE
        WHEN @TongNhap - @TongBan = @TongTon
        THEN N'Đạt'
        ELSE N'Không đạt'
    END AS KetQuaKiemTra;
GO

-- =====================================================
-- 8. KIEM TRA TON KHO TUNG BIEN THE
-- =====================================================

;WITH HangNhap AS
(
    SELECT
        CT.MaBT,
        SUM(CT.SoLuong) AS TongNhap
    FROM dbo.ChiTietPhieuNhap CT
    INNER JOIN dbo.PhieuNhap PN
        ON CT.MaPN = PN.MaPN
    WHERE PN.TrangThai = N'Đã nhập hàng'
    GROUP BY CT.MaBT
),
HangBan AS
(
    SELECT
        CT.MaBT,
        SUM(CT.SoLuong) AS TongBan
    FROM dbo.ChiTietHoaDon CT
    INNER JOIN dbo.HoaDon HD
        ON CT.MaHD = HD.MaHD
    WHERE HD.TrangThai = N'Đã thanh toán'
    GROUP BY CT.MaBT
)
SELECT
    BT.MaBT,
    BT.MaSP,
    ISNULL(HN.TongNhap, 0) AS TongNhap,
    ISNULL(HB.TongBan, 0) AS TongBan,
    BT.SoLuongTon AS TonKhoThucTe
FROM dbo.BienTheSanPham BT
LEFT JOIN HangNhap HN
    ON BT.MaBT = HN.MaBT
LEFT JOIN HangBan HB
    ON BT.MaBT = HB.MaBT
WHERE BT.SoLuongTon <>
      ISNULL(HN.TongNhap, 0)
      - ISNULL(HB.TongBan, 0);
GO

-- =====================================================
-- 9. KIEM TRA DOANH THU
-- =====================================================

SELECT
    COUNT(*) AS TongHoaDonDaThanhToan,
    ISNULL(SUM(TongTien), 0) AS TongTienHang,
    ISNULL(SUM(GiamGia), 0) AS TongGiamGia,
    ISNULL(SUM(ThanhTien), 0) AS TongDoanhThu
FROM dbo.HoaDon
WHERE TrangThai = N'Đã thanh toán';
GO

-- =====================================================
-- 10. KIEM TRA TONG TIEN HOA DON
-- =====================================================

SELECT
    HD.MaHD,
    HD.TongTien,
    ISNULL(SUM(CT.ThanhTien), 0) AS TongChiTiet
FROM dbo.HoaDon HD
LEFT JOIN dbo.ChiTietHoaDon CT
    ON HD.MaHD = CT.MaHD
WHERE HD.TrangThai = N'Đã thanh toán'
GROUP BY HD.MaHD, HD.TongTien
HAVING HD.TongTien <>
       ISNULL(SUM(CT.ThanhTien), 0);
GO

-- =====================================================
-- 11. KIEM TRA TONG TIEN PHIEU NHAP
-- =====================================================

SELECT
    PN.MaPN,
    PN.TongTien,
    ISNULL(SUM(CT.ThanhTien), 0) AS TongChiTiet
FROM dbo.PhieuNhap PN
LEFT JOIN dbo.ChiTietPhieuNhap CT
    ON PN.MaPN = CT.MaPN
WHERE PN.TrangThai = N'Đã nhập hàng'
GROUP BY PN.MaPN, PN.TongTien
HAVING PN.TongTien <>
       ISNULL(SUM(CT.ThanhTien), 0);
GO

-- =====================================================
-- 12. KIEM TRA DIEM TICH LUY KHACH HANG
-- =====================================================

SELECT
    KH.MaKH,
    KH.HoTen,
    KH.DiemTichLuy AS DiemThucTe,

    ISNULL(
        SUM(FLOOR(HD.ThanhTien / 10000)),
        0
    ) AS DiemDuKien

FROM dbo.KhachHang KH
LEFT JOIN dbo.HoaDon HD
    ON KH.MaKH = HD.MaKH
    AND HD.TrangThai = N'Đã thanh toán'

GROUP BY
    KH.MaKH,
    KH.HoTen,
    KH.DiemTichLuy

HAVING KH.DiemTichLuy <>
       ISNULL(
           SUM(FLOOR(HD.ThanhTien / 10000)),
           0
       );
GO

-- =====================================================
-- 13. KIEM TRA TAI KHOAN VA PHAN QUYEN
-- =====================================================

SELECT
    TK.MaTK,
    TK.TenDangNhap,
    NV.HoTen,
    NV.ChucVu,
    TK.VaiTro,
    TK.TrangThai,
    LEN(TK.MatKhauHash) AS DoDaiMatKhauHash
FROM dbo.TaiKhoan TK
INNER JOIN dbo.NhanVien NV
    ON TK.MaNV = NV.MaNV
ORDER BY TK.MaTK;

SELECT
    VaiTro,
    COUNT(*) AS SoTaiKhoan
FROM dbo.TaiKhoan
GROUP BY VaiTro;
GO

-- =====================================================
-- 14. KIEM TRA DU LIEU BAT THUONG
-- =====================================================

SELECT
    N'Tồn kho âm' AS NoiDungKiemTra,
    COUNT(*) AS SoLoi
FROM dbo.BienTheSanPham
WHERE SoLuongTon < 0

UNION ALL

SELECT N'Giá bán không hợp lệ', COUNT(*)
FROM dbo.BienTheSanPham
WHERE GiaBan <= 0

UNION ALL

SELECT N'Giảm giá không hợp lệ', COUNT(*)
FROM dbo.HoaDon
WHERE GiamGia < 0
   OR GiamGia > TongTien

UNION ALL

SELECT N'Điểm tích lũy âm', COUNT(*)
FROM dbo.KhachHang
WHERE DiemTichLuy < 0

UNION ALL

SELECT N'Hóa đơn đã thanh toán nhưng không có sản phẩm',
       COUNT(*)
FROM dbo.HoaDon HD
WHERE HD.TrangThai = N'Đã thanh toán'
AND NOT EXISTS
(
    SELECT 1
    FROM dbo.ChiTietHoaDon CT
    WHERE CT.MaHD = HD.MaHD
);
GO

-- =====================================================
-- 15. KIEM TRA RANG BUOC VA TINH TOAN VEN
-- =====================================================

DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;
GO

DBCC CHECKDB (N'QLThoiTrangSeWa')
WITH NO_INFOMSGS, ALL_ERRORMSGS;
GO

-- =====================================================
-- 16. KET THUC KIEM TRA
-- =====================================================

PRINT N'Đã thực hiện kiểm tra tổng thể CSDL SeWa!';
PRINT N'Đối chiếu các kết quả trước khi sao lưu.';
GO