<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="vi">
            <head>
                <meta charset="UTF-8"/>
                <meta name="viewport"
                      content="width=device-width, initial-scale=1.0"/>

                <title>SeWa - Quản lý danh mục</title>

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
                        margin-top: 8px;
                    }

                    .container {
                        width: 90%;
                        max-width: 1200px;
                        margin: 35px auto;
                    }

                    h1 {
                        font-family: Georgia, serif;
                        font-size: 30px;
                        margin-bottom: 8px;
                    }

                    .description {
                        color: #777777;
                        margin-bottom: 28px;
                    }

                    .statistics {
                        display: grid;
                        grid-template-columns: repeat(3, 1fr);
                        gap: 20px;
                        margin-bottom: 30px;
                    }

                    .card {
                        background: white;
                        padding: 25px;
                        border: 1px solid #e8e0d4;
                        border-radius: 12px;
                        border-top: 3px solid #c5a572;
                    }

                    .card-label {
                        color: #777777;
                        font-size: 14px;
                    }

                    .card-number {
                        font-size: 32px;
                        font-weight: bold;
                        margin-top: 12px;
                    }

                    .table-container {
                        background: white;
                        border-radius: 12px;
                        overflow: auto;
                        border: 1px solid #e8e0d4;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                    }

                    th {
                        background: #252525;
                        color: #ffffff;
                        padding: 18px;
                        text-align: left;
                        font-size: 14px;
                    }

                    td {
                        padding: 18px;
                        border-bottom: 1px solid #eeeeee;
                        font-size: 14px;
                    }

                    tr:hover td {
                        background: #faf7f0;
                    }

                    .code {
                        color: #96713d;
                        font-weight: bold;
                    }

                    .active {
                        background: #e8f4ec;
                        color: #287345;
                        padding: 7px 12px;
                        border-radius: 20px;
                        white-space: nowrap;
                    }

                    .inactive {
                        background: #f5e5e5;
                        color: #a33a3a;
                        padding: 7px 12px;
                        border-radius: 20px;
                        white-space: nowrap;
                    }

                    .footer {
                        text-align: center;
                        color: #888888;
                        font-size: 13px;
                        padding: 30px;
                    }

                    @media (max-width: 700px) {
                        .statistics {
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

                    <h1>Quản lý danh mục sản phẩm</h1>

                    <div class="description">
                        Tổng quan danh mục thời trang trong hệ thống SeWa
                    </div>

                    <div class="statistics">

                        <div class="card">
                            <div class="card-label">
                                Tổng danh mục
                            </div>

                            <div class="card-number">
                                <xsl:value-of
                                    select="count(DanhSachDanhMuc/DanhMuc)"/>
                            </div>
                        </div>

                        <div class="card">
                            <div class="card-label">
                                Đang hoạt động
                            </div>

                            <div class="card-number">
                                <xsl:value-of
                                    select="count(DanhSachDanhMuc/DanhMuc[TrangThai = 1])"/>
                            </div>
                        </div>

                        <div class="card">
                            <div class="card-label">
                                Ngừng hoạt động
                            </div>

                            <div class="card-number">
                                <xsl:value-of
                                    select="count(DanhSachDanhMuc/DanhMuc[TrangThai = 0])"/>
                            </div>
                        </div>

                    </div>

                    <div class="table-container">

                        <table>
                            <thead>
                                <tr>
                                    <th>STT</th>
                                    <th>Mã danh mục</th>
                                    <th>Tên danh mục</th>
                                    <th>Mô tả</th>
                                    <th>Trạng thái</th>
                                </tr>
                            </thead>

                            <tbody>

                                <xsl:for-each select="DanhSachDanhMuc/DanhMuc">

                                    <xsl:sort select="@MaDM"/>

                                    <tr>
                                        <td>
                                            <xsl:value-of select="position()"/>
                                        </td>

                                        <td class="code">
                                            <xsl:value-of select="@MaDM"/>
                                        </td>

                                        <td>
                                            <strong>
                                                <xsl:value-of select="TenDM"/>
                                            </strong>
                                        </td>

                                        <td>
                                            <xsl:value-of select="MoTa"/>
                                        </td>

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

                <div class="footer">
                    SeWa Fashion | Hệ thống quản lý bán hàng thời trang
                </div>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
