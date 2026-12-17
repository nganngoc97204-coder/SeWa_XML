# HƯỚNG DẪN KHÔI PHỤC CƠ SỞ DỮ LIỆU SEWA

## 1. Công cụ cần thiết

- SQL Server.
- SQL Server Management Studio (SSMS).
- Phiên bản SQL Server tương thích với bản sao lưu.

## 2. File sao lưu

Tên file:
SeWa_Full_20261215.bak

Vị trí:
02_Database/Backup/SeWa_Full_20261215.bak

Ngày sao lưu: 15/12/2026.

Trạng thái: Đã kiểm tra bằng RESTORE VERIFYONLY.

## 3. Hướng dẫn khôi phục

Bước 1:
Mở SQL Server Management Studio.

Bước 2:
Kết nối với SQL Server trên máy tính.

Bước 3:
Nhấn chuột phải vào Databases.

Bước 4:
Chọn Restore Database.

Bước 5:
Tại Source, chọn Device.

Bước 6:
Nhấn nút dấu ba chấm (...).

Bước 7:
Chọn Add và tìm đến file:
SeWa_Full_20261215.bak

Bước 8:
Nhấn OK.

Bước 9:
Kiểm tra tên cơ sở dữ liệu tại Destination.

Bước 10:
Tại mục Files, kiểm tra đường dẫn lưu
file MDF và LDF phù hợp với máy hiện tại.

Bước 11:
Nhấn OK để thực hiện khôi phục.

Bước 12:
Kiểm tra thông báo khôi phục thành công.

## 4. Kiểm tra sau khi khôi phục

- Refresh mục Databases.
- Kiểm tra cơ sở dữ liệu đã xuất hiện.
- Kiểm tra danh sách bảng.
- Kiểm tra dữ liệu mẫu.
- Kiểm tra khóa chính và khóa ngoại.
- Kiểm tra các đối tượng SQL đã xây dựng.
- Chạy file 15_CheckDatabase.sql.

## 5. Kết nối Windows Forms

Cập nhật chuỗi kết nối SQL Server trong
mã nguồn phù hợp với tên Server trên máy
của thành viên tiếp nhận.

Không sử dụng mật khẩu cá nhân của
thành viên bàn giao.

## 6. Lưu ý

Không chạy lại các script tạo bảng hoặc
thêm dữ liệu nếu đã Restore thành công.

Không ghi đè cơ sở dữ liệu đang sử dụng
nếu chưa sao lưu và kiểm tra.

Nếu gặp lỗi đường dẫn MDF hoặc LDF,
điều chỉnh đường dẫn tại mục Files.

Nếu SQL Server không đọc được file BAK,
sao chép file vào thư mục mà dịch vụ
SQL Server có quyền truy cập.

Không xóa file sao lưu gốc sau khi Restore.

## 7. Thông tin bàn giao

Người bàn giao: Nguyễn Vũ Hoàng Ngân.
Người tiếp nhận: Lê Thị Minh Thảo.
Đề tài: Hệ thống quản lý bán hàng thời trang SeWa.
Môn học: Công nghệ XML.