
-- ==================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 06_ImportProcedures.sql
-- ==================================================

USE QLThoiTrangSeWa;
GO

-- THU TUC XAC NHAN NHAP HANG

CREATE OR ALTER PROCEDURE sp_XacNhanNhapHang
    @MaPN VARCHAR(15)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- 1. Kiem tra phieu nhap
        IF NOT EXISTS
        (
            SELECT 1
            FROM PhieuNhap WITH (UPDLOCK, HOLDLOCK)
            WHERE MaPN = @MaPN
              AND TrangThai = N'Chờ xác nhận'
        )
        BEGIN
            THROW 50001,
                N'Phiếu nhập không tồn tại hoặc không thể xác nhận.',
                1;
        END;

        -- 2. Kiem tra chi tiet phieu nhap
        IF NOT EXISTS
        (
            SELECT 1
            FROM ChiTietPhieuNhap
            WHERE MaPN = @MaPN
        )
        BEGIN
            THROW 50002,
                N'Phiếu nhập chưa có sản phẩm.',
                1;
        END;

        -- 3. Cap nhat so luong ton kho
        UPDATE BT
        SET BT.SoLuongTon =
            BT.SoLuongTon + CT.SoLuong
        FROM BienTheSanPham BT
        INNER JOIN ChiTietPhieuNhap CT
            ON BT.MaBT = CT.MaBT
        WHERE CT.MaPN = @MaPN;

        -- 4. Tinh tong tien va doi trang thai
        UPDATE PhieuNhap
        SET TongTien =
        (
            SELECT SUM(ThanhTien)
            FROM ChiTietPhieuNhap
            WHERE MaPN = @MaPN
        ),
        TrangThai = N'Đã nhập hàng'
        WHERE MaPN = @MaPN;

        COMMIT TRANSACTION;

        PRINT N'Xác nhận nhập hàng thành công!';

    END TRY
    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH;
END;
GO

PRINT N'Tạo thủ tục nhập hàng thành công!';
GO
