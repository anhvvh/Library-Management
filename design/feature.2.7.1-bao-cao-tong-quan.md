# 2.7.1 Báo Cáo Tổng Quan (Dashboard)

## Thông tin chung
- **Actor:** Quản lý viên, Nhân viên thư viện
- **Yêu cầu:** Đăng nhập với vai trò Quản lý viên hoặc Nhân viên
- **Mục đích:** Xem tổng quan tình hình hoạt động của thư viện

## Flowchart

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập Dashboard]
    A --> B{Đã đăng nhập<br/>với vai trò phù hợp?}
    
    B -->|Không| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Lấy dữ liệu thống kê<br/>từ database]
    D --> E[Hiển thị các widget:]
    
    E --> F[Widget 1:<br/>Thống kê sách<br/>- Có sẵn<br/>- Đang mượn<br/>- Bị mất<br/>- Hư hỏng]
    
    E --> G[Widget 2:<br/>Thống kê độc giả<br/>- Hoạt động<br/>- Vô hiệu hóa]
    
    E --> H[Widget 3:<br/>Đơn mượn hôm nay<br/>- Số lượng]
    
    E --> I[Widget 4:<br/>Top 5 sách phổ biến]
    
    E --> J[Widget 5:<br/>Độc giả nợ quá hạn]
    
    F --> End2([Kết thúc])
    G --> End2
    H --> End2
    I --> End2
    J --> End2
```

## Các widget hiển thị

### Widget 1: Thống kê sách

| Thông tin | Mô tả |
|-----------|-------|
| Tổng số sách | Tổng số đầu sách trong thư viện |
| Có sẵn | Số bản sách có thể mượn |
| Đang mượn | Số bản sách đang được mượn |
| Bị mất | Số bản sách bị mất |
| Hư hỏng | Số bản sách bị hư hỏng |

### Widget 2: Thống kê độc giả

| Thông tin | Mô tả |
|-----------|-------|
| Tổng số độc giả | Tổng số tài khoản Reader |
| Hoạt động | Số tài khoản đang kích hoạt |
| Vô hiệu hóa | Số tài khoản đã vô hiệu hóa |

### Widget 3: Đơn mượn hôm nay

| Thông tin | Mô tả |
|-----------|-------|
| Số đơn mới | Số đơn mượn tạo trong ngày |
| Đã xác nhận | Số đơn đã xác nhận |
| Chờ xác nhận | Số đơn đang chờ |

### Widget 4: Top 5 sách phổ biến

| Thông tin | Mô tả |
|-----------|-------|
| Tên sách | Tên sách được mượn nhiều nhất |
| Số lượt mượn | Tổng số lần được mượn |
| Biểu đồ | Bar chart hiển thị |

### Widget 5: Độc giả nợ quá hạn

| Thông tin | Mô tả |
|-----------|-------|
| Tên độc giả | Tên người có sách quá hạn |
| Email | Email liên hệ |
| Số sách quá hạn | Số sách chưa trả |
| Số ngày quá hạn | Số ngày trễ hạn |

## Biểu đồ hiển thị

| Biểu đồ | Loại | Dữ liệu |
|---------|------|---------|
| Thống kê sách | Pie chart | Phân bổ trạng thái sách |
| Top 5 sách | Bar chart | Lượt mượn theo sách |
| Xu hướng mượn | Line chart | Số lượt mượn theo ngày (7 ngày) |

## Auto-refresh
- Dashboard tự động cập nhật mỗi 5 phút
- Có nút Refresh thủ công

