# 2.3.3 Xem Lịch Sử Mượn Sách (Độc Giả)

## Thông tin chung
- **Actor:** Độc giả
- **Yêu cầu:** Đăng nhập với vai trò Độc giả
- **Mục đích:** Xem lịch sử mượn sách, gia hạn sách đang mượn

## Flowchart - Xem lịch sử

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Lịch sử mượn sách]
    A --> B{Đã đăng nhập?}
    
    B -->|Chưa| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Rồi| D[Lấy lịch sử mượn sách<br/>của độc giả]
    D --> E[Hiển thị theo tabs:<br/>- Đang mượn<br/>- Chờ xác nhận<br/>- Đã trả<br/>- Bị từ chối]
    E --> F{Chọn tab nào?}
    
    F -->|Đang mượn| G[Hiển thị danh sách:<br/>- Tên sách, Tác giả<br/>- Ngày mượn<br/>- Hạn trả<br/>- Số ngày còn lại<br/>- Nút: Gia hạn, Xin trả]
    
    F -->|Chờ xác nhận| H[Hiển thị danh sách:<br/>- Tên sách, Tác giả<br/>- Ngày yêu cầu<br/>- Thời hạn mượn]
    
    F -->|Đã trả| I[Hiển thị danh sách:<br/>- Tên sách, Tác giả<br/>- Ngày mượn<br/>- Ngày trả]
    
    F -->|Bị từ chối| J[Hiển thị danh sách:<br/>- Tên sách, Tác giả<br/>- Lý do từ chối]
    
    G --> End2([Kết thúc])
    H --> End2
    I --> End2
    J --> End2
```

## Flowchart - Gia hạn sách

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Gia hạn<br/>trên sách đang mượn]
    A --> B{Kiểm tra điều kiện<br/>gia hạn}
    
    B --> C{Sách đã quá hạn?}
    C -->|Quá hạn| D[Hiển thị lỗi:<br/>Không thể gia hạn sách quá hạn]
    D --> End1([Kết thúc])
    
    C -->|Chưa quá hạn| E{Đã gia hạn<br/>trước đó?}
    E -->|Đã gia hạn 1 lần| F[Hiển thị lỗi:<br/>Sách chỉ được gia hạn 1 lần]
    F --> End2([Kết thúc])
    
    E -->|Chưa gia hạn| G[Hiển thị modal xác nhận:<br/>Gia hạn thêm 7 ngày?]
    G --> H{Xác nhận?}
    
    H -->|Hủy| End3([Kết thúc])
    
    H -->|Xác nhận| I[Cập nhật đơn mượn:<br/>- Ngày hết hạn += 7 ngày<br/>- Đánh dấu đã gia hạn]
    I --> J[Hiển thị thông báo:<br/>Gia hạn thành công.<br/>Hạn trả mới: ngày/tháng/năm]
    J --> K[Cập nhật danh sách]
    K --> End4([Kết thúc])
```

## Flowchart - Lọc theo trạng thái

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Chọn trạng thái<br/>từ dropdown]
    A --> B{Trạng thái?}
    
    B -->|Tất cả| C[Hiển thị tất cả đơn mượn]
    B -->|Chờ xác nhận| D[Lọc đơn chờ xác nhận]
    B -->|Đang mượn| E[Lọc đơn đang mượn]
    B -->|Quá hạn| F[Lọc đơn quá hạn]
    B -->|Đã trả| G[Lọc đơn đã trả]
    B -->|Bị từ chối| H[Lọc đơn bị từ chối]
    
    C --> End([Kết thúc])
    D --> End
    E --> End
    F --> End
    G --> End
    H --> End
```

## Thông tin hiển thị theo trạng thái

### Tab "Đang mượn"

| Thông tin | Mô tả |
|-----------|-------|
| Tên sách | Tên sách đang mượn |
| Tác giả | Tên tác giả |
| Ngày mượn | Ngày bắt đầu mượn |
| Hạn trả | Ngày phải trả sách |
| Số ngày còn lại | Số ngày còn lại trước hạn (âm nếu quá hạn) |
| Thao tác | Gia hạn (nếu đủ điều kiện), Xin trả sách |

### Tab "Chờ xác nhận"

| Thông tin | Mô tả |
|-----------|-------|
| Tên sách | Tên sách yêu cầu mượn |
| Tác giả | Tên tác giả |
| Ngày yêu cầu | Ngày tạo yêu cầu |
| Thời hạn mượn | Số ngày muốn mượn |

### Tab "Đã trả"

| Thông tin | Mô tả |
|-----------|-------|
| Tên sách | Tên sách đã trả |
| Tác giả | Tên tác giả |
| Ngày mượn | Ngày bắt đầu mượn |
| Ngày trả | Ngày trả sách thực tế |

### Tab "Bị từ chối"

| Thông tin | Mô tả |
|-----------|-------|
| Tên sách | Tên sách bị từ chối |
| Tác giả | Tên tác giả |
| Ngày yêu cầu | Ngày tạo yêu cầu |
| Lý do từ chối | Lý do nhân viên từ chối |

## Điều kiện gia hạn

| Điều kiện | Mô tả |
|-----------|-------|
| Chưa quá hạn | Ngày hiện tại < Ngày hết hạn |
| Chưa gia hạn | Sách chưa được gia hạn lần nào |
| Thời gian gia hạn | +7 ngày |
| Số lần gia hạn tối đa | 1 lần |

## Trạng thái hiển thị

| Trạng thái | Màu sắc | Mô tả |
|------------|---------|-------|
| Chờ xác nhận | Vàng | Đang chờ nhân viên xác nhận |
| Đang mượn | Xanh dương | Đang trong thời hạn mượn |
| Quá hạn | Đỏ | Đã quá hạn trả |
| Đã trả | Xanh lá | Đã trả sách |
| Bị từ chối | Xám | Yêu cầu bị từ chối |

