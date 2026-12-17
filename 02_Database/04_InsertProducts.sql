
-- ==================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 04_InsertProducts.sql
-- ==================================================

USE QLThoiTrangSeWa;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

-- ==================================================
-- 1. THEM 20 SAN PHAM
-- ==================================================

INSERT INTO SanPham
(MaSP, TenSP, MaDM, ChatLieu, GioiTinh, MoTa, HinhAnh)
VALUES

('SP001', N'Áo sơ mi lụa Aurora', 'DM001',
 N'Lụa', N'Nữ',
 N'Áo sơ mi mềm mại, thanh lịch',
 N'Images/SP001.jpg'),

('SP002', N'Áo kiểu Bella', 'DM001',
 N'Cotton pha', N'Nữ',
 N'Áo kiểu cổ vuông nữ tính',
 N'Images/SP002.jpg'),

('SP003', N'Áo thun Essential', 'DM001',
 N'Cotton', N'Nữ',
 N'Áo thun cơ bản, thoáng mát',
 N'Images/SP003.jpg'),

('SP004', N'Quần tây Grace', 'DM002',
 N'Tuyết mưa', N'Nữ',
 N'Quần tây ống rộng thanh lịch',
 N'Images/SP004.jpg'),

('SP005', N'Quần jeans Classic', 'DM002',
 N'Denim', N'Nữ',
 N'Quần jeans dáng suông',
 N'Images/SP005.jpg'),

('SP006', N'Chân váy Luna', 'DM003',
 N'Polyester', N'Nữ',
 N'Chân váy midi xếp ly',
 N'Images/SP006.jpg'),

('SP007', N'Chân váy Muse', 'DM003',
 N'Tuyết mưa', N'Nữ',
 N'Chân váy chữ A trẻ trung',
 N'Images/SP007.jpg'),

('SP008', N'Đầm Rose', 'DM004',
 N'Voan', N'Nữ',
 N'Đầm midi nữ tính',
 N'Images/SP008.jpg'),

('SP009', N'Đầm Scarlet', 'DM004',
 N'Satin', N'Nữ',
 N'Đầm dự tiệc sang trọng',
 N'Images/SP009.jpg'),

('SP010', N'Đầm Audrey', 'DM004',
 N'Crepe', N'Nữ',
 N'Đầm công sở thanh lịch',
 N'Images/SP010.jpg'),

('SP011', N'Blazer Victoria', 'DM005',
 N'Tuyết mưa', N'Nữ',
 N'Áo blazer dáng hiện đại',
 N'Images/SP011.jpg'),

('SP012', N'Cardigan Lily', 'DM005',
 N'Len dệt kim', N'Nữ',
 N'Áo khoác len mềm mại',
 N'Images/SP012.jpg'),

('SP013', N'Set Chanelle', 'DM006',
 N'Tweed', N'Nữ',
 N'Set áo khoác và chân váy',
 N'Images/SP013.jpg'),

('SP014', N'Set Harmony', 'DM006',
 N'Linen', N'Nữ',
 N'Set áo và quần đồng bộ',
 N'Images/SP014.jpg'),

('SP015', N'Túi xách Ruby', 'DM007',
 N'Da PU', N'Nữ',
 N'Túi xách tay sang trọng',
 N'Images/SP015.jpg'),

('SP016', N'Túi đeo vai Chloe', 'DM007',
 N'Da PU', N'Nữ',
 N'Túi đeo vai tối giản',
 N'Images/SP016.jpg'),

('SP017', N'Giày cao gót Elegance', 'DM008',
 N'Da tổng hợp', N'Nữ',
 N'Giày cao gót thanh lịch',
 N'Images/SP017.jpg'),

('SP018', N'Giày búp bê Daisy', 'DM008',
 N'Da tổng hợp', N'Nữ',
 N'Giày búp bê nữ tính',
 N'Images/SP018.jpg'),

('SP019', N'Khăn lụa Flora', 'DM009',
 N'Lụa', N'Nữ',
 N'Khăn lụa họa tiết hoa',
 N'Images/SP019.jpg'),

('SP020', N'Khuyên tai Pearl', 'DM009',
 N'Hợp kim và ngọc trai nhân tạo', N'Nữ',
 N'Khuyên tai phong cách thanh lịch',
 N'Images/SP020.jpg');


-- ==================================================
-- 2. THEM 60 BIEN THE SAN PHAM
-- ==================================================

INSERT INTO BienTheSanPham
(MaBT, MaSP, KichThuoc, MauSac,
 GiaNhap, GiaBan, SoLuongTon)
VALUES

-- SP001: Ao so mi Aurora
('BT001','SP001',N'S',N'Trắng',150000,329000,0),
('BT002','SP001',N'M',N'Trắng',150000,329000,0),
('BT003','SP001',N'L',N'Trắng',150000,329000,0),

-- SP002: Ao kieu Bella
('BT004','SP002',N'S',N'Hồng phấn',130000,289000,0),
('BT005','SP002',N'M',N'Hồng phấn',130000,289000,0),
('BT006','SP002',N'L',N'Hồng phấn',130000,289000,0),

