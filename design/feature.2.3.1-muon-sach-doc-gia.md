# 2.3.1 Mượn Sách (Độc Giả)

## Thông tin chung
- **Actor:** Độc giả
- **Yêu cầu:** Đăng nhập với vai trò Độc giả
- **Mục đích:** Tạo yêu cầu mượn sách

## Flowchart

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Xem chi tiết sách]
    A --> B[Click Mượn Sách]
    B --> C{Đã đăng nhập?}
    
    C -->|Chưa| D[Chuyển hướng tới<br/>trang Đăng nhập]
    D --> End1([Kết thúc])
    
    C -->|Rồi| E{Kiểm tra điều kiện<br/>mượn sách}
    
    E --> F{Sách còn sẵn?<br/>Số lượng > 0}
    F -->|Không| G[Hiển thị lỗi:<br/>Sách đã hết]
    G --> End2([Kết thúc])
    
    F -->|Có| H{Độc giả đã mượn<br/>tối đa 5 cuốn?}
    H -->|Đã đạt giới hạn| I[Hiển thị lỗi:<br/>Bạn đã mượn tối đa 5 cuốn.<br/>Vui lòng trả sách trước khi mượn thêm]
    I --> End3([Kết thúc])
    
    H -->|Chưa đạt| J{Có khoản phạt<br/>chưa thanh toán?}
    J -->|Có| K[Hiển thị lỗi:<br/>Bạn có khoản phạt chưa thanh toán.<br/>Vui lòng thanh toán trước]
    K --> End4([Kết thúc])
    
    J -->|Không| L{Đã mượn sách này<br/>và chưa trả?}
    L -->|Đã mượn| M[Hiển thị lỗi:<br/>Bạn đang mượn sách này]
    M --> End5([Kết thúc])
    
    L -->|Chưa mượn| N[Hiển thị modal mượn sách]
    N --> O[Chọn thời hạn mượn:<br/>- Mặc định: 14 ngày<br/>- Tối đa: 30 ngày]
    O --> P[Click Xác nhận mượn]
    P --> Q[Tạo đơn mượn<br/>Trạng thái: Chờ xác nhận]
    Q --> R[Hiển thị thông báo:<br/>Yêu cầu mượn sách thành công.<br/>Vui lòng chờ nhân viên xác nhận]
    R --> End6([Kết thúc])
```

## Điều kiện mượn sách

| Điều kiện | Mô tả |
|-----------|-------|
| Sách còn sẵn | Số lượng có sẵn > 0 |
| Giới hạn mượn | Độc giả chưa mượn quá 5 cuốn (đang mượn) |
| Không có nợ phạt | Không có khoản phạt chưa thanh toán |
| Chưa mượn sách này | Chưa có đơn mượn sách này ở trạng thái Chờ xác nhận/Đang mượn |

## Thời hạn mượn

| Thông số | Giá trị |
|----------|---------|
| Mặc định | 14 ngày |
| Tối thiểu | 7 ngày |
| Tối đa | 30 ngày |

## Trạng thái đơn mượn sau tạo

| Trường | Giá trị |
|--------|---------|
| Trạng thái | Chờ xác nhận |
| Ngày tạo | Ngày hiện tại |
| Ngày mượn | Chưa có (sẽ cập nhật khi nhân viên xác nhận) |
| Ngày hết hạn | Chưa có (sẽ tính từ ngày mượn + thời hạn) |
| Thời hạn mượn | Số ngày độc giả chọn |

## Luồng thay thế

### A1: Sách hết
- Hiển thị trạng thái "Hết sách"
- Có thể hiển thị ngày dự kiến có sách (nếu có đơn mượn sắp hết hạn)

### A2: Đã đạt giới hạn mượn
- Hiển thị số sách đang mượn
- Link tới trang Lịch sử mượn để trả sách

### A3: Có khoản phạt
- Hiển thị tổng số tiền phạt
- Link tới trang Thanh toán phạt

