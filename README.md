# 🏨 Hotel Management System

Dự án quản lý khách sạn được xây dựng bằng ngôn ngữ Java (Java Web), hỗ trợ quản lý phòng, đặt phòng, dịch vụ và các hoạt động vận hành của khách sạn.

---

## 🚀 Tính năng chính
* **Quản lý phòng:** Xem danh sách phòng, trạng thái phòng (trống, đã đặt, đang dọn dẹp).
* **Quản lý đặt phòng (Booking):** Đặt phòng cho khách hàng, check-in, check-out và tính hóa đơn.
* **Quản lý người dùng:** Phân quyền đăng nhập cho Admin, Nhân viên (Staff) và Khách hàng (Customer).
* **Quản lý dịch vụ/giải trí:** Thêm, sửa, xóa các dịch vụ đi kèm trong khách sạn.

---

## 🛠️ Công nghệ sử dụng
* **Ngôn ngữ:** Java (Java Web / Servlet / JSP)
* **Công cụ quản lý dự án:** NetBeans IDE / Apache Ant
* **Cơ sở dữ liệu:** Microsoft SQL Server (hoặc MySQL tùy bạn đang dùng loại nào)
* **Giao diện:** HTML, CSS, JavaScript, Bootstrap

---

## 💻 Hướng dẫn cài đặt và chạy dự án

### 1. Chuẩn bị môi trường
* Cài đặt **JDK** (phiên bản 8 hoặc 11/17 tùy theo dự án của bạn).
* Cài đặt **NetBeans IDE**.
* Cài đặt máy chủ **Apache Tomcat** (tích hợp sẵn trong NetBeans hoặc bản rời).
* Cài đặt hệ quản trị cơ sở dữ liệu (ví dụ: SQL Server).

### 2. Thiết lập cơ sở dữ liệu
* Tìm file script database (thường nằm trong thư mục `data/` của dự án).
* Chạy file script trên SQL Server để tạo bảng và nạp dữ liệu mẫu.
* Cấu hình lại tài khoản/mật khẩu kết nối database trong code Java (file cấu hình DBContext).

### 3. Chạy dự án trên NetBeans
1. Mở NetBeans IDE, chọn **File** -> **Open Project** và tìm đến thư mục `Hotel_management`.
2. Chuột phải vào dự án chọn **Clean and Build**.
3. Chuột phải vào dự án chọn **Run** để khởi chạy trên trình duyệt qua Apache Tomcat.