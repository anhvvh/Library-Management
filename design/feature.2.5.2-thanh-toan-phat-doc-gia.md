# 2.5.2 Xem & Thanh Toán Khoản Phạt (Độc Giả)

## Thông tin chung
- **Actor:** Độc giả
- **Yêu cầu:** Đăng nhập với vai trò Độc giả
- **Mục đích:** Xem danh sách khoản phạt và thực hiện thanh toán

## Flowchart - Xem danh sách khoản phạt

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Khoản phạt của tôi]
    A --> B{Đã đăng nhập?}
    
    B -->|Chưa| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Rồi| D[Lấy danh sách phiếu phạt<br/>của độc giả]
    D --> E[Hiển thị theo tabs:<br/>- Chưa thanh toán<br/>- Chờ xác nhận<br/>- Đã thanh toán<br/>- Bị từ chối]
    E --> F{Chọn tab nào?}
    
    F -->|Chưa thanh toán| G[Hiển thị danh sách:<br/>- Loại phạt<br/>- Nguyên nhân<br/>- Số tiền<br/>- Ngày phạt<br/>- Nút: Thanh toán]
    
    F -->|Chờ xác nhận| H[Hiển thị danh sách:<br/>- Loại phạt<br/>- Số tiền<br/>- Ngày thanh toán]
    
    F -->|Đã thanh toán| I[Hiển thị danh sách:<br/>- Loại phạt<br/>- Số tiền<br/>- Ngày thanh toán<br/>- Ngày xác nhận]
    
    F -->|Bị từ chối| J[Hiển thị danh sách:<br/>- Loại phạt<br/>- Số tiền<br/>- Lý do từ chối]
    
    G --> End2([Kết thúc])
    H --> End2
    I --> End2
    J --> End2
```

## Flowchart - Thanh toán khoản phạt

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Thanh toán<br/>trên phiếu phạt]
    A --> B[Hiển thị modal thanh toán]
    B --> C[Hiển thị thông tin:<br/>- Loại phạt<br/>- Nguyên nhân<br/>- Số tiền cần thanh toán<br/>- Thông tin chuyển khoản]
    C --> D[Hiển thị thông tin ngân hàng:<br/>- Số tài khoản<br/>- Tên chủ tài khoản<br/>- Ngân hàng<br/>- Nội dung chuyển khoản]
    D --> E[Độc giả thực hiện<br/>chuyển khoản]
    E --> F[Click Đã thanh toán]
    F --> G[Cập nhật phiếu phạt:<br/>Trạng thái: Chờ xác nhận<br/>Ngày thanh toán: Hôm nay]
    G --> H[Hiển thị thông báo:<br/>Đã ghi nhận thanh toán.<br/>Vui lòng chờ nhân viên xác nhận]
    H --> I[Cập nhật giao diện]
    I --> End([Kết thúc])
```

## Thông tin hiển thị theo trạng thái

### Tab "Chưa thanh toán"

| Thông tin | Mô tả |
|-----------|-------|
| Loại phạt | Trả muộn / Hư hỏng / Mất sách |
| Nguyên nhân | Mô tả chi tiết (tên sách, lý do) |
| Số tiền | Số tiền cần thanh toán |
| Ngày phạt | Ngày tạo phiếu phạt |
| Thao tác | Nút Thanh toán |

### Tab "Chờ xác nhận"

| Thông tin | Mô tả |
|-----------|-------|
| Loại phạt | Trả muộn / Hư hỏng / Mất sách |
| Số tiền | Số tiền đã thanh toán |
| Ngày thanh toán | Ngày độc giả xác nhận đã thanh toán |
| Trạng thái | Badge "Chờ xác nhận" |

### Tab "Đã thanh toán"

| Thông tin | Mô tả |
|-----------|-------|
| Loại phạt | Trả muộn / Hư hỏng / Mất sách |
| Số tiền | Số tiền đã thanh toán |
| Ngày thanh toán | Ngày thanh toán |
| Ngày xác nhận | Ngày nhân viên xác nhận |

### Tab "Bị từ chối"

| Thông tin | Mô tả |
|-----------|-------|
| Loại phạt | Trả muộn / Hư hỏng / Mất sách |
| Số tiền | Số tiền cần thanh toán |
| Lý do từ chối | Lý do nhân viên từ chối |
| Thao tác | Nút Thanh toán lại |

## Thông tin chuyển khoản

| Thông tin | Giá trị mẫu |
|-----------|-------------|
| Ngân hàng | Vietcombank |
| Số tài khoản | 1234567890 |
| Chủ tài khoản | THƯ VIỆN ABC |
| Nội dung | PHAT [MÃ PHIẾU] [EMAIL] |

## Trạng thái phiếu phạt

| Trạng thái | Mô tả | Màu sắc |
|------------|-------|---------|
| Chưa thanh toán | Chưa thực hiện thanh toán | Đỏ |
| Chờ xác nhận | Đã thanh toán, chờ xác nhận | Vàng |
| Đã thanh toán | Đã xác nhận thanh toán | Xanh lá |
| Bị từ chối | Thanh toán bị từ chối | Xám |

## Luồng thay thế

### A1: Thanh toán bị từ chối
- Phiếu phạt chuyển về trạng thái hiển thị ở tab "Bị từ chối"
- Hiển thị lý do từ chối
- Độc giả có thể thanh toán lại