-- SP003: Ao thun Essential
('BT007','SP003',N'S',N'Kem',80000,199000,0),
('BT008','SP003',N'M',N'Kem',80000,199000,0),
('BT009','SP003',N'L',N'Kem',80000,199000,0),

-- SP004: Quan tay Grace
('BT010','SP004',N'S',N'Be',200000,429000,0),
('BT011','SP004',N'M',N'Be',200000,429000,0),
('BT012','SP004',N'L',N'Be',200000,429000,0),

-- SP005: Quan jeans Classic
('BT013','SP005',N'S',N'Xanh denim',220000,459000,0),
('BT014','SP005',N'M',N'Xanh denim',220000,459000,0),
('BT015','SP005',N'L',N'Xanh denim',220000,459000,0),

-- SP006: Chan vay Luna
('BT016','SP006',N'S',N'Kem',160000,349000,0),
('BT017','SP006',N'M',N'Kem',160000,349000,0),
('BT018','SP006',N'L',N'Kem',160000,349000,0),

-- SP007: Chan vay Muse
('BT019','SP007',N'S',N'Đen',140000,299000,0),
('BT020','SP007',N'M',N'Đen',140000,299000,0),
('BT021','SP007',N'L',N'Đen',140000,299000,0),

-- SP008: Dam Rose
('BT022','SP008',N'S',N'Hồng phấn',280000,599000,0),
('BT023','SP008',N'M',N'Hồng phấn',280000,599000,0),
('BT024','SP008',N'L',N'Hồng phấn',280000,599000,0),

-- SP009: Dam Scarlet
('BT025','SP009',N'S',N'Đỏ rượu',380000,799000,0),
('BT026','SP009',N'M',N'Đỏ rượu',380000,799000,0),
('BT027','SP009',N'L',N'Đỏ rượu',380000,799000,0),

-- SP010: Dam Audrey
('BT028','SP010',N'S',N'Kem',260000,549000,0),
('BT029','SP010',N'M',N'Kem',260000,549000,0),
('BT030','SP010',N'L',N'Kem',260000,549000,0),

-- SP011: Blazer Victoria
('BT031','SP011',N'S',N'Be',330000,699000,0),
('BT032','SP011',N'M',N'Be',330000,699000,0),
('BT033','SP011',N'L',N'Be',330000,699000,0),

-- SP012: Cardigan Lily
('BT034','SP012',N'S',N'Hồng phấn',180000,399000,0),
('BT035','SP012',N'M',N'Hồng phấn',180000,399000,0),
('BT036','SP012',N'L',N'Hồng phấn',180000,399000,0),

-- SP013: Set Chanelle
('BT037','SP013',N'S',N'Kem',420000,899000,0),
('BT038','SP013',N'M',N'Kem',420000,899000,0),
('BT039','SP013',N'L',N'Kem',420000,899000,0),

-- SP014: Set Harmony
('BT040','SP014',N'S',N'Be',300000,649000,0),
('BT041','SP014',N'M',N'Be',300000,649000,0),
('BT042','SP014',N'L',N'Be',300000,649000,0),

-- SP015: Tui xach Ruby
('BT043','SP015',N'Free size',N'Đỏ rượu',230000,499000,0),
('BT044','SP015',N'Free size',N'Đen',230000,499000,0),
('BT045','SP015',N'Free size',N'Nâu',230000,499000,0),

-- SP016: Tui deo vai Chloe
('BT046','SP016',N'Free size',N'Kem',180000,399000,0),
('BT047','SP016',N'Free size',N'Đen',180000,399000,0),
('BT048','SP016',N'Free size',N'Be',180000,399000,0),

-- SP017: Giay cao got Elegance
('BT049','SP017',N'36',N'Kem',260000,549000,0),
('BT050','SP017',N'37',N'Kem',260000,549000,0),
('BT051','SP017',N'38',N'Kem',260000,549000,0),

-- SP018: Giay bup be Daisy
('BT052','SP018',N'36',N'Be',180000,399000,0),
('BT053','SP018',N'37',N'Be',180000,399000,0),
('BT054','SP018',N'38',N'Be',180000,399000,0),

-- SP019: Khan lua Flora
('BT055','SP019',N'Free size',N'Hồng',60000,159000,0),
('BT056','SP019',N'Free size',N'Kem',60000,159000,0),
('BT057','SP019',N'Free size',N'Xanh',60000,159000,0),

-- SP020: Khuyen tai Pearl
('BT058','SP020',N'Free size',N'Trắng',75000,189000,0),
('BT059','SP020',N'Free size',N'Vàng',75000,189000,0),
('BT060','SP020',N'Free size',N'Bạc',75000,189000,0);

    COMMIT TRANSACTION;

    PRINT N'Thêm thành công 20 sản phẩm và 60 biến thể!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- ==================================================
-- 3. KIEM TRA DU LIEU
-- ==================================================

SELECT * FROM SanPham;
SELECT * FROM BienTheSanPham;

SELECT COUNT(*) AS TongSanPham
FROM SanPham;

SELECT COUNT(*) AS TongBienThe
FROM BienTheSanPham;
GO
