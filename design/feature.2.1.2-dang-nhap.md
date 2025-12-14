# 2.1.2 Đăng Nhập

## Thông tin chung
- **Actor:** Mọi người
- **Yêu cầu:** Có tài khoản trong hệ thống
- **Mục đích:** Xác thực người dùng và cấp quyền truy cập hệ thống

## Flowchart

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang Đăng nhập]
    A --> B[Hiển thị form đăng nhập]
    B --> C[Nhập Email & Mật khẩu]
    C --> D[Click Đăng nhập]
    D --> E{Validate dữ liệu}
    
    E -->|Lỗi| F[Hiển thị lỗi validation]
    F --> C
    
    E -->|Hợp lệ| G{Kiểm tra email<br/>tồn tại?}
    
    G -->|Không tồn tại| H[Hiển thị lỗi:<br/>Email hoặc mật khẩu không đúng]
    H --> C
    
    G -->|Tồn tại| I{Kiểm tra<br/>mật khẩu?}
    
    I -->|Sai| H
    
    I -->|Đúng| J{Kiểm tra trạng thái<br/>tài khoản?}
    
    J -->|Chờ xác nhận| K[Hiển thị lỗi:<br/>Tài khoản chưa được kích hoạt]
    K --> C
    
    J -->|Vô hiệu hóa| L[Hiển thị lỗi:<br/>Tài khoản đã bị vô hiệu hóa]
    L --> C
    
    J -->|Kích hoạt| M[Tạo JWT Token<br/>Thời hạn: 24h]
    M --> N{Kiểm tra vai trò}
    
    N -->|Reader| O[Chuyển hướng tới<br/>Dashboard Độc giả]
    N -->|Librarian| P[Chuyển hướng tới<br/>Dashboard Nhân viên]
    N -->|Admin| Q[Chuyển hướng tới<br/>Dashboard Quản lý]
    
    O --> End([Kết thúc])
    P --> End
    Q --> End
```

## Validation Rules

| Trường | Quy tắc |
|--------|---------|
| Email | Định dạng email hợp lệ, không được trống |
| Mật khẩu | Không được trống, 8-16 ký tự |

## Luồng thay thế

### A1: Thông tin đăng nhập sai
- Không phân biệt lỗi email hay mật khẩu (bảo mật)
- Hiển thị thông báo chung: "Email hoặc mật khẩu không đúng"

### A2: Tài khoản chưa kích hoạt
- Hiển thị thông báo: "Tài khoản chưa được kích hoạt, vui lòng liên hệ thư viện"

### A3: Tài khoản bị vô hiệu hóa
- Hiển thị thông báo: "Tài khoản đã bị vô hiệu hóa"

## JWT Token
- **Thời hạn:** 24 giờ
- **Payload:** userId, email, role
- **Lưu trữ:** LocalStorage hoặc Cookie

