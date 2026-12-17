# SEWA - HỆ THỐNG QUẢN LÝ BÁN HÀNG THỜI TRANG

## Giai đoạn 4 - Truy vấn XQuery

### 1. Thông tin thực hiện

- Môn học: Công nghệ XML
- Đề tài: Hệ thống quản lý bán hàng thời trang SeWa
- Người thực hiện: Nguyễn Vũ Hoàng Ngân
- Công cụ thực hiện: BaseX 13.1
- Cơ sở dữ liệu XML: SeWa_XML
- Số lượng truy vấn: 15

### 2. Mục đích

Ứng dụng XQuery để khai thác, xử lý, tổng hợp
và xây dựng báo cáo từ các tài liệu XML.

### 3. Danh sách truy vấn

| STT | Nội dung |
| --- | --- |
| 01 | Thống kê tổng quan hệ thống |
| 02 | Thống kê danh mục |
| 03 | Sản phẩm theo danh mục |
| 04 | Thống kê biến thể theo sản phẩm |
| 05 | Thống kê số lượng tồn kho |
| 06 | Cảnh báo biến thể sắp hết hàng |
| 07 | Sắp xếp biến thể theo giá bán |
| 08 | Tính giá trị hàng tồn kho |
| 09 | Lọc khách hàng thân thiết |
| 10 | Top 5 khách hàng tích điểm |
| 11 | Thống kê doanh thu bán hàng |
| 12 | Lọc hóa đơn có giá trị cao |
| 13 | Thống kê hoạt động nhập hàng |
| 14 | Kiểm tra liên kết sản phẩm và danh mục |
| 15 | Báo cáo tổng hợp kinh doanh SeWa |

### 4. Kiến thức áp dụng

- Biểu thức FLWOR.
- Khai báo biến với let.
- Vòng lặp for.
- Lọc dữ liệu với where.
- Sắp xếp với order by.
- Trả về kết quả với return.
- Biểu thức điều kiện if then else.
- Các hàm count, sum, avg, round.
- Truy vấn kết hợp nhiều tài liệu XML.
- Tạo cấu trúc XML kết quả mới.
- Kiểm tra tính toàn vẹn tham chiếu.

### 5. Hướng dẫn chạy

1. Mở BaseX 13.1.
2. Mở cơ sở dữ liệu SeWa_XML.
3. Chọn File - Open.
4. Mở từng file .xq trong thư mục 05_XQuery.
5. Nhấn Run.
6. Kiểm tra kết quả tại cửa sổ Result.

### 6. Số liệu đối chiếu

- Tổng danh mục: 9
- Tổng sản phẩm: 20
- Tổng biến thể: 60
- Tổng tồn kho: 1051
- Tổng khách hàng: 10
- Tổng điểm tích lũy: 915
- Khách hàng thân thiết: 4
- Tổng hóa đơn: 15
- Hóa đơn đã thanh toán: 15
- Tổng doanh thu: 10287000 VND
- Tổng giảm giá: 337000 VND
- Tổng phiếu nhập: 5
- Tổng số lượng theo phiếu nhập: 1077
- Tổng giá trị các phiếu nhập: 210615000 VND

### 7. Kết quả thực hiện

Đã xây dựng 15 truy vấn XQuery phục vụ
các nghiệp vụ quản lý và thống kê của SeWa.

### 8. Hình ảnh minh chứng

Lưu tại thư mục:

05_Images/04_XPath_XQuery/03_XQuery