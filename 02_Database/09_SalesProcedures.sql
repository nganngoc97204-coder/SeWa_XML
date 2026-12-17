-- ==================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 09_SalesProcedures.sql
-- ==================================================

USE QLThoiTrangSeWa;
GO

CREATE OR ALTER PROCEDURE dbo.sp_ThanhToanHoaDon
    @MaHD VARCHAR(15),
    @GiamGia DECIMAL(18,2) = 0
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @TongTien DECIMAL(18,2);
    DECLARE @ThanhTien DECIMAL(19,2);
    DECLARE @MaKH VARCHAR(10);
    DECLARE @DiemCong INT;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- 1. Kiem tra trang thai hoa don
        IF NOT EXISTS
        (
            SELECT 1
            FROM dbo.HoaDon WITH (UPDLOCK, HOLDLOCK)
            WHERE MaHD = @MaHD
              AND TrangThai = N'Chờ thanh toán'
        )
        BEGIN
            THROW 50011,
                N'Hóa đơn không tồn tại hoặc không thể thanh toán.',
                1;
        END;

        -- 2. Kiem tra chi tiet hoa don
        IF NOT EXISTS
        (
            SELECT 1
            FROM dbo.ChiTietHoaDon WITH (UPDLOCK, HOLDLOCK)
            WHERE MaHD = @MaHD
        )
        BEGIN
            THROW 50012,
                N'Hóa đơn chưa có sản phẩm.',
                1;
        END;

        -- 3. Kiem tra so luong ton kho
        IF EXISTS
        (
            SELECT 1
            FROM dbo.ChiTietHoaDon CT
            INNER JOIN dbo.BienTheSanPham BT
                WITH (UPDLOCK, HOLDLOCK)
                ON CT.MaBT = BT.MaBT
            WHERE CT.MaHD = @MaHD
              AND
              (
                  CT.SoLuong > BT.SoLuongTon
                  OR BT.TrangThai = 0
              )
        )
        BEGIN
            THROW 50013,
                N'Sản phẩm không đủ tồn kho hoặc đã ngừng bán.',
                1;
        END;

        -- 4. Tinh tong tien hoa don
        SELECT @TongTien = SUM(ThanhTien)
        FROM dbo.ChiTietHoaDon
        WHERE MaHD = @MaHD;

        -- 5. Kiem tra giam gia
        IF @GiamGia IS NULL
           OR @GiamGia < 0
           OR @GiamGia > @TongTien
        BEGIN
            THROW 50014,
                N'Số tiền giảm giá không hợp lệ.',
                1;
        END;

        -- 6. Tinh so tien thuc tra
        SET @ThanhTien = @TongTien - @GiamGia;

        -- 7. Tru so luong ton kho
        UPDATE BT
        SET BT.SoLuongTon =
            BT.SoLuongTon - CT.SoLuong
        FROM dbo.BienTheSanPham BT
        INNER JOIN dbo.ChiTietHoaDon CT
            ON BT.MaBT = CT.MaBT
        WHERE CT.MaHD = @MaHD;

        -- 8. Cap nhat hoa don
        UPDATE dbo.HoaDon
        SET TongTien = @TongTien,
            GiamGia = @GiamGia,
            TrangThai = N'Đã thanh toán'
        WHERE MaHD = @MaHD;

        -- 9. Lay ma khach hang
        SELECT @MaKH = MaKH
        FROM dbo.HoaDon
        WHERE MaHD = @MaHD;

        -- 10. Cong diem tich luy
        SET @DiemCong = FLOOR(@ThanhTien / 10000);

        IF @MaKH IS NOT NULL
        BEGIN
            UPDATE dbo.KhachHang
            SET DiemTichLuy =
                DiemTichLuy + @DiemCong
            WHERE MaKH = @MaKH;
        END;

        COMMIT TRANSACTION;

        PRINT N'Thanh toán hóa đơn thành công!';

    END TRY
    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH;
END;
GO

PRINT N'Tạo thủ tục thanh toán thành công!';
GO