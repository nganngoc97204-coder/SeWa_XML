
-- ==================================================
-- HE THONG QUAN LY BAN HANG THOI TRANG SEWA
-- Mon hoc: Cong nghe XML
-- File: 02_CreateTables.sql
-- ==================================================

USE QLThoiTrangSeWa;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

-- ==================================================
-- 1. BANG DANH MUC
-- ==================================================

CREATE TABLE DanhMuc
(
    MaDM VARCHAR(10) PRIMARY KEY,
    TenDM NVARCHAR(100) NOT NULL UNIQUE,
    MoTa NVARCHAR(500),
    TrangThai BIT NOT NULL DEFAULT 1
);

-- ==================================================
-- 2. BANG NHA CUNG CAP
-- ==================================================

CREATE TABLE NhaCungCap
(
    MaNCC VARCHAR(10) PRIMARY KEY,
    TenNCC NVARCHAR(150) NOT NULL,
    SoDienThoai VARCHAR(15),
    Email VARCHAR(100),
    DiaChi NVARCHAR(250),
    TrangThai BIT NOT NULL DEFAULT 1
);

-- ==================================================
-- 3. BANG SAN PHAM
-- ==================================================

CREATE TABLE SanPham
(
    MaSP VARCHAR(10) PRIMARY KEY,
    TenSP NVARCHAR(150) NOT NULL,
    MaDM VARCHAR(10) NOT NULL,
    ChatLieu NVARCHAR(100),
    GioiTinh NVARCHAR(10) NOT NULL
        DEFAULT N'Nữ',
    MoTa NVARCHAR(1000),
    HinhAnh NVARCHAR(255),
    NgayTao DATETIME2 NOT NULL
        DEFAULT SYSDATETIME(),
    TrangThai BIT NOT NULL DEFAULT 1,

    CONSTRAINT FK_SP_DM
        FOREIGN KEY (MaDM)
        REFERENCES DanhMuc(MaDM),

    CONSTRAINT CK_SP_GioiTinh
        CHECK (GioiTinh IN
            (N'Nam', N'Nữ', N'Unisex'))
);

-- ==================================================
-- 4. BANG BIEN THE SAN PHAM
-- ==================================================

CREATE TABLE BienTheSanPham
(
    MaBT VARCHAR(15) PRIMARY KEY,
    MaSP VARCHAR(10) NOT NULL,
    KichThuoc NVARCHAR(20) NOT NULL,
    MauSac NVARCHAR(50) NOT NULL,
    GiaNhap DECIMAL(18,2) NOT NULL,
    GiaBan DECIMAL(18,2) NOT NULL,
    SoLuongTon INT NOT NULL DEFAULT 0,
    TrangThai BIT NOT NULL DEFAULT 1,

    CONSTRAINT FK_BT_SP
        FOREIGN KEY (MaSP)
        REFERENCES SanPham(MaSP),

    CONSTRAINT UQ_BT_SanPham
        UNIQUE (MaSP, KichThuoc, MauSac),

    CONSTRAINT CK_BT_GiaNhap
        CHECK (GiaNhap >= 0),

    CONSTRAINT CK_BT_GiaBan
        CHECK (GiaBan > 0),

    CONSTRAINT CK_BT_SoLuongTon
        CHECK (SoLuongTon >= 0)
);

-- ==================================================
-- 5. BANG KHACH HANG
-- ==================================================

CREATE TABLE KhachHang
(
    MaKH VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15) NOT NULL UNIQUE,
    Email VARCHAR(100),
    DiaChi NVARCHAR(250),
    NgaySinh DATE,
    GioiTinh NVARCHAR(10),
    DiemTichLuy INT NOT NULL DEFAULT 0,
    NgayDangKy DATETIME2 NOT NULL
        DEFAULT SYSDATETIME(),
    TrangThai BIT NOT NULL DEFAULT 1,

    CONSTRAINT CK_KH_DiemTichLuy
        CHECK (DiemTichLuy >= 0)
);

-- ==================================================
-- 6. BANG NHAN VIEN
-- ==================================================

CREATE TABLE NhanVien
(
    MaNV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE,
    GioiTinh NVARCHAR(10),
    SoDienThoai VARCHAR(15) NOT NULL UNIQUE,
    Email VARCHAR(100),
    DiaChi NVARCHAR(250),
    ChucVu NVARCHAR(50) NOT NULL,
    NgayVaoLam DATE NOT NULL
        DEFAULT CAST(GETDATE() AS DATE),
    TrangThai BIT NOT NULL DEFAULT 1
);

-- ==================================================
-- 7. BANG TAI KHOAN
-- ==================================================

CREATE TABLE TaiKhoan
(
    MaTK VARCHAR(10) PRIMARY KEY,
    MaNV VARCHAR(10) NOT NULL UNIQUE,
    TenDangNhap VARCHAR(50) NOT NULL UNIQUE,
    MatKhauHash VARCHAR(255) NOT NULL,
    VaiTro NVARCHAR(20) NOT NULL,
    TrangThai BIT NOT NULL DEFAULT 1,

    CONSTRAINT FK_TK_NV
        FOREIGN KEY (MaNV)
        REFERENCES NhanVien(MaNV),

    CONSTRAINT CK_TK_VaiTro
        CHECK (VaiTro IN
            (N'Quản trị', N'Nhân viên'))
);

