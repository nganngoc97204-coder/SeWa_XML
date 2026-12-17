<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:decimal-format name="vietnam"
        decimal-separator=","
        grouping-separator="."/>

    <!-- 1. Dinh dang tien te -->

    <xsl:template name="tienTe">
        <xsl:param name="giaTri"/>

        <xsl:value-of
            select="format-number(
                $giaTri,
                '#.##0',
                'vietnam'
            )"/>

        <xsl:text> đ</xsl:text>
    </xsl:template>

    <!-- 2. Dinh dang ngay gio -->

    <xsl:template name="ngayGio">
        <xsl:param name="giaTri"/>

        <xsl:value-of select="substring($giaTri, 9, 2)"/>
        <xsl:text>/</xsl:text>
        <xsl:value-of select="substring($giaTri, 6, 2)"/>
        <xsl:text>/</xsl:text>
        <xsl:value-of select="substring($giaTri, 1, 4)"/>
        <xsl:text> - </xsl:text>
        <xsl:value-of select="substring($giaTri, 12, 5)"/>
    </xsl:template>

    <!-- 3. Giao dien chinh -->

    <xsl:template match="/">

        <html lang="vi">

            <head>

                <meta charset="UTF-8"/>

                <meta name="viewport"
                    content="width=device-width, initial-scale=1.0"/>

                <title>SeWa - Quản lý hóa đơn</title>

                <style>

                    * {
                        box-sizing: border-box;
                    }

                    body {
                        margin: 0;
                        background: #f8f6f2;
                        font-family: Arial, sans-serif;
                        color: #252525;
                    }

                    .header {
                        background: #1c1c1c;
                        color: #ffffff;
                        padding: 30px 6%;
                        border-bottom: 4px solid #c5a572;
                    }

                    .brand {
                        font-family: Georgia, serif;
                        font-size: 38px;
                        letter-spacing: 6px;
                        color: #d9bd8e;
                    }

                    .subtitle {
                        font-size: 13px;
                        letter-spacing: 2px;
                        margin-top: 6px;
                    }

                    .container {
                        max-width: 1400px;
                        margin: 35px auto;
                        padding: 0 25px;
                    }

                    h1 {
                        font-family: Georgia, serif;
                        margin-bottom: 6px;
                    }

                    .description {
                        color: #777777;
                        margin-top: 0;
                    }

                    .statistics {
                        display: grid;
                        grid-template-columns: repeat(4, 1fr);
                        gap: 18px;
                        margin: 28px 0;
                    }

                    .stat-card {
                        background: #ffffff;
                        padding: 22px;
                        border: 1px solid #e8e2d8;
                        border-top: 3px solid #c5a572;
                        border-radius: 12px;
                    }

                    .stat-label {
                        font-size: 14px;
                        color: #777777;
                    }

                    .stat-value {
                        font-size: 28px;
                        font-weight: bold;
                        margin-top: 10px;
                    }

                    .invoice {
                        background: #ffffff;
                        border: 1px solid #e8e2d8;
                        border-radius: 12px;
                        overflow: hidden;
                        margin-bottom: 28px;
                    }

                    .invoice-header {
                        padding: 24px;
                        border-left: 4px solid #c5a572;
                    }

                    .invoice-title {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        flex-wrap: wrap;
                        gap: 10px;
                        margin-bottom: 18px;
                    }

                    .invoice-code {
                        font-family: Georgia, serif;
                        font-size: 26px;
                        color: #a17a3e;
                        font-weight: bold;
                    }

                    .information {
                        display: grid;
                        grid-template-columns: repeat(2, 1fr);
                        gap: 14px;
                        font-size: 14px;
                        color: #555555;
                    }

                    .status {
                        display: inline-block;
                        padding: 8px 15px;
                        border-radius: 20px;
                        font-size: 13px;
                    }

                    .paid {
                        background: #e5f1e9;
                        color: #24734b;
                    }

                    .cancelled {
                        background: #f8e5e5;
                        color: #b33b3b;
                    }

                    .pending {
                        background: #f5ecd9;
                        color: #96703a;
                    }

                    .table-wrapper {
                        overflow-x: auto;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        min-width: 900px;
                    }

                    th {
                        background: #252525;
                        color: #ffffff;
                        padding: 15px;
                        text-align: left;
                        font-size: 13px;
                    }

                    td {
                        padding: 15px;
                        border-bottom: 1px solid #eeeeee;
                        font-size: 14px;
                    }

                    tr:hover {
                        background: #faf7f0;
                    }

                    .code {
                        color: #a17a3e;
                        font-weight: bold;
                    }

                    .product-name {
                        font-weight: bold;
                    }

                    .money {
                        text-align: right;
                        white-space: nowrap;
                    }

                    .summary {
                        display: flex;
                        justify-content: flex-end;
                        background: #faf8f4;
                        padding: 24px;
                    }

                    .summary-box {
                        width: 380px;
                        max-width: 100%;
                    }

                    .summary-row {
                        display: flex;
                        justify-content: space-between;
                        gap: 15px;
                        padding: 10px 0;
                        font-size: 15px;
                    }

                    .discount {
                        color: #a17a3e;
                    }

                    .total {
                        border-top: 1px solid #d9bd8e;
                        margin-top: 10px;
                        padding-top: 16px;
                        font-size: 22px;
                        font-weight: bold;
                        color: #a17a3e;
                    }

                    .note {
                        padding: 15px 24px;
                        color: #777777;
                        font-size: 13px;
                    }

                    .empty {
                        background: #ffffff;
                        padding: 30px;
                        text-align: center;
                        border-radius: 12px;
                    }

                    .footer {
                        text-align: center;
                        color: #888888;
                        font-size: 13px;
                        padding: 25px;
                    }

                    @media (max-width: 900px) {
                        .statistics {
                            grid-template-columns: repeat(2, 1fr);
                        }
                    }

                    @media (max-width: 500px) {
                        .statistics,
                        .information {
                            grid-template-columns: 1fr;
                        }
                    }

                </style>

            </head>

            <body>

                <div class="header">

                    <div class="brand">SeWa</div>

                    <div class="subtitle">
                        FASHION MANAGEMENT SYSTEM
                    </div>

                </div>

                <div class="container">

                    <h1>Quản lý hóa đơn</h1>

                    <p class="description">
                        Tổng quan hoạt động bán hàng
                        trong hệ thống SeWa
                    </p>

                    <!-- 4. Khai bao bien -->

                    <xsl:variable name="hoaDon"
                        select="DanhSachHoaDon/HoaDon"/>

                    <xsl:variable name="daThanhToan"
                        select="$hoaDon[TrangThai = 'Đã thanh toán']"/>

                    <!-- 5. Thong ke hoa don -->

                    <div class="statistics">

                        <div class="stat-card">

                            <div class="stat-label">
                                Tổng hóa đơn
                            </div>

                            <div class="stat-value">
                                <xsl:value-of
                                    select="count($hoaDon)"/>
                            </div>

                        </div>

                        <div class="stat-card">

                            <div class="stat-label">
                                Đã thanh toán
                            </div>

                            <div class="stat-value">
                                <xsl:value-of
                                    select="count($daThanhToan)"/>
                            </div>

                        </div>

                        <div class="stat-card">

                            <div class="stat-label">
                                Tổng doanh thu
                            </div>

                            <div class="stat-value">

                                <xsl:call-template name="tienTe">

                                    <xsl:with-param
                                        name="giaTri"
                                        select="sum(
                                            $daThanhToan/ThanhTien
                                        )"/>

                                </xsl:call-template>

                            </div>

                        </div>

                        <div class="stat-card">

                            <div class="stat-label">
                                Tổng giảm giá đã thanh toán
                            </div>

                            <div class="stat-value">

                                <xsl:call-template name="tienTe">

                                    <xsl:with-param
                                        name="giaTri"
                                        select="sum(
                                            $daThanhToan/GiamGia
                                        )"/>

                                </xsl:call-template>

                            </div>

                        </div>

                    </div>

                    <!-- 6. Danh sach hoa don -->

                    <xsl:for-each select="$hoaDon">

                        <xsl:sort
                            select="NgayLap"
                            data-type="text"
                            order="descending"/>

                        <div class="invoice">

                            <div class="invoice-header">

                                <div class="invoice-title">

                                    <div class="invoice-code">

                                        Hóa đơn
                                        <xsl:text> </xsl:text>

                                        <xsl:value-of select="@MaHD"/>

                                    </div>

                                    <xsl:choose>

                                        <xsl:when
                                            test="TrangThai = 'Đã thanh toán'">

                                            <span class="status paid">
                                                Đã thanh toán
                                            </span>

                                        </xsl:when>

                                        <xsl:when
                                            test="TrangThai = 'Đã hủy'
                                            or TrangThai = 'Đã huỷ'">

                                            <span class="status cancelled">

                                                <xsl:value-of
                                                    select="TrangThai"/>

                                            </span>

                                        </xsl:when>

                                        <xsl:otherwise>

                                            <span class="status pending">

                                                <xsl:value-of
                                                    select="TrangThai"/>

                                            </span>

                                        </xsl:otherwise>

                                    </xsl:choose>

                                </div>

                                <div class="information">

                                    <div>

                                        <strong>Khách hàng: </strong>

                                        <xsl:value-of
                                            select="TenKhachHang"/>

                                        <xsl:text> (</xsl:text>
                                        <xsl:value-of select="@MaKH"/>
                                        <xsl:text>)</xsl:text>

                                    </div>

                                    <div>

                                        <strong>Nhân viên: </strong>

                                        <xsl:value-of
                                            select="TenNhanVien"/>

                                        <xsl:text> (</xsl:text>
                                        <xsl:value-of select="@MaNV"/>
                                        <xsl:text>)</xsl:text>

                                    </div>

                                    <div>

                                        <strong>Ngày lập: </strong>

                                        <xsl:call-template name="ngayGio">

                                            <xsl:with-param
                                                name="giaTri"
                                                select="NgayLap"/>

                                        </xsl:call-template>

                                    </div>

                                    <div>

                                        <strong>
                                            Phương thức thanh toán:
                                        </strong>

                                        <xsl:text> </xsl:text>

                                        <xsl:value-of
                                            select="PhuongThucThanhToan"/>

                                    </div>

                                    <div>

                                        <strong>Số dòng sản phẩm: </strong>

                                        <xsl:value-of
                                            select="count(
                                                DanhSachChiTiet/ChiTiet
                                            )"/>

                                    </div>

                                    <div>

                                        <strong>Tổng số lượng: </strong>

                                        <xsl:value-of
                                            select="sum(
                                                DanhSachChiTiet/ChiTiet/SoLuong
                                            )"/>

                                    </div>

                                </div>

                            </div>

                            <!-- 7. Chi tiet hoa don -->

                            <div class="table-wrapper">

                                <table>

                                    <thead>

                                        <tr>
                                            <th>STT</th>
                                            <th>Mã sản phẩm</th>
                                            <th>Mã biến thể</th>
                                            <th>Tên sản phẩm</th>
                                            <th>Kích thước</th>
                                            <th>Màu sắc</th>
                                            <th>Số lượng</th>
                                            <th class="money">Đơn giá</th>
                                            <th class="money">Thành tiền</th>
                                        </tr>

                                    </thead>

                                    <tbody>

                                        <xsl:for-each
                                            select="DanhSachChiTiet/ChiTiet">

                                            <tr>

                                                <td>
                                                    <xsl:value-of
                                                        select="position()"/>
                                                </td>

                                                <td class="code">
                                                    <xsl:value-of
                                                        select="@MaSP"/>
                                                </td>

                                                <td class="code">
                                                    <xsl:value-of
                                                        select="@MaBT"/>
                                                </td>

                                                <td class="product-name">
                                                    <xsl:value-of
                                                        select="TenSP"/>
                                                </td>

                                                <td>
                                                    <xsl:value-of
                                                        select="KichThuoc"/>
                                                </td>

                                                <td>
                                                    <xsl:value-of
                                                        select="MauSac"/>
                                                </td>

                                                <td>
                                                    <xsl:value-of
                                                        select="SoLuong"/>
                                                </td>

                                                <td class="money">

                                                    <xsl:call-template
                                                        name="tienTe">

                                                        <xsl:with-param
                                                            name="giaTri"
                                                            select="DonGia"/>

                                                    </xsl:call-template>

                                                </td>

                                                <td class="money code">

                                                    <xsl:call-template
                                                        name="tienTe">

                                                        <xsl:with-param
                                                            name="giaTri"
                                                            select="ThanhTien"/>

                                                    </xsl:call-template>

                                                </td>

                                            </tr>

                                        </xsl:for-each>

                                    </tbody>

                                </table>

                            </div>

                            <!-- 8. Tong hop tien hoa don -->

                            <div class="summary">

                                <div class="summary-box">

                                    <div class="summary-row">

                                        <span>Tổng tiền</span>

                                        <span>

                                            <xsl:call-template name="tienTe">

                                                <xsl:with-param
                                                    name="giaTri"
                                                    select="TongTien"/>

                                            </xsl:call-template>

                                        </span>

                                    </div>

                                    <div class="summary-row discount">

                                        <span>Giảm giá</span>

                                        <span>

                                            <xsl:call-template name="tienTe">

                                                <xsl:with-param
                                                    name="giaTri"
                                                    select="GiamGia"/>

                                            </xsl:call-template>

                                        </span>

                                    </div>

                                    <div class="summary-row total">

                                        <span>Thành tiền</span>

                                        <span>

                                            <xsl:call-template name="tienTe">

                                                <xsl:with-param
                                                    name="giaTri"
                                                    select="ThanhTien"/>

                                            </xsl:call-template>

                                        </span>

                                    </div>

                                </div>

                            </div>

                            <!-- 9. Ghi chu -->

                            <xsl:if
                                test="normalize-space(GhiChu) != ''">

                                <div class="note">

                                    <strong>Ghi chú: </strong>

                                    <xsl:value-of select="GhiChu"/>

                                </div>

                            </xsl:if>

                        </div>

                    </xsl:for-each>

                    <!-- 10. Xu ly danh sach rong -->

                    <xsl:if test="count($hoaDon) = 0">

                        <div class="empty">
                            Chưa có dữ liệu hóa đơn.
                        </div>

                    </xsl:if>

                </div>

                <div class="footer">

                    SeWa - Hệ thống quản lý bán hàng thời trang
                    | Công nghệ XML - XSLT

                </div>

            </body>

        </html>

    </xsl:template>

</xsl:stylesheet>
