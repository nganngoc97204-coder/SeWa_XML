<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:decimal-format name="vietnam"
        decimal-separator=","
        grouping-separator="."/>

    <xsl:template match="/">

        <html lang="vi">
            <head>
                <meta charset="UTF-8"/>
                <meta name="viewport"
                    content="width=device-width, initial-scale=1.0"/>

                <title>SeWa - Quản lý sản phẩm</title>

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
                        font-size: 30px;
                        font-weight: bold;
                        margin-top: 10px;
                    }

                    .product-card {
                        background: #ffffff;
                        border: 1px solid #e8e2d8;
                        border-radius: 12px;
                        overflow: hidden;
                        margin-bottom: 25px;
                    }

                    .product-header {
                        padding: 22px;
                        border-left: 4px solid #c5a572;
                    }

                    .product-code {
                        color: #a17a3e;
                        font-size: 14px;
                        font-weight: bold;
                    }

                    .product-name {
                        font-family: Georgia, serif;
                        font-size: 25px;
                        margin: 10px 0;
                    }

                    .product-info {
                        font-size: 14px;
                        color: #666666;
                        line-height: 1.9;
                    }

                    .table-wrapper {
                        overflow-x: auto;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        min-width: 850px;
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

                    .price {
                        color: #a17a3e;
                        font-weight: bold;
                    }

                    .active {
                        display: inline-block;
                        background: #e5f2e9;
                        color: #267345;
                        padding: 6px 12px;
                        border-radius: 20px;
                        font-size: 12px;
                    }

                    .inactive {
                        display: inline-block;
                        background: #f5e4e4;
                        color: #a52a2a;
                        padding: 6px 12px;
                        border-radius: 20px;
                        font-size: 12px;
                    }

                    .stock-normal {
                        color: #267345;
                        font-weight: bold;
                    }

                    .stock-low {
                        color: #d18b19;
                        font-weight: bold;
                    }

                    .stock-empty {
                        color: #c0392b;
                        font-weight: bold;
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
                        .statistics {
                            grid-template-columns: 1fr;
                        }
                    }

                </style>

            </head>

            <body>

                <!-- 1. Tieu de he thong -->

                <div class="header">
                    <div class="brand">SeWa</div>
                    <div class="subtitle">
                        FASHION MANAGEMENT SYSTEM
                    </div>
                </div>

                <div class="container">

                    <h1>Quản lý sản phẩm</h1>

                    <p class="description">
                        Tổng quan sản phẩm và biến thể thời trang SeWa
                    </p>

                    <!-- 2. Thong ke du lieu -->

                    <div class="statistics">

                        <div class="stat-card">
                            <div class="stat-label">
                                Tổng sản phẩm
                            </div>

                            <div class="stat-value">
                                <xsl:value-of
                                    select="count(DanhSachSanPham/SanPham)"/>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-label">
                                Tổng biến thể
                            </div>

                            <div class="stat-value">
                                <xsl:value-of
                                    select="count(DanhSachSanPham/SanPham/DanhSachBienThe/BienThe)"/>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-label">
                                Tổng số lượng tồn kho
                            </div>

                            <div class="stat-value">
                                <xsl:value-of
                                    select="sum(DanhSachSanPham/SanPham/DanhSachBienThe/BienThe/SoLuongTon)"/>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-label">
                                Biến thể sắp hết hàng
                            </div>

                            <div class="stat-value">
                                <xsl:value-of
                                    select="count(DanhSachSanPham/SanPham/DanhSachBienThe/BienThe[SoLuongTon &gt; 0 and SoLuongTon &lt;= 5])"/>
                            </div>
                        </div>

                    </div>

                    <!-- 3. Danh sach san pham -->

                    <xsl:for-each select="DanhSachSanPham/SanPham">

                        <div class="product-card">

                            <div class="product-header">

                                <div class="product-code">
                                    Mã sản phẩm:
                                    <xsl:value-of select="@MaSP"/>

                                    |

                                    Mã danh mục:
                                    <xsl:value-of select="@MaDM"/>
                                </div>

                                <div class="product-name">
                                    <xsl:value-of select="TenSP"/>
                                </div>

                                <div class="product-info">

                                    <strong>Chất liệu: </strong>
                                    <xsl:value-of select="ChatLieu"/>

                                    |

                                    <strong>Giới tính: </strong>
                                    <xsl:value-of select="GioiTinh"/>

                                    <br/>

                                    <strong>Mô tả: </strong>
                                    <xsl:value-of select="MoTa"/>

                                    <br/>

                                    <strong>Ngày tạo: </strong>
                                    <xsl:value-of
                                        select="substring(NgayTao, 9, 2)"/>
                                    /
                                    <xsl:value-of
                                        select="substring(NgayTao, 6, 2)"/>
                                    /
                                    <xsl:value-of
                                        select="substring(NgayTao, 1, 4)"/>

                                    <br/>

                                    <strong>Số biến thể: </strong>
                                    <xsl:value-of
                                        select="count(DanhSachBienThe/BienThe)"/>

                                    |

                                    <strong>Tổng tồn kho: </strong>
                                    <xsl:value-of
                                        select="sum(DanhSachBienThe/BienThe/SoLuongTon)"/>

                                    <br/>

                                    <strong>Trạng thái: </strong>

                                    <xsl:choose>

                                        <xsl:when test="TrangThai = 1">
                                            <span class="active">
                                                Đang hoạt động
                                            </span>
                                        </xsl:when>

                                        <xsl:otherwise>
                                            <span class="inactive">
                                                Ngừng hoạt động
                                            </span>
                                        </xsl:otherwise>

                                    </xsl:choose>

                                </div>

                            </div>

                            <!-- 4. Bang bien the san pham -->

                            <div class="table-wrapper">

                                <table>

                                    <thead>
                                        <tr>
                                            <th>STT</th>
                                            <th>Mã biến thể</th>
                                            <th>Kích thước</th>
                                            <th>Màu sắc</th>
                                            <th>Giá nhập</th>
                                            <th>Giá bán</th>
                                            <th>Tồn kho</th>
                                            <th>Trạng thái</th>
                                        </tr>
                                    </thead>

                                    <tbody>

                                        <xsl:for-each
                                            select="DanhSachBienThe/BienThe">

                                            <tr>

                                                <td>
                                                    <xsl:value-of
                                                        select="position()"/>
                                                </td>

                                                <td class="code">
                                                    <xsl:value-of
                                                        select="@MaBT"/>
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
                                                        select="format-number(GiaNhap, '#.##0', 'vietnam')"/>
                                                    đ
                                                </td>

                                                <td class="price">
                                                    <xsl:value-of
                                                        select="format-number(GiaBan, '#.##0', 'vietnam')"/>
                                                    đ
                                                </td>

                                                <!-- 5. Canh bao ton kho -->

                                                <td>

                                                    <xsl:choose>

                                                        <xsl:when
                                                            test="SoLuongTon = 0">

                                                            <span class="stock-empty">
                                                                Hết hàng (0)
                                                            </span>

                                                        </xsl:when>

                                                        <xsl:when
                                                            test="SoLuongTon &lt;= 5">

                                                            <span class="stock-low">
                                                                <xsl:value-of
                                                                    select="SoLuongTon"/>
                                                                - Sắp hết
                                                            </span>

                                                        </xsl:when>

                                                        <xsl:otherwise>

                                                            <span class="stock-normal">
                                                                <xsl:value-of
                                                                    select="SoLuongTon"/>
                                                            </span>

                                                        </xsl:otherwise>

                                                    </xsl:choose>

                                                </td>

                                                <!-- 6. Trang thai bien the -->

                                                <td>

                                                    <xsl:choose>

                                                        <xsl:when test="TrangThai = 1">
                                                            <span class="active">
                                                                Đang hoạt động
                                                            </span>
                                                        </xsl:when>

                                                        <xsl:otherwise>
                                                            <span class="inactive">
                                                                Ngừng hoạt động
                                                            </span>
                                                        </xsl:otherwise>

                                                    </xsl:choose>

                                                </td>

                                            </tr>

                                        </xsl:for-each>

                                    </tbody>

                                </table>

                            </div>

                        </div>

                    </xsl:for-each>

                </div>

                <!-- 7. Chan trang -->

                <div class="footer">
                    SeWa - Hệ thống quản lý bán hàng thời trang
                    | Công nghệ XML - XSLT
                </div>

            </body>

        </html>

    </xsl:template>

</xsl:stylesheet>
