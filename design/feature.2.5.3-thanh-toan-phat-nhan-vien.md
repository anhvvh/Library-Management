# 2.5.3 Xem & Thanh Toán Khoản Phạt (Nhân Viên)

## Thông tin chung
- **Actor:** Nhân viên thư viện
- **Yêu cầu:** Đăng nhập với vai trò Nhân viên thư viện
- **Mục đích:** Xác nhận hoặc từ chối thanh toán khoản phạt

## Flowchart - Xem danh sách chờ xác nhận

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Quản lý khoản phạt]
    A --> B{Đã đăng nhập<br/>với vai trò Nhân viên?}
    
    B -->|Không| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Lấy danh sách phiếu phạt<br/>Trạng thái: Chờ xác nhận]
    D --> E[Hiển thị bảng:<br/>- Tên độc giả<br/>- Loại phạt<br/>- Số tiền<br/>- Ngày thanh toán<br/>- Thao tác]
    E --> End2([Kết thúc])
```

## Flowchart - Xác nhận thanh toán

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Xác nhận<br/>trên phiếu phạt]
    A --> B[Hiển thị modal xác nhận:<br/>Xác nhận đã nhận thanh toán?]
    B --> C{Xác nhận?}
    
    C -->|Hủy| End1([Kết thúc])
    
    C -->|Xác nhận| D[Cập nhật phiếu phạt:<br/>- Trạng thái: Đã thanh toán<br/>- Ngày xác nhận: Hôm nay<br/>- Người xác nhận: ID nhân viên]
    D --> E[Hiển thị thông báo:<br/>Xác nhận thanh toán thành công]
    E --> F[Cập nhật danh sách]
    F --> End2([Kết thúc])
```

## Flowchart - Từ chối thanh toán

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Từ chối<br/>trên phiếu phạt]
    A --> B[Hiển thị modal từ chối]
    B --> C[Nhập lý do từ chối<br/>Bắt buộc]
    C --> D[Click Xác nhận từ chối]
    D --> E{Validate lý do}
    
    E -->|Trống| F[Hiển thị lỗi:<br/>Vui lòng nhập lý do từ chối]
    F --> C
    
    E -->|Hợp lệ| G[Cập nhật phiếu phạt:<br/>- Trạng thái: Từ chối<br/>- Lý do từ chối: Nội dung nhập]
    G --> H[Hiển thị thông báo:<br/>Đã từ chối thanh toán]
    H --> I[Cập nhật danh sách]
    I --> End([Kết thúc])
```

## Thông tin hiển thị

| Cột | Mô tả |
|-----|-------|
| Tên độc giả | Tên người có khoản phạt |
| Email | Email độc giả |
| Loại phạt | Trả muộn / Hư hỏng / Mất sách |
| Số tiền | Số tiền phạt |
| Ngày thanh toán | Ngày độc giả xác nhận thanh toán |
| Thao tác | Xác nhận / Từ chối |

## Validation Rules

| Trường | Quy tắc |
|--------|---------|
| Lý do từ chối | Bắt buộc, tối đa 500 ký tự |

## Lý do từ chối phổ biến
- Chưa nhận được tiền chuyển khoản
- Số tiền không đúng
- Nội dung chuyển khoản không đúng
- Lý do khác

## Cập nhật khi xác nhận

| Trường | Giá trị |
|--------|---------|
| Trạng thái | Đã thanh toán |
| Ngày xác nhận | Ngày hiện tại |
| Người xác nhận | ID nhân viên đang đăng nhập |

## Cập nhật khi từ chối

| Trường | Giá trị |
|--------|---------|
| Trạng thái | Từ chối |
| Lý do từ chối | Nội dung nhân viên nhập |

