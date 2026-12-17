using System;
using System.Xml;
using Microsoft.Data.SqlClient;
using SeWaFashion.Data;

namespace SeWaFashion.Services
{
    public static class XmlExportService
    {
        private static XmlDocument LayXmlTuSql(string sql)
        {
            XmlDocument document = new XmlDocument();
            document.XmlResolver = null;

            using (SqlConnection connection = DatabaseHelper.GetConnection())
            {
                connection.Open();
                using (SqlCommand command = new SqlCommand(sql, connection))
                {
                    command.CommandTimeout = 60;
                    using (XmlReader reader = command.ExecuteXmlReader())
                    {
                        document.Load(reader);
                    }
                }
            }
            return document;
        }

        public static XmlDocument XuatDanhMuc()
        {
            string sql = @"
SELECT
    MaDM AS [@MaDM],
    TenDM AS [TenDM],
    MoTa AS [MoTa],
    TrangThai AS [TrangThai]
FROM dbo.DanhMuc
ORDER BY MaDM
FOR XML PATH('DanhMuc'),
        ROOT('DanhSachDanhMuc'),
        TYPE;";
            return LayXmlTuSql(sql);
        }

        public static XmlDocument XuatSanPham()
        {
            string sql = @"
SELECT
    SP.MaSP AS [@MaSP],
    SP.MaDM AS [@MaDM],

    SP.TenSP AS [TenSP],
    SP.ChatLieu AS [ChatLieu],
    SP.GioiTinh AS [GioiTinh],
    SP.MoTa AS [MoTa],
    SP.HinhAnh AS [HinhAnh],
    SP.NgayTao AS [NgayTao],
    SP.TrangThai AS [TrangThai],

    (
        SELECT
            BT.MaBT AS [@MaBT],
            BT.KichThuoc AS [KichThuoc],
            BT.MauSac AS [MauSac],
            BT.GiaNhap AS [GiaNhap],
            BT.GiaBan AS [GiaBan],
            BT.SoLuongTon AS [SoLuongTon],
            BT.TrangThai AS [TrangThai]

        FROM dbo.BienTheSanPham BT

        WHERE BT.MaSP = SP.MaSP

        ORDER BY BT.MaBT

        FOR XML PATH('BienThe'),
                ROOT('DanhSachBienThe'),
                TYPE
    )

FROM dbo.SanPham SP

ORDER BY SP.MaSP

FOR XML PATH('SanPham'),
        ROOT('DanhSachSanPham'),
        TYPE;";
            return LayXmlTuSql(sql);
        }

        public static XmlDocument XuatKhachHang()
        {
            string sql = @"
SELECT
    KH.MaKH AS [@MaKH],
    KH.HoTen AS [HoTen],
    KH.SoDienThoai AS [SoDienThoai],
    KH.Email AS [Email],
    KH.DiemTichLuy AS [DiemTichLuy]

FROM dbo.KhachHang KH

ORDER BY KH.MaKH

FOR XML PATH('KhachHang'),
        ROOT('DanhSachKhachHang'),
        TYPE;";
            return LayXmlTuSql(sql);
        }

        public static XmlDocument XuatHoaDon()
        {
            string sql = @"
SELECT
    HD.MaHD AS [@MaHD],
    HD.MaKH AS [@MaKH],
    HD.MaNV AS [@MaNV],

    KH.HoTen AS [TenKhachHang],
    NV.HoTen AS [TenNhanVien],

    HD.NgayLap AS [NgayLap],
    HD.TongTien AS [TongTien],
    HD.GiamGia AS [GiamGia],
    HD.ThanhTien AS [ThanhTien],

    HD.PhuongThucThanhToan AS [PhuongThucThanhToan],
    HD.TrangThai AS [TrangThai],
    ISNULL(HD.GhiChu, N'') AS [GhiChu],

    (
        SELECT
            CT.MaBT AS [@MaBT],
            SP.MaSP AS [@MaSP],

            SP.TenSP AS [TenSP],
            BT.KichThuoc AS [KichThuoc],
            BT.MauSac AS [MauSac],

            CT.SoLuong AS [SoLuong],
            CT.DonGia AS [DonGia],
            CT.ThanhTien AS [ThanhTien]

        FROM dbo.ChiTietHoaDon CT

        INNER JOIN dbo.BienTheSanPham BT
            ON CT.MaBT = BT.MaBT

        INNER JOIN dbo.SanPham SP
            ON BT.MaSP = SP.MaSP

        WHERE CT.MaHD = HD.MaHD

        ORDER BY CT.MaBT

        FOR XML PATH('ChiTiet'),
                ROOT('DanhSachChiTiet'),
                TYPE
    )

FROM dbo.HoaDon HD

LEFT JOIN dbo.KhachHang KH
    ON HD.MaKH = KH.MaKH

INNER JOIN dbo.NhanVien NV
    ON HD.MaNV = NV.MaNV

ORDER BY HD.MaHD

FOR XML PATH('HoaDon'),
        ROOT('DanhSachHoaDon'),
        TYPE;";
            return LayXmlTuSql(sql);
        }

        public static XmlDocument XuatPhieuNhap()
        {
            string sql = @"
SELECT
    PN.MaPN AS [@MaPN],
    PN.MaNCC AS [@MaNCC],
    PN.MaNV AS [@MaNV],

    NCC.TenNCC AS [TenNhaCungCap],
    NV.HoTen AS [TenNhanVien],

    PN.NgayNhap AS [NgayNhap],
    PN.TongTien AS [TongTien],
    PN.TrangThai AS [TrangThai],
    ISNULL(PN.GhiChu, N'') AS [GhiChu],

    (
        SELECT
            CT.MaBT AS [@MaBT],
            SP.MaSP AS [@MaSP],

            SP.TenSP AS [TenSP],
            BT.KichThuoc AS [KichThuoc],
            BT.MauSac AS [MauSac],

            CT.SoLuong AS [SoLuong],
            CT.DonGiaNhap AS [DonGiaNhap],
            CT.ThanhTien AS [ThanhTien]

        FROM dbo.ChiTietPhieuNhap CT

        INNER JOIN dbo.BienTheSanPham BT
            ON CT.MaBT = BT.MaBT

        INNER JOIN dbo.SanPham SP
            ON BT.MaSP = SP.MaSP

        WHERE CT.MaPN = PN.MaPN

        ORDER BY CT.MaBT

        FOR XML PATH('ChiTiet'),
                ROOT('DanhSachChiTiet'),
                TYPE
    )

FROM dbo.PhieuNhap PN

INNER JOIN dbo.NhaCungCap NCC
    ON PN.MaNCC = NCC.MaNCC

INNER JOIN dbo.NhanVien NV
    ON PN.MaNV = NV.MaNV

ORDER BY PN.MaPN

FOR XML PATH('PhieuNhap'),
        ROOT('DanhSachPhieuNhap'),
        TYPE;";
            return LayXmlTuSql(sql);
        }

        public static void LuuFileXml(XmlDocument document, string duongDan)
        {
            if (document == null)
                throw new ArgumentNullException("document");

            if (string.IsNullOrWhiteSpace(duongDan))
                throw new ArgumentException("Đường dẫn lưu file không hợp lệ.");

            XmlService.LuuXml(document, duongDan);
        }
    }
}
