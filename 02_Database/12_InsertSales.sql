-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 12_InsertSales.sql
-- =====================================================

USE QLThoiTrangSeWa;
GO

SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Kiem tra trung ma hoa don
    IF EXISTS
    (
        SELECT 1
        FROM dbo.HoaDon
        WHERE MaHD BETWEEN 'HD002' AND 'HD015'
    )
    BEGIN
        THROW 50001, N'Dữ liệu hóa đơn mẫu đã tồn tại.', 1;
    END;

    -- =================================================
    -- 1. TAO 14 HOA DON
    -- =================================================

    INSERT INTO dbo.HoaDon
    (
        MaHD,
        MaKH,
        MaNV,
        PhuongThucThanhToan,
        TrangThai
    )
    VALUES
    ('HD002','KH002','NV003',N'Tiền mặt',N'Chờ thanh toán'),
    ('HD003','KH003','NV003',N'Chuyển khoản',N'Chờ thanh toán'),
    ('HD004','KH004','NV003',N'Thẻ',N'Chờ thanh toán'),
    ('HD005','KH005','NV003',N'Tiền mặt',N'Chờ thanh toán'),
    ('HD006','KH006','NV003',N'Chuyển khoản',N'Chờ thanh toán'),
    ('HD007','KH007','NV003',N'Thẻ',N'Chờ thanh toán'),
    ('HD008','KH008','NV003',N'Tiền mặt',N'Chờ thanh toán'),
    ('HD009','KH009','NV003',N'Chuyển khoản',N'Chờ thanh toán'),
    ('HD010','KH010','NV003',N'Thẻ',N'Chờ thanh toán'),
    ('HD011',NULL,'NV003',N'Tiền mặt',N'Chờ thanh toán'),
    ('HD012','KH001','NV003',N'Chuyển khoản',N'Chờ thanh toán'),
    ('HD013','KH003','NV003',N'Tiền mặt',N'Chờ thanh toán'),
    ('HD014',NULL,'NV003',N'Tiền mặt',N'Chờ thanh toán'),
    ('HD015','KH005','NV003',N'Thẻ',N'Chờ thanh toán');

    -- =================================================
    -- 2. TAO DU LIEU CHI TIET HOA DON
    -- =================================================

    DECLARE @ChiTiet TABLE
    (
        MaHD VARCHAR(15),
        MaBT VARCHAR(15),
        SoLuong INT
    );

    INSERT INTO @ChiTiet
    VALUES
    ('HD002','BT002',1),
    ('HD002','BT011',1),

    ('HD003','BT005',1),
    ('HD003','BT017',1),

    ('HD004','BT023',1),

    ('HD005','BT026',1),
    ('HD005','BT058',1),

    ('HD006','BT032',1),

    ('HD007','BT038',1),
    ('HD007','BT055',1),

    ('HD008','BT041',1),

    ('HD009','BT044',1),
    ('HD009','BT059',1),

    ('HD010','BT050',1),

    ('HD011','BT008',1),
    ('HD011','BT014',1),

    ('HD012','BT035',1),
    ('HD012','BT047',1),

    ('HD013','BT029',1),
    ('HD013','BT056',1),

    ('HD014','BT053',1),

    ('HD015','BT020',1),
    ('HD015','BT060',1);

    -- Kiem tra ma bien the
    IF EXISTS
    (
        SELECT 1
        FROM @ChiTiet CT
        LEFT JOIN dbo.BienTheSanPham BT
            ON CT.MaBT = BT.MaBT
        WHERE BT.MaBT IS NULL
    )
    BEGIN
        THROW 50002, N'Mã biến thể không tồn tại.', 1;
    END;

    -- Lay gia ban tu bang bien the san pham
    INSERT INTO dbo.ChiTietHoaDon
    (
        MaHD,
        MaBT,
        SoLuong,
        DonGia
    )
    SELECT
        CT.MaHD,
        CT.MaBT,
        CT.SoLuong,
        BT.GiaBan
    FROM @ChiTiet CT
    INNER JOIN dbo.BienTheSanPham BT
        ON CT.MaBT = BT.MaBT;

    -- =================================================
    -- 3. THANH TOAN CAC HOA DON
    -- =================================================

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD002', @GiamGia = 20000;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD003', @GiamGia = 30000;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD004', @GiamGia = 0;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD005', @GiamGia = 50000;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD006', @GiamGia = 20000;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD007', @GiamGia = 50000;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD008', @GiamGia = 0;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD009', @GiamGia = 30000;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD010', @GiamGia = 0;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD011', @GiamGia = 20000;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD012', @GiamGia = 30000;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD013', @GiamGia = 20000;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD014', @GiamGia = 0;

    EXEC dbo.sp_ThanhToanHoaDon
        @MaHD = 'HD015', @GiamGia = 20000;

    COMMIT TRANSACTION;

    PRINT N'Thêm thành công 14 hóa đơn bán hàng!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- =====================================================
-- 4. KIEM TRA KET QUA
-- =====================================================

-- Danh sach hoa don
SELECT *
FROM dbo.HoaDon
ORDER BY MaHD;

-- Danh sach chi tiet hoa don
SELECT *
FROM dbo.ChiTietHoaDon
ORDER BY MaHD, MaBT;

-- Diem tich luy khach hang
SELECT
    MaKH,
    HoTen,
    DiemTichLuy
FROM dbo.KhachHang
ORDER BY MaKH;

-- Tong so hoa don
SELECT COUNT(*) AS TongHoaDon
FROM dbo.HoaDon;

-- Tong chi tiet hoa don
SELECT COUNT(*) AS TongChiTietHoaDon
FROM dbo.ChiTietHoaDon;

-- Tong san pham da ban
SELECT SUM(CT.SoLuong) AS TongSanPhamDaBan
FROM dbo.ChiTietHoaDon CT
INNER JOIN dbo.HoaDon HD
    ON CT.MaHD = HD.MaHD
WHERE HD.TrangThai = N'Đã thanh toán';

-- Tong doanh thu
SELECT SUM(ThanhTien) AS TongDoanhThu
FROM dbo.HoaDon
WHERE TrangThai = N'Đã thanh toán';

-- Tong tien giam gia
SELECT SUM(GiamGia) AS TongGiamGia
FROM dbo.HoaDon
WHERE TrangThai = N'Đã thanh toán';

-- Tong hang ton kho
SELECT SUM(SoLuongTon) AS TongHangTonKho
FROM dbo.BienTheSanPham;
GO