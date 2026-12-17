
-- ==================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 03_InsertData.sql
-- Phan A: Du lieu danh muc, nha cung cap, nhan vien
-- ==================================================

USE QLThoiTrangSeWa;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

-- 1. DU LIEU DANH MUC

INSERT INTO DanhMuc (MaDM, TenDM, MoTa)
VALUES
('DM001', N'Áo nữ',
 N'Áo sơ mi, áo kiểu, áo thun nữ'),

('DM002', N'Quần nữ',
 N'Quần jeans, quần tây, quần ống rộng'),

('DM003', N'Chân váy',
 N'Chân váy ngắn, dài và xếp ly'),

('DM004', N'Đầm nữ',
 N'Đầm công sở, dự tiệc và dạo phố'),

('DM005', N'Áo khoác',
 N'Blazer, cardigan và áo khoác nữ'),

('DM006', N'Set thời trang',
 N'Bộ trang phục phối sẵn'),

('DM007', N'Túi xách',
 N'Túi đeo vai, túi xách tay'),

('DM008', N'Giày dép',
 N'Giày cao gót, giày búp bê và sandal'),

('DM009', N'Phụ kiện',
 N'Trang sức, khăn lụa và thắt lưng');


-- 2. DU LIEU NHA CUNG CAP

INSERT INTO NhaCungCap
(MaNCC, TenNCC, Email, DiaChi)
VALUES
('NCC001', N'SeWa Textile',
 'textile@example.com', N'Đà Nẵng'),

('NCC002', N'Muse Fashion',
 'muse@example.com', N'Thành phố Hồ Chí Minh'),

('NCC003', N'Elora Garment',
 'elora@example.com', N'Hà Nội'),

('NCC004', N'Lumi Accessories',
 'lumi@example.com', N'Đà Nẵng'),

('NCC005', N'Velora Shoes',
 'velora@example.com', N'Thành phố Hồ Chí Minh');


-- 3. DU LIEU NHAN VIEN

INSERT INTO NhanVien
(MaNV, HoTen, NgaySinh, GioiTinh,
 SoDienThoai, Email, DiaChi, ChucVu, NgayVaoLam)
VALUES
('NV001', N'Nguyễn Minh Anh',
 '2000-05-12', N'Nữ',
 '0000000001', 'minhanh@example.com',
 N'Đà Nẵng', N'Quản lý', '2025-01-01'),

('NV002', N'Trần Khánh Linh',
 '2003-08-15', N'Nữ',
 '0000000002', 'khanhlinh@example.com',
 N'Đà Nẵng', N'Nhân viên bán hàng', '2025-02-01'),

('NV003', N'Lê Bảo Ngọc',
 '2002-11-20', N'Nữ',
 '0000000003', 'baongoc@example.com',
 N'Đà Nẵng', N'Thu ngân', '2025-03-01'),

('NV004', N'Phạm Gia Hân',
 '2004-06-18', N'Nữ',
 '0000000004', 'giahan@example.com',
 N'Đà Nẵng', N'Nhân viên bán hàng', '2025-04-01'),

('NV005', N'Võ Minh Khang',
 '2001-09-25', N'Nam',
 '0000000005', 'minhkhang@example.com',
 N'Đà Nẵng', N'Nhân viên kho', '2025-05-01');

    COMMIT TRANSACTION;

    PRINT N'Thêm dữ liệu phần A thành công!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- 4. KIEM TRA DU LIEU

SELECT * FROM DanhMuc;
SELECT * FROM NhaCungCap;
SELECT * FROM NhanVien;
GO
