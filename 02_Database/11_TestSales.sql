-- ==================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 11_TestSales.sql
-- ==================================================

USE QLThoiTrangSeWa;
GO

-- ==================================================
-- TEST 1: THANH TOAN HOA DON HAI LAN
-- ==================================================

BEGIN TRY

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD001',
        @GiamGia = 47000;

END TRY
BEGIN CATCH

    SELECT
        N'Test 1 - Thanh toán hai lần' AS BaiKiemThu,
        ERROR_MESSAGE() AS ThongBao;

END CATCH;
GO

-- ==================================================
-- TEST 2: BAN VUOT TON KHO
-- ==================================================

BEGIN TRY

    BEGIN TRANSACTION;

    INSERT INTO HoaDon
    (
        MaHD, MaKH, MaNV
    )
    VALUES
    (
        'HDTEST02', 'KH001', 'NV003'
    );

    INSERT INTO ChiTietHoaDon
    (
        MaHD, MaBT, SoLuong, DonGia
    )
    SELECT
        'HDTEST02',
        MaBT,
        SoLuongTon + 1,
        GiaBan
    FROM BienTheSanPham
    WHERE MaBT = 'BT001';

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HDTEST02';

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT N'Test 2 không đạt' AS ThongBao;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        N'Test 2 - Bán vượt tồn kho' AS BaiKiemThu,
        ERROR_MESSAGE() AS ThongBao;

END CATCH;
GO

-- ==================================================
-- TEST 3: HOA DON KHONG CO SAN PHAM
-- ==================================================

BEGIN TRY

    BEGIN TRANSACTION;

    INSERT INTO HoaDon
    (
        MaHD, MaKH, MaNV
    )
    VALUES
    (
        'HDTEST03', 'KH001', 'NV003'
    );

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HDTEST03';

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT N'Test 3 không đạt' AS ThongBao;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        N'Test 3 - Hóa đơn trống' AS BaiKiemThu,
        ERROR_MESSAGE() AS ThongBao;

END CATCH;
GO

-- ==================================================
-- TEST 4: GIAM GIA KHONG HOP LE
-- ==================================================

BEGIN TRY

    BEGIN TRANSACTION;

    INSERT INTO HoaDon
    (
        MaHD, MaKH, MaNV
    )
    VALUES
    (
        'HDTEST04', 'KH001', 'NV003'
    );

    INSERT INTO ChiTietHoaDon
    (
        MaHD, MaBT, SoLuong, DonGia
    )
    SELECT
        'HDTEST04',
        MaBT,
        1,
        GiaBan
    FROM BienTheSanPham
    WHERE MaBT = 'BT001';

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HDTEST04',
        @GiamGia = 999999999;

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT N'Test 4 không đạt' AS ThongBao;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        N'Test 4 - Giảm giá sai' AS BaiKiemThu,
        ERROR_MESSAGE() AS ThongBao;

END CATCH;
GO

-- ==================================================
-- KIEM TRA DU LIEU SAU KHI TEST
-- ==================================================

-- 1. Kiem tra hoa don that

SELECT *
FROM HoaDon
WHERE MaHD = 'HD001';

-- 2. Kiem tra hoa don test

SELECT COUNT(*) AS SoHoaDonTestConLai
FROM HoaDon
WHERE MaHD LIKE 'HDTEST%';

-- 3. Kiem tra ton kho

SELECT
    MaBT,
    SoLuongTon
FROM BienTheSanPham
WHERE MaBT IN ('BT001', 'BT004');

-- 4. Kiem tra diem tich luy

SELECT
    MaKH,
    HoTen,
    DiemTichLuy
FROM KhachHang
WHERE MaKH = 'KH001';

-- 5. Kiem tra tong ton kho

SELECT SUM(SoLuongTon) AS TongHangTonKho
FROM BienTheSanPham;
GO