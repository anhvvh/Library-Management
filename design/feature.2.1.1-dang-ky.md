# 2.1.1 Đăng Ký

## Thông tin chung
- **Actor:** Mọi người
- **Yêu cầu:** Không có
- **Mục đích:** Tạo tài khoản mới để sử dụng hệ thống thư viện

## Flowchart

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang Đăng ký]
    A --> B[Hiển thị form đăng ký]
    B --> C[Nhập thông tin:<br/>- Email<br/>- Tên<br/>- Mật khẩu<br/>- Xác nhận mật khẩu]
    C --> D[Click Đăng ký]
    D --> E{Validate dữ liệu}
    
    E -->|Lỗi| F[Hiển thị lỗi validation]
    F --> C
    
    E -->|Hợp lệ| G{Kiểm tra email<br/>đã tồn tại?}
    
    G -->|Đã tồn tại| H[Hiển thị lỗi:<br/>Email đã được sử dụng]
    H --> C
    
    G -->|Chưa tồn tại| I[Tạo tài khoản mới<br/>Trạng thái: Chờ xác nhận]
    I --> J[Hiển thị thông báo:<br/>Đăng ký thành công]
    J --> K[Chuyển hướng tới<br/>trang Đăng nhập]
    K --> End([Kết thúc])
```

## Validation Rules

| Trường | Quy tắc |
|--------|---------|
| Email | Định dạng email hợp lệ, không được trống |
| Tên | Không được trống, tối đa 50 ký tự |
| Mật khẩu | Không được trống, 8-16 ký tự |
| Xác nhận mật khẩu | Không được trống, phải trùng với mật khẩu |

## Luồng thay thế

### A1: Email đã tồn tại
- Hệ thống kiểm tra email trong database
- Nếu trùng, hiển thị thông báo lỗi
- Người dùng có thể nhập email khác hoặc chuyển sang đăng nhập

### A2: Validation lỗi
- Hiển thị lỗi cụ thể cho từng trường
- Giữ lại dữ liệu đã nhập (trừ mật khẩu)
- Người dùng sửa và thử lại

## Trạng thái tài khoản sau đăng ký
- **Chờ xác nhận**: Tài khoản mới tạo, cần Admin kích hoạt

