-- =====================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 16_BackupDatabase.sql
-- Chuc nang: Sao luu co so du lieu
-- =====================================================

USE master;
GO

-- =====================================================
-- 1. KIEM TRA CO SO DU LIEU
-- =====================================================

IF DB_ID(N'QLThoiTrangSeWa') IS NULL
BEGIN
    THROW 50001, N'Cơ sở dữ liệu không tồn tại!', 1;
END;
GO

-- =====================================================
-- 2. SAO LUU TOAN BO CO SO DU LIEU
-- =====================================================

BACKUP DATABASE QLThoiTrangSeWa
TO DISK = N'D:\SeWa_XML\08_Backup\QLThoiTrangSeWa.bak'
WITH
    INIT,
    COPY_ONLY,
    CHECKSUM,
    NAME = N'SeWa - Full Database Backup',
    DESCRIPTION = N'Sao lưu cơ sở dữ liệu đồ án Công nghệ XML',
    STATS = 10;
GO

-- =====================================================
-- 3. KIEM TRA FILE SAO LUU
-- =====================================================

RESTORE VERIFYONLY
FROM DISK = N'D:\SeWa_XML\08_Backup\QLThoiTrangSeWa.bak'
WITH CHECKSUM;
GO

-- =====================================================
-- 4. KIEM TRA THONG TIN FILE BACKUP
-- =====================================================

RESTORE HEADERONLY
FROM DISK = N'D:\SeWa_XML\08_Backup\QLThoiTrangSeWa.bak';
GO

-- =====================================================
-- 5. KIEM TRA CAC FILE DU LIEU BEN TRONG BACKUP
-- =====================================================

RESTORE FILELISTONLY
FROM DISK = N'D:\SeWa_XML\08_Backup\QLThoiTrangSeWa.bak';
GO