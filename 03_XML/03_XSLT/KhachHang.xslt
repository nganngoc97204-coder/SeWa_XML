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

                <title>SeWa - Quản lý khách hàng</title>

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

                    .table-wrapper {
                        background: #ffffff;
                        border: 1px solid #e8e2d8;
                        border-radius: 12px;
                        overflow-x: auto;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        min-width: 950px;
                    }

                    th {
                        background: #252525;
                        color: #ffffff;
                        padding: 16px;
                        text-align: left;
                        font-size: 13px;
                    }

                    td {
                        padding: 16px;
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

                    .customer-name {
                        font-weight: bold;
                    }

                    .points {
                        font-weight: bold;
                        color: #a17a3e;
                    }

                    .rank {
                        display: inline-block;
                        padding: 7px 13px;
                        border-radius: 20px;
                        font-size: 12px;
                        white-space: nowrap;
                    }

                    .vip {
                        background: #252525;
                        color: #e4c995;
                    }

                    .loyal {
                        background: #f3ead8;
                        color: #96703a;
                    }

                    .member {
                        background: #eeeeee;
                        color: #555555;
                    }

                    .new {
                        background: #f7f3ed;
                        color: #888888;
                    }

                    .note {
                        margin-top: 20px;
                        padding: 18px;
                        background: #ffffff;
                        border-left: 4px solid #c5a572;
                        color: #666666;
                        font-size: 14px;
                        line-height: 1.8;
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

                    <h1>Quản lý khách hàng</h1>

                    <p class="description">
                        Tổng quan khách hàng và điểm tích lũy
                        trong hệ thống SeWa
                    </p>

                    <!-- 2. Khai bao bien -->

                    <xsl:variable name="khachHang"
                        select="DanhSachKhachHang/KhachHang"/>

                    <!-- 3. Thong ke khach hang -->

                    <div class="statistics">

                        <div class="stat-card">

                            <div class="stat-label">
                                Tổng khách hàng
                            </div>

                            <div class="stat-value">
                                <xsl:value-of
                                    select="count($khachHang)"/>
                            </div>

                        </div>

                        <div class="stat-card">

                            <div class="stat-label">
                                Tổng điểm tích lũy
                            </div>

                            <div class="stat-value">
                                <xsl:value-of
                                    select="format-number(
                                        sum($khachHang/DiemTichLuy),
                                        '#.##0',
                                        'vietnam'
                                    )"/>
                            </div>

                        </div>

                        <div class="stat-card">

                            <div class="stat-label">
                                Điểm tích lũy trung bình
                            </div>

                            <div class="stat-value">

                                <xsl:choose>

                                    <xsl:when
                                        test="count($khachHang) &gt; 0">

                                        <xsl:value-of
                                            select="format-number(
                                                sum($khachHang/DiemTichLuy)
                                                div count($khachHang),
                                                '#.##0,0',
                                                'vietnam'
                                            )"/>

                                    </xsl:when>

                                    <xsl:otherwise>
                                        0
                                    </xsl:otherwise>

                                </xsl:choose>

                            </div>

                        </div>

                        <div class="stat-card">

                            <div class="stat-label">
                                Khách hàng từ 100 điểm
                            </div>

                            <div class="stat-value">

                                <xsl:value-of
                                    select="count(
                                        $khachHang[DiemTichLuy &gt;= 100]
                                    )"/>

                            </div>

                        </div>

                    </div>

                    <!-- 4. Bang danh sach khach hang -->

                    <div class="table-wrapper">

                        <table>

                            <thead>

                                <tr>
                                    <th>STT</th>
                                    <th>Mã khách hàng</th>
                                    <th>Họ và tên</th>
                                    <th>Số điện thoại</th>
                                    <th>Email</th>
                                    <th>Điểm tích lũy</th>
                                    <th>Phân nhóm</th>
                                </tr>

                            </thead>

                            <tbody>

                                <xsl:for-each select="$khachHang">

                                    <!-- Sap xep diem giam dan -->

                                    <xsl:sort
                                        select="DiemTichLuy"
                                        data-type="number"
                                        order="descending"/>

                                    <xsl:sort
                                        select="@MaKH"
                                        data-type="text"
                                        order="ascending"/>

                                    <tr>

                                        <td>
                                            <xsl:value-of
                                                select="position()"/>
                                        </td>

                                        <td class="code">
                                            <xsl:value-of
                                                select="@MaKH"/>
                                        </td>

                                        <td class="customer-name">
                                            <xsl:value-of
                                                select="HoTen"/>
                                        </td>

                                        <td>
                                            <xsl:value-of
                                                select="SoDienThoai"/>
                                        </td>

                                        <td>
                                            <xsl:value-of
                                                select="Email"/>
                                        </td>

                                        <td class="points">

                                            <xsl:value-of
                                                select="format-number(
                                                    DiemTichLuy,
                                                    '#.##0',
                                                    'vietnam'
                                                )"/>

                                        </td>

                                        <!-- 5. Phan nhom khach hang -->

                                        <td>

                                            <xsl:choose>

                                                <xsl:when
                                                    test="DiemTichLuy &gt;= 200">

                                                    <span class="rank vip">
                                                        VIP
                                                    </span>

                                                </xsl:when>

                                                <xsl:when
                                                    test="DiemTichLuy &gt;= 100">

                                                    <span class="rank loyal">
                                                        Thân thiết
                                                    </span>

                                                </xsl:when>

                                                <xsl:when
                                                    test="DiemTichLuy &gt; 0">

                                                    <span class="rank member">
                                                        Thành viên
                                                    </span>

                                                </xsl:when>

                                                <xsl:otherwise>

                                                    <span class="rank new">
                                                        Khách hàng mới
                                                    </span>

                                                </xsl:otherwise>

                                            </xsl:choose>

                                        </td>

                                    </tr>

                                </xsl:for-each>

                                <xsl:if test="count($khachHang) = 0">

                                    <tr>

                                        <td colspan="7"
                                            style="text-align:center;">

                                            Chưa có dữ liệu khách hàng.

                                        </td>

                                    </tr>

                                </xsl:if>

                            </tbody>

                        </table>

                    </div>

                    <!-- 6. Giai thich quy tac phan nhom -->

                    <div class="note">

                        <strong>Quy tắc phân nhóm khách hàng:</strong>

                        <br/>

                        VIP: từ 200 điểm trở lên.

                        <br/>

                        Thân thiết: từ 100 đến 199 điểm.

                        <br/>

                        Thành viên: từ 1 đến 99 điểm.

                        <br/>

                        Khách hàng mới: 0 điểm.

                    </div>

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
