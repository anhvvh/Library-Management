# 2.7.2 Báo Cáo Chi Tiết

## Thông tin chung
- **Actor:** Quản lý viên, Nhân viên thư viện
- **Yêu cầu:** Đăng nhập với vai trò Quản lý viên hoặc Nhân viên
- **Mục đích:** Xem báo cáo chi tiết và xuất dữ liệu

## Flowchart - Chọn loại báo cáo

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang Báo cáo]
    A --> B{Đã đăng nhập<br/>với vai trò phù hợp?}
    
    B -->|Không| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Hiển thị danh sách<br/>loại báo cáo]
    D --> E{Chọn loại báo cáo?}
    
    E -->|Báo cáo Sách| F[Chuyển tới<br/>Báo cáo Sách]
    E -->|Báo cáo Mượn Trả| G[Chuyển tới<br/>Báo cáo Mượn Trả]
    E -->|Báo cáo Phạt| H[Chuyển tới<br/>Báo cáo Phạt]
    E -->|Báo cáo Sách Mất/Hư| I[Chuyển tới<br/>Báo cáo Sách Mất/Hư]
    
    F --> End2([Kết thúc])
    G --> End2
    H --> End2
    I --> End2
```

## Flowchart - Lọc và xuất báo cáo

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Xem báo cáo]
    A --> B[Chọn khoảng thời gian:<br/>- Ngày<br/>- Tuần<br/>- Tháng<br/>- Quý<br/>- Năm<br/>- Tùy chỉnh]
    B --> C[Áp dụng bộ lọc]
    C --> D[Hiển thị dữ liệu báo cáo<br/>theo khoảng thời gian]
    D --> E{Xuất báo cáo?}
    
    E -->|Không| End1([Kết thúc])
    
    E -->|Có| F[Click Xuất CSV]
    F --> G[Tạo file CSV<br/>với dữ liệu đã lọc]
    G --> H[Tải file xuống]
    H --> End2([Kết thúc])
```

## Các loại báo cáo

### 1. Báo cáo Sách

| Thông tin | Mô tả |
|-----------|-------|
| Tổng số sách | Số đầu sách trong thư viện |
| Theo thể loại | Phân bổ sách theo thể loại |
| Theo trạng thái | Có sẵn / Đang mượn / Mất / Hư |
| Số lần mượn | Thống kê lượt mượn theo sách |

### 2. Báo cáo Mượn Trả

| Thông tin | Mô tả |
|-----------|-------|
| Tổng số đơn mượn | Trong khoảng thời gian |
| Đã xác nhận | Số đơn đã xác nhận |
| Đã trả | Số đơn đã hoàn thành |
| Quá hạn | Số đơn quá hạn |
| Biểu đồ xu hướng | Line chart theo ngày/tháng |

### 3. Báo cáo Phạt

| Thông tin | Mô tả |
|-----------|-------|
| Tổng số phiếu phạt | Trong khoảng thời gian |
| Tổng tiền phạt | Tổng số tiền phạt |
| Đã thu | Số tiền đã thanh toán |
| Chưa thu | Số tiền chưa thanh toán |
| Theo loại phạt | Trả muộn / Hư hỏng / Mất |

### 4. Báo cáo Sách Mất/Hư

| Thông tin | Mô tả |
|-----------|-------|
| Danh sách sách mất | Tên, ngày mất, độc giả |
| Danh sách sách hư | Tên, mức độ, ghi chú |
| Tổng thiệt hại | Ước tính giá trị |
| Cần thay thế | Danh sách sách cần bổ sung |

## Bộ lọc thời gian

| Tùy chọn | Mô tả |
|----------|-------|
| Hôm nay | Dữ liệu trong ngày |
| Tuần này | 7 ngày gần nhất |
| Tháng này | Tháng hiện tại |
| Quý này | 3 tháng hiện tại |
| Năm này | Năm hiện tại |
| Tùy chỉnh | Chọn từ ngày - đến ngày |

## Xuất CSV

| Thông tin | Mô tả |
|-----------|-------|
| Định dạng | CSV (UTF-8 with BOM) |
| Tên file | [Loại báo cáo]_[Ngày xuất].csv |
| Nội dung | Dữ liệu theo bộ lọc đã chọn |
| Encoding | UTF-8 (hỗ trợ tiếng Việt) |

