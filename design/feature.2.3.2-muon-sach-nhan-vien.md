# 2.3.2 Mượn Sách (Nhân Viên Thư Viện)

## Thông tin chung
- **Actor:** Nhân viên thư viện
- **Yêu cầu:** Đăng nhập với vai trò Nhân viên thư viện
- **Mục đích:** Xác nhận hoặc từ chối yêu cầu mượn sách của độc giả

## Flowchart - Xem danh sách chờ xác nhận

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Quản lý mượn trả]
    A --> B{Đã đăng nhập<br/>với vai trò Nhân viên?}
    
    B -->|Không| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Lấy danh sách đơn mượn<br/>Trạng thái: Chờ xác nhận]
    D --> E[Hiển thị bảng đơn mượn:<br/>- Tên sách<br/>- Tên độc giả<br/>- Ngày yêu cầu<br/>- Thời hạn mượn<br/>- Thao tác]
    E --> End2([Kết thúc])
```

## Flowchart - Xác nhận mượn sách

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Xác nhận<br/>trên đơn mượn]
    A --> B{Kiểm tra sách<br/>còn sẵn?}
    
    B -->|Không còn| C[Hiển thị lỗi:<br/>Sách đã hết.<br/>Vui lòng từ chối đơn này]
    C --> End1([Kết thúc])
    
    B -->|Còn sách| D[Hiển thị modal xác nhận:<br/>Xác nhận cho mượn sách?]
    D --> E{Xác nhận?}
    
    E -->|Hủy| End2([Kết thúc])
    
    E -->|Xác nhận| F[Cập nhật đơn mượn:<br/>- Trạng thái: Đang mượn<br/>- Ngày mượn: Hôm nay<br/>- Ngày hết hạn: Tính theo thời hạn]
    F --> G[Cập nhật sách:<br/>- Giảm số lượng có sẵn<br/>- Tăng số lượng đang mượn]
    G --> H[Hiển thị thông báo:<br/>Xác nhận mượn thành công]
    H --> I[Cập nhật danh sách]
    I --> End3([Kết thúc])
```

## Flowchart - Từ chối mượn sách

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Từ chối<br/>trên đơn mượn]
    A --> B[Hiển thị modal từ chối]
    B --> C[Nhập lý do từ chối<br/>Bắt buộc]
    C --> D[Click Xác nhận từ chối]
    D --> E{Validate lý do}
    
    E -->|Trống| F[Hiển thị lỗi:<br/>Vui lòng nhập lý do từ chối]
    F --> C
    
    E -->|Hợp lệ| G[Cập nhật đơn mượn:<br/>- Trạng thái: Bị từ chối<br/>- Lý do từ chối: Nội dung nhập]
    G --> H[Hiển thị thông báo:<br/>Đã từ chối đơn mượn]
    H --> I[Cập nhật danh sách]
    I --> End([Kết thúc])
```

## Thông tin hiển thị trong danh sách

| Cột | Mô tả |
|-----|-------|
| Tên sách | Tên sách được yêu cầu mượn |
| Tên độc giả | Tên người yêu cầu mượn |
| Email độc giả | Email liên hệ |
| Ngày yêu cầu | Ngày tạo đơn mượn |
| Thời hạn mượn | Số ngày muốn mượn |
| Thao tác | Xác nhận / Từ chối |

## Cập nhật khi xác nhận

| Đối tượng | Cập nhật |
|-----------|----------|
| Đơn mượn - Trạng thái | Đang mượn |
| Đơn mượn - Ngày mượn | Ngày hiện tại |
| Đơn mượn - Ngày hết hạn | Ngày mượn + Thời hạn mượn |
| Sách - Số lượng có sẵn | Giảm 1 |
| Sách - Số lượng đang mượn | Tăng 1 |

## Cập nhật khi từ chối

| Đối tượng | Cập nhật |
|-----------|----------|
| Đơn mượn - Trạng thái | Bị từ chối |
| Đơn mượn - Lý do từ chối | Nội dung nhân viên nhập |
| Sách | Không thay đổi |

## Validation Rules

| Trường | Quy tắc |
|--------|---------|
| Lý do từ chối | Bắt buộc, tối đa 500 ký tự |

## Lý do từ chối phổ biến
- Sách đã hết
- Thông tin độc giả không hợp lệ
- Độc giả chưa xác minh tài khoản
- Lý do khác (nhập tự do)

