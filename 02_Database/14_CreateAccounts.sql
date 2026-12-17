-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 14_CreateAccounts.sql
-- =====================================================

USE QLThoiTrangSeWa;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- =================================================
    -- 1. CAP NHAT RANG BUOC VAI TRO
    -- =================================================

    ALTER TABLE dbo.TaiKhoan
    DROP CONSTRAINT CK_TK_VaiTro;

    ALTER TABLE dbo.TaiKhoan
    ADD CONSTRAINT CK_TK_VaiTro
    CHECK
    (
        VaiTro IN
        (
            N'Quản trị',
            N'Bán hàng',
            N'Thu ngân',
            N'Nhân viên kho'
        )
    );

    -- =================================================
    -- 2. TAO TAI KHOAN DANG NHAP
    -- Mat khau bam bang PBKDF2-SHA256
    -- =================================================

    INSERT INTO dbo.TaiKhoan
    (
        MaTK,
        MaNV,
        TenDangNhap,
        MatKhauHash,
        VaiTro,
        TrangThai
    )
    VALUES
    (
        'TK001',
        'NV001',
        'admin',
        'PBKDF2-SHA256$600000$8eOE0',
        N'Quản trị',
        1
    ),
    (
        'TK002',
        'NV002',
        'banhang01',
        'PBKDF2-SHA256$600000$ABkxGG9rjgfJztou59Qqsg==$HUyCteuf0NDHHMAn0bfx9TlI0rwdrvOY3FvelU+m4XI=',
        N'Bán hàng',
        1
    ),
    (
        'TK003',
        'NV003',
        'thungan01',
        'PBKDF2-SHA256$600000$f6GAVXCC2R0DECr9uCuudg==$NPkPgm85cvXLvawlvjnj/39jayQJGgZtevTY8KWx5RM=',
        N'Thu ngân',
        1
    ),
    (
        'TK004',
        'NV004',
        'banhang02',
        'PBKDF2-SHA256$600000$ZDghnX2zHVRNoxK+65ZTvg==$ndxDZkd0HznT2pnR5+QyiTasasv9TmOFjmofkpoftak=',
        N'Bán hàng',
        1
    ),
    (
        'TK005',
        'NV005',
        'kho01',
        'PBKDF2-SHA256$600000$w3cMsq1L3xvQAKjOqSlIdg==$4jLnWpsjE2aJbwPoLOfbl391b5XRZyxaJqhPstNr3f0=',
        N'Nhân viên kho',
        1
    );

    -- Gan ma bam day du cho tai khoan quan tri
    UPDATE dbo.TaiKhoan
    SET MatKhauHash =
        'PBKDF2-SHA256$600000$8eOG83oFNaOA0dDZc24ppQ==$9pmViVpVZjeqC6LXSzGsNbCsOds1Pi8B5wUOereeX4A='
    WHERE MaTK = 'TK001';

    COMMIT TRANSACTION;

    PRINT N'Tạo thành công 5 tài khoản SeWa!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- =====================================================
-- 3. KIEM TRA KET QUA
-- =====================================================

-- Danh sach tai khoan
SELECT
    TK.MaTK,
    TK.MaNV,
    NV.HoTen,
    TK.TenDangNhap,
    NV.ChucVu,
    TK.VaiTro,
    TK.TrangThai
FROM dbo.TaiKhoan TK
INNER JOIN dbo.NhanVien NV
    ON TK.MaNV = NV.MaNV
ORDER BY TK.MaTK;
GO

-- Thong ke tai khoan theo vai tro
SELECT
    VaiTro,
    COUNT(*) AS SoTaiKhoan
FROM dbo.TaiKhoan
GROUP BY VaiTro;
GO

-- Tong so tai khoan
SELECT COUNT(*) AS TongTaiKhoan
FROM dbo.TaiKhoan;
GO

-- Kiem tra do dai ma bam mat khau
SELECT
    TenDangNhap,
    LEN(MatKhauHash) AS DoDaiMatKhauHash
FROM dbo.TaiKhoan;
GO

-- =====================================================
-- 4. CHUAN HOA MA BAM MAT KHAU
-- =====================================================

USE QLThoiTrangSeWa;
GO

UPDATE dbo.TaiKhoan
SET MatKhauHash =
'PBKDF2-SHA256$600000$EaUq98PMYtnmU9pnQ9C4GA==$LuuIE76fx0TzPAHfrVb0h981raT6rmRMI25inspJlMw='
WHERE TenDangNhap = 'admin';

UPDATE dbo.TaiKhoan
SET MatKhauHash =
'PBKDF2-SHA256$600000$w7ACRuyLstNVQojFZR6LdQ==$9T7Rr2iFQw/mVy5ZzkD79f/oJ9SrMTRhuxCyO2xzzqM='
WHERE TenDangNhap = 'banhang01';

UPDATE dbo.TaiKhoan
SET MatKhauHash =
'PBKDF2-SHA256$600000$2KpnZ4NgQqmNMeyU1UmXaA==$qQXPhFlL4UXnRJtI8OH+f3X+78YJpAzhgn2ULp40njg='
WHERE TenDangNhap = 'thungan01';

UPDATE dbo.TaiKhoan
SET MatKhauHash =
'PBKDF2-SHA256$600000$tD6atv+Vsrqb4jE6nCUkqw==$vlAw6dWvj8p70/A2jTvDWHoLL+qhxrcQmyEfEu1MFz0='
WHERE TenDangNhap = 'banhang02';

UPDATE dbo.TaiKhoan
SET MatKhauHash =
'PBKDF2-SHA256$600000$kv4Bd+HXDYf6jxDLXQohWw==$+IhsEbqNW9SCITjy8t6giiIkTHi3N/ExO9c9uOkz6fI='
WHERE TenDangNhap = 'kho01';
GO

PRINT N'Chuẩn hóa mật khẩu thành công!';
GO