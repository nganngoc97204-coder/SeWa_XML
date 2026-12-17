# HƯỚNG DẪN KHÔI PHỤC BASEX - SEWA

## 1. Công cụ sử dụng

- Java tương thích với BaseX 13.1.
- BaseX 13.1.
- Visual Studio Code.

## 2. Cài đặt

Tải BaseX tại:
https://basex.org/download/

Cài đặt và mở BaseX GUI.

## 3. Tạo cơ sở dữ liệu

1. Mở BaseX GUI.
2. Chọn Database > New.
3. Chọn thư mục 03_XML/01_Data.
4. Đặt tên database: SeWa_XML.
5. Nhấn OK.

## 4. Kiểm tra tài liệu XML

Chạy câu lệnh:

db:list("SeWa_XML")

Kết quả phải có 5 tài liệu:

- DanhMuc.xml
- SanPham.xml
- KhachHang.xml
- HoaDon.xml
- PhieuNhap.xml

## 5. Kiểm tra XPath

Mở thư mục 03_XML/04_XPath.

Thực thi lần lượt 15 file .xq
bằng BaseX Editor.

## 6. Kiểm tra XQuery

Mở thư mục 03_XML/05_XQuery.

Thực thi lần lượt 15 file .xq
bằng BaseX Editor.

## 7. Số liệu đối chiếu

- Danh mục: 9
- Sản phẩm: 20
- Biến thể: 60
- Tồn kho: 1051
- Khách hàng: 10
- Tổng điểm tích lũy: 915
- Khách hàng thân thiết: 4
- Hóa đơn: 15
- Doanh thu: 10287000 VND
- Tổng giảm giá: 337000 VND
- Phiếu nhập: 5
- Tổng số lượng nhập: 1077
- Tổng giá trị nhập: 210615000 VND

## 8. Lưu ý

Giữ nguyên tên database SeWa_XML.

Không thay đổi tên các tài liệu XML
nếu chưa cập nhật các truy vấn liên quan.

Khi dữ liệu XML gốc thay đổi, cần cập nhật
lại dữ liệu tương ứng trong BaseX.

Không cần sao chép thư mục cài đặt BaseX
từ máy thành viên bàn giao.