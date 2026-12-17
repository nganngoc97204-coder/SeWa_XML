-- ==========================================
-- ĐỀ TÀI: HỆ THỐNG QUẢN LÝ BÁN HÀNG
-- THỜI TRANG SEWA
-- Môn học: Công nghệ XML
-- File: 01_CreateDatabase.sql
-- ==========================================

USE master;
GO

-- Tạo cơ sở dữ liệu
IF DB_ID(N'QLThoiTrangSeWa') IS NULL
BEGIN
    CREATE DATABASE QLThoiTrangSeWa;
END;
GO

-- Sử dụng cơ sở dữ liệu SeWa
USE QLThoiTrangSeWa;
GO

-- Kiểm tra cơ sở dữ liệu
SELECT DB_NAME() AS TenCoSoDuLieu;
GO