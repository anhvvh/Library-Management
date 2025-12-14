# 2.1.3 Hồ Sơ Cá Nhân

## Thông tin chung
- **Actor:** Độc giả
- **Yêu cầu:** Đăng nhập với vai trò Độc giả
- **Mục đích:** Xem và cập nhật thông tin cá nhân

## Flowchart - Xem hồ sơ

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click vào Hồ sơ cá nhân]
    A --> B{Đã đăng nhập?}
    
    B -->|Chưa| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Rồi| D[Lấy thông tin người dùng<br/>từ database]
    D --> E[Hiển thị thông tin:<br/>- Tên, Email<br/>- Số điện thoại, Địa chỉ<br/>- Ngày tham gia<br/>- Số lần mượn<br/>- Tổng tiền phạt]
    E --> End2([Kết thúc])
```

## Flowchart - Cập nhật thông tin

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Chỉnh sửa hồ sơ]
    A --> B[Hiển thị form chỉnh sửa<br/>với dữ liệu hiện tại]
    B --> C[Sửa thông tin:<br/>- Tên<br/>- Số điện thoại<br/>- Địa chỉ]
    C --> D[Click Lưu]
    D --> E{Validate dữ liệu}
    
    E -->|Lỗi| F[Hiển thị lỗi validation]
    F --> C
    
    E -->|Hợp lệ| G[Cập nhật database]
    G --> H[Hiển thị thông báo:<br/>Cập nhật thành công]
    H --> I[Hiển thị lại hồ sơ<br/>với thông tin mới]
    I --> End([Kết thúc])
```

## Flowchart - Đổi mật khẩu

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Đổi mật khẩu]
    A --> B[Hiển thị form đổi mật khẩu]
    B --> C[Nhập:<br/>- Mật khẩu hiện tại<br/>- Mật khẩu mới<br/>- Xác nhận mật khẩu mới]
    C --> D[Click Đổi mật khẩu]
    D --> E{Validate dữ liệu}
    
    E -->|Lỗi| F[Hiển thị lỗi validation]
    F --> C
    
    E -->|Hợp lệ| G{Kiểm tra mật khẩu<br/>hiện tại?}
    
    G -->|Sai| H[Hiển thị lỗi:<br/>Mật khẩu hiện tại không đúng]
    H --> C
    
    G -->|Đúng| I[Cập nhật mật khẩu mới<br/>vào database]
    I --> J[Hiển thị thông báo:<br/>Đổi mật khẩu thành công]
    J --> End([Kết thúc])
```

## Validation Rules

| Trường | Quy tắc |
|--------|---------|
| Tên | Không được trống, tối đa 50 ký tự |
| Số điện thoại | Định dạng số điện thoại Việt Nam hợp lệ |
| Địa chỉ | Không được trống, tối đa 255 ký tự |
| Mật khẩu mới | Không được trống, 8-16 ký tự |
| Xác nhận mật khẩu | Phải trùng với mật khẩu mới |

## Thông tin hiển thị

| Thông tin | Có thể sửa |
|-----------|------------|
| Email | Không |
| Tên | Có |
| Số điện thoại | Có |
| Địa chỉ | Có |
| Ngày tham gia | Không |
| Số lần mượn | Không |
| Tổng tiền phạt | Không |

