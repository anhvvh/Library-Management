# 2.6.2 Gán Vai Trò

## Thông tin chung
- **Actor:** Quản lý viên
- **Yêu cầu:** Đăng nhập với vai trò Quản lý viên
- **Mục đích:** Thay đổi vai trò của người dùng trong hệ thống

## Flowchart

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Xem danh sách người dùng]
    A --> B[Click Gán vai trò<br/>trên người dùng]
    B --> C[Hiển thị modal gán vai trò]
    C --> D[Hiển thị thông tin người dùng:<br/>- Email<br/>- Tên<br/>- Vai trò hiện tại]
    D --> E[Chọn vai trò mới:<br/>- Reader<br/>- Librarian<br/>- Admin]
    E --> F{Vai trò mới<br/>khác vai trò hiện tại?}
    
    F -->|Giống| G[Hiển thị thông báo:<br/>Vai trò không thay đổi]
    G --> End1([Kết thúc])
    
    F -->|Khác| H{Đang gán Admin<br/>cho người khác?}
    
    H -->|Có| I[Hiển thị cảnh báo:<br/>Vai trò Admin có toàn quyền.<br/>Bạn có chắc chắn?]
    I --> J{Xác nhận?}
    J -->|Hủy| End2([Kết thúc])
    J -->|Xác nhận| K[Cập nhật vai trò<br/>trong database]
    
    H -->|Không| L{Đang hạ cấp Admin<br/>thành vai trò khác?}
    
    L -->|Có| M{Còn Admin khác<br/>trong hệ thống?}
    M -->|Không| N[Hiển thị lỗi:<br/>Không thể hạ cấp Admin cuối cùng]
    N --> End3([Kết thúc])
    M -->|Có| K
    
    L -->|Không| K
    
    K --> O[Hiển thị thông báo:<br/>Cập nhật vai trò thành công]
    O --> P[Cập nhật danh sách]
    P --> End4([Kết thúc])
```

## Vai trò trong hệ thống

| Vai trò | Mô tả | Quyền hạn |
|---------|-------|-----------|
| Reader | Độc giả | Mượn sách, xem lịch sử, thanh toán phạt |
| Librarian | Nhân viên thư viện | Quản lý sách, xác nhận mượn/trả, quản lý phạt |
| Admin | Quản lý viên | Toàn quyền, quản lý người dùng, báo cáo |

## Ma trận quyền hạn

| Chức năng | Reader | Librarian | Admin |
|-----------|--------|-----------|-------|
| Xem sách | x | x | x |
| Mượn sách | x | | |
| Quản lý sách | | x | x |
| Xác nhận mượn/trả | | x | x |
| Quản lý thể loại | | x | x |
| Quản lý mức phạt | | | x |
| Quản lý người dùng | | | x |
| Gán vai trò | | | x |
| Xem báo cáo | | x | x |

## Quy tắc gán vai trò

| Quy tắc | Mô tả |
|---------|-------|
| Admin cuối cùng | Không thể hạ cấp Admin cuối cùng trong hệ thống |
| Tự hạ cấp | Admin có thể tự hạ cấp nếu còn Admin khác |
| Nâng cấp Admin | Cần xác nhận khi gán vai trò Admin |

## Cập nhật khi gán vai trò

| Trường | Giá trị |
|--------|---------|
| Vai trò | Vai trò mới được chọn |
| Ngày cập nhật | Ngày hiện tại |
| Người cập nhật | ID Admin đang thao tác |

## Lưu ý
- Thay đổi vai trò có hiệu lực ngay lập tức
- Người dùng cần đăng nhập lại để cập nhật quyền hạn mới