-- ==================================================
-- 8. BANG HOA DON
-- ==================================================

CREATE TABLE HoaDon
(
    MaHD VARCHAR(15) PRIMARY KEY,
    MaKH VARCHAR(10),
    MaNV VARCHAR(10) NOT NULL,
    NgayLap DATETIME2 NOT NULL
        DEFAULT SYSDATETIME(),
    TongTien DECIMAL(18,2) NOT NULL DEFAULT 0,
    GiamGia DECIMAL(18,2) NOT NULL DEFAULT 0,

    ThanhTien AS (TongTien - GiamGia) PERSISTED,

    PhuongThucThanhToan NVARCHAR(30) NOT NULL
        DEFAULT N'Tiền mặt',

    TrangThai NVARCHAR(30) NOT NULL
        DEFAULT N'Chờ thanh toán',

    GhiChu NVARCHAR(500),

    CONSTRAINT FK_HD_KH
        FOREIGN KEY (MaKH)
        REFERENCES KhachHang(MaKH),

    CONSTRAINT FK_HD_NV
        FOREIGN KEY (MaNV)
        REFERENCES NhanVien(MaNV),

    CONSTRAINT CK_HD_TongTien
        CHECK (TongTien >= 0),

    CONSTRAINT CK_HD_GiamGia
        CHECK (GiamGia >= 0
            AND GiamGia <= TongTien),

    CONSTRAINT CK_HD_ThanhToan
        CHECK (PhuongThucThanhToan IN
            (N'Tiền mặt', N'Chuyển khoản', N'Thẻ')),

    CONSTRAINT CK_HD_TrangThai
        CHECK (TrangThai IN
            (N'Chờ thanh toán',
             N'Đã thanh toán',
             N'Đã hủy'))
);

-- ==================================================
-- 9. BANG CHI TIET HOA DON
-- ==================================================

CREATE TABLE ChiTietHoaDon
(
    MaHD VARCHAR(15) NOT NULL,
    MaBT VARCHAR(15) NOT NULL,
    SoLuong INT NOT NULL,
    DonGia DECIMAL(18,2) NOT NULL,

    ThanhTien AS (SoLuong * DonGia) PERSISTED,

    CONSTRAINT PK_CTHD
        PRIMARY KEY (MaHD, MaBT),

    CONSTRAINT FK_CTHD_HD
        FOREIGN KEY (MaHD)
        REFERENCES HoaDon(MaHD),

    CONSTRAINT FK_CTHD_BT
        FOREIGN KEY (MaBT)
        REFERENCES BienTheSanPham(MaBT),

    CONSTRAINT CK_CTHD_SoLuong
        CHECK (SoLuong > 0),

    CONSTRAINT CK_CTHD_DonGia
        CHECK (DonGia > 0)
);

-- ==================================================
-- 10. BANG PHIEU NHAP
-- ==================================================

CREATE TABLE PhieuNhap
(
    MaPN VARCHAR(15) PRIMARY KEY,
    MaNCC VARCHAR(10) NOT NULL,
    MaNV VARCHAR(10) NOT NULL,
    NgayNhap DATETIME2 NOT NULL
        DEFAULT SYSDATETIME(),
    TongTien DECIMAL(18,2) NOT NULL DEFAULT 0,
    TrangThai NVARCHAR(30) NOT NULL
        DEFAULT N'Chờ xác nhận',
    GhiChu NVARCHAR(500),

    CONSTRAINT FK_PN_NCC
        FOREIGN KEY (MaNCC)
        REFERENCES NhaCungCap(MaNCC),

    CONSTRAINT FK_PN_NV
        FOREIGN KEY (MaNV)
        REFERENCES NhanVien(MaNV),

    CONSTRAINT CK_PN_TongTien
        CHECK (TongTien >= 0),

    CONSTRAINT CK_PN_TrangThai
        CHECK (TrangThai IN
            (N'Chờ xác nhận',
             N'Đã nhập hàng',
             N'Đã hủy'))
);

-- ==================================================
-- 11. BANG CHI TIET PHIEU NHAP
-- ==================================================

CREATE TABLE ChiTietPhieuNhap
(
    MaPN VARCHAR(15) NOT NULL,
    MaBT VARCHAR(15) NOT NULL,
    SoLuong INT NOT NULL,
    DonGiaNhap DECIMAL(18,2) NOT NULL,

    ThanhTien AS (SoLuong * DonGiaNhap) PERSISTED,

    CONSTRAINT PK_CTPN
        PRIMARY KEY (MaPN, MaBT),

    CONSTRAINT FK_CTPN_PN
        FOREIGN KEY (MaPN)
        REFERENCES PhieuNhap(MaPN),

    CONSTRAINT FK_CTPN_BT
        FOREIGN KEY (MaBT)
        REFERENCES BienTheSanPham(MaBT),

    CONSTRAINT CK_CTPN_SoLuong
        CHECK (SoLuong > 0),

    CONSTRAINT CK_CTPN_DonGia
        CHECK (DonGiaNhap >= 0)
);

    COMMIT TRANSACTION;

    PRINT N'Tạo thành công 11 bảng dữ liệu SeWa!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
