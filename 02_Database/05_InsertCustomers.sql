
-- ==================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 05_InsertCustomers.sql
-- ==================================================

USE QLThoiTrangSeWa;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

-- ==================================================
-- 1. THEM 10 KHACH HANG
-- ==================================================

INSERT INTO KhachHang
(
    MaKH,
    HoTen,
    SoDienThoai,
    Email,
    DiaChi,
    NgaySinh,
    GioiTinh,
    DiemTichLuy,
    NgayDangKy
)
VALUES

('KH001',
 N'Nguyễn Hà My',
 '0000000101',
 'hamy@example.com',
 N'Sơn Trà, Đà Nẵng',
 '2003-05-12',
 N'Nữ', 0, '2026-12-01'),

('KH002',
 N'Trần Ngọc Anh',
 '0000000102',
 'ngocanh@example.com',
 N'Hải Châu, Đà Nẵng',
 '2001-08-20',
 N'Nữ', 0, '2026-12-01'),

('KH003',
 N'Lê Phương Thảo',
 '0000000103',
 'phuongthao@example.com',
 N'Thanh Khê, Đà Nẵng',
 '2004-03-15',
 N'Nữ', 0, '2026-12-02'),

('KH004',
 N'Phạm Bảo Trâm',
 '0000000104',
 'baotram@example.com',
 N'Ngũ Hành Sơn, Đà Nẵng',
 '2002-11-09',
 N'Nữ', 0, '2026-12-02'),

('KH005',
 N'Võ Khánh Vy',
 '0000000105',
 'khanhvy@example.com',
 N'Liên Chiểu, Đà Nẵng',
 '2005-07-22',
 N'Nữ', 0, '2026-12-03'),

('KH006',
 N'Đặng Minh Châu',
 '0000000106',
 'minhchau@example.com',
 N'Cẩm Lệ, Đà Nẵng',
 '2000-12-18',
 N'Nữ', 0, '2026-12-03'),

('KH007',
 N'Bùi Thanh Hằng',
 '0000000107',
 'thanhhang@example.com',
 N'Hải Châu, Đà Nẵng',
 '1999-09-25',
 N'Nữ', 0, '2026-12-04'),

('KH008',
 N'Hoàng Tú Anh',
 '0000000108',
 'tuanh@example.com',
 N'Sơn Trà, Đà Nẵng',
 '2004-06-10',
 N'Nữ', 0, '2026-12-04'),

('KH009',
 N'Đỗ Quỳnh Như',
 '0000000109',
 'quynhnhu@example.com',
 N'Thanh Khê, Đà Nẵng',
 '2002-04-16',
 N'Nữ', 0, '2026-12-05'),

('KH010',
 N'Ngô Gia Linh',
 '0000000110',
 'gialinh@example.com',
 N'Ngũ Hành Sơn, Đà Nẵng',
 '2005-10-08',
 N'Nữ', 0, '2026-12-05');

    COMMIT TRANSACTION;

    PRINT N'Thêm thành công 10 khách hàng!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- ==================================================
-- 2. KIEM TRA DU LIEU
-- ==================================================

SELECT *
FROM KhachHang
ORDER BY MaKH;

SELECT COUNT(*) AS TongKhachHang
FROM KhachHang;
GO
