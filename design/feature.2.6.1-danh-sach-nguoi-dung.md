# 2.6.1 Danh Sách Người Dùng

## Thông tin chung
- **Actor:** Quản lý viên
- **Yêu cầu:** Đăng nhập với vai trò Quản lý viên
- **Mục đích:** Xem và quản lý danh sách người dùng trong hệ thống

## Flowchart - Xem danh sách

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Quản lý người dùng]
    A --> B{Đã đăng nhập<br/>với vai trò Admin?}
    
    B -->|Không| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Lấy danh sách người dùng<br/>từ database]
    D --> E[Hiển thị bảng:<br/>- Email<br/>- Tên<br/>- Vai trò<br/>- Ngày tham gia<br/>- Trạng thái<br/>- Thao tác]
    E --> End2([Kết thúc])
```

## Flowchart - Tìm kiếm và lọc

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A{Loại thao tác?}
    
    A -->|Tìm kiếm| B[Nhập từ khóa<br/>email hoặc tên]
    B --> C[Gửi request tìm kiếm]
    
    A -->|Lọc vai trò| D[Chọn vai trò từ dropdown:<br/>- Tất cả<br/>- Reader<br/>- Librarian<br/>- Admin]
    D --> C
    
    A -->|Lọc trạng thái| E[Chọn trạng thái:<br/>- Tất cả<br/>- Kích hoạt<br/>- Vô hiệu hóa<br/>- Chờ xác nhận]
    E --> C
    
    C --> F[Query database<br/>với các điều kiện]
    F --> G[Hiển thị kết quả]
    G --> End([Kết thúc])
```

## Flowchart - Kích hoạt/Vô hiệu hóa

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A{Trạng thái hiện tại?}
    
    A -->|Kích hoạt| B[Click Vô hiệu hóa]
    B --> C[Hiển thị modal:<br/>Xác nhận vô hiệu hóa?]
    C --> D{Xác nhận?}
    D -->|Hủy| End1([Kết thúc])
    D -->|Xác nhận| E[Cập nhật trạng thái:<br/>Vô hiệu hóa]
    
    A -->|Vô hiệu hóa| F[Click Kích hoạt]
    F --> G[Cập nhật trạng thái:<br/>Kích hoạt]
    
    A -->|Chờ xác nhận| H[Click Kích hoạt]
    H --> G
    
    E --> I[Hiển thị thông báo]
    G --> I
    I --> J[Cập nhật danh sách]
    J --> End2([Kết thúc])
```

## Thông tin hiển thị

| Cột | Mô tả |
|-----|-------|
| Email | Email đăng ký |
| Tên | Tên người dùng |
| Vai trò | Reader / Librarian / Admin |
| Ngày tham gia | Ngày đăng ký tài khoản |
| Trạng thái | Kích hoạt / Vô hiệu hóa / Chờ xác nhận |
| Thao tác | Kích hoạt/Vô hiệu hóa, Gán vai trò |

## Trạng thái người dùng

| Trạng thái | Mô tả | Màu sắc |
|------------|-------|---------|
| Chờ xác nhận | Mới đăng ký, chưa kích hoạt | Vàng |
| Kích hoạt | Đang hoạt động | Xanh lá |
| Vô hiệu hóa | Đã bị khóa | Đỏ |

## Tính năng tìm kiếm & lọc

| Tính năng | Mô tả |
|-----------|-------|
| Tìm kiếm | Theo email hoặc tên |
| Lọc vai trò | Reader / Librarian / Admin |
| Lọc trạng thái | Kích hoạt / Vô hiệu hóa / Chờ xác nhận |
| Phân trang | 20 người dùng/trang |

## Lưu ý
- Không thể vô hiệu hóa tài khoản Admin cuối cùng
- Vô hiệu hóa người dùng sẽ đăng xuất họ khỏi hệ thống

