-- ==================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- File: 10_InsertFirstSale.sql
-- ==================================================

USE QLThoiTrangSeWa;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- 1. Tao hoa don
    INSERT INTO HoaDon
    (
        MaHD,
        MaKH,
        MaNV,
        NgayLap,
        PhuongThucThanhToan
    )
    VALUES
    (
        'HD001',
        'KH001',
        'NV003',
        SYSDATETIME(),
        N'Tiền mặt'
    );

    -- 2. Them san pham vao hoa don
    INSERT INTO ChiTietHoaDon
    (
        MaHD,
        MaBT,
        SoLuong,
        DonGia
    )
    SELECT
        'HD001',
        MaBT,
        2,
        GiaBan
    FROM BienTheSanPham
    WHERE MaBT = 'BT001';

    INSERT INTO ChiTietHoaDon
    (
        MaHD,
        MaBT,
        SoLuong,
        DonGia
    )
    SELECT
        'HD001',
        MaBT,
        1,
        GiaBan
    FROM BienTheSanPham
    WHERE MaBT = 'BT004';

    -- 3. Xac nhan thanh toan
    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD001',
        @GiamGia = 47000;

    COMMIT TRANSACTION;

    PRINT N'Tạo hóa đơn đầu tiên thành công!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- ==================================================
-- KIEM TRA KET QUA
-- ==================================================

-- 1. Thong tin hoa don
SELECT *
FROM HoaDon
WHERE MaHD = 'HD001';

-- 2. Chi tiet hoa don
SELECT *
FROM ChiTietHoaDon
WHERE MaHD = 'HD001';

-- 3. Kiem tra ton kho
SELECT
    MaBT,
    MaSP,
    KichThuoc,
    MauSac,
    SoLuongTon
FROM BienTheSanPham
WHERE MaBT IN ('BT001', 'BT004');

-- 4. Kiem tra diem khach hang
SELECT
    MaKH,
    HoTen,
    DiemTichLuy
FROM KhachHang
WHERE MaKH = 'KH001';

-- 5. Tong ton kho cua cua hang
SELECT SUM(SoLuongTon) AS TongHangTonKho
FROM BienTheSanPham;
GO