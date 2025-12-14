# 2.4.2 Xác Nhận Trả Sách

## Thông tin chung
- **Actor:** Nhân viên thư viện
- **Yêu cầu:** Đăng nhập với vai trò Nhân viên thư viện
- **Mục đích:** Xác nhận trả sách và kiểm tra tình trạng sách

## Flowchart - Xem danh sách chờ xác nhận trả

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang Quản lý mượn trả<br/>Tab: Chờ xác nhận trả]
    A --> B{Đã đăng nhập<br/>với vai trò Nhân viên?}
    
    B -->|Không| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Lấy danh sách yêu cầu trả<br/>Trạng thái: Chờ xác nhận]
    D --> E[Hiển thị bảng:<br/>- Tên sách<br/>- Tên độc giả<br/>- Ngày mượn<br/>- Hạn trả<br/>- Trạng thái quá hạn<br/>- Thao tác]
    E --> End2([Kết thúc])
```

## Flowchart - Xác nhận trả sách

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Xác nhận trả<br/>trên yêu cầu]
    A --> B[Hiển thị modal xác nhận trả]
    B --> C[Chọn tình trạng sách]
    C --> D{Tình trạng?}
    
    D -->|Bình thường| E[Không cần thêm thông tin]
    E --> F{Kiểm tra quá hạn?}
    
    F -->|Không quá hạn| G[Click Xác nhận]
    G --> H[Cập nhật đơn mượn:<br/>Trạng thái: Đã trả<br/>Ngày trả: Hôm nay]
    H --> I[Cập nhật sách:<br/>+ Số lượng có sẵn<br/>- Số lượng đang mượn]
    I --> J[Hiển thị thông báo:<br/>Xác nhận trả sách thành công]
    J --> End1([Kết thúc])
    
    F -->|Quá hạn| K[Tự động tạo phiếu phạt<br/>Loại: Trả muộn]
    K --> L[Chọn mức phạt trả muộn]
    L --> G
    
    D -->|Hư hỏng| M[Chọn mức phạt hư hỏng<br/>từ danh sách]
    M --> N[Nhập ghi chú<br/>mô tả tình trạng hư hỏng]
    N --> O{Kiểm tra quá hạn?}
    
    O -->|Quá hạn| P[Tạo thêm phiếu phạt<br/>Loại: Trả muộn]
    P --> Q[Click Xác nhận]
    
    O -->|Không quá hạn| Q
    
    Q --> R[Tạo phiếu phạt hư hỏng]
    R --> H
    
    D -->|Mất| S[Chọn mức phạt mất sách<br/>từ danh sách]
    S --> T[Nhập ghi chú]
    T --> U[Click Xác nhận]
    U --> V[Tạo phiếu phạt mất sách]
    V --> W[Cập nhật đơn mượn:<br/>Trạng thái: Đã trả<br/>Tình trạng: Mất]
    W --> X[Cập nhật sách:<br/>- Số lượng đang mượn<br/>Không tăng số lượng có sẵn]
    X --> J
```

## Tình trạng sách khi trả

| Tình trạng | Mô tả | Yêu cầu |
|------------|-------|---------|
| Bình thường | Sách còn nguyên vẹn | Không cần thêm thông tin |
| Hư hỏng | Sách bị hư hỏng | Chọn mức phạt + Nhập ghi chú |
| Mất | Sách bị mất | Chọn mức phạt + Nhập ghi chú |

## Xử lý phiếu phạt

### Trường hợp 1: Bình thường + Đúng hạn
- Không tạo phiếu phạt
- Cập nhật đơn mượn thành "Đã trả"

### Trường hợp 2: Bình thường + Quá hạn
- Tạo 1 phiếu phạt: Trả muộn
- Cập nhật đơn mượn thành "Đã trả"

### Trường hợp 3: Hư hỏng + Đúng hạn
- Tạo 1 phiếu phạt: Hư hỏng
- Cập nhật đơn mượn thành "Đã trả"

### Trường hợp 4: Hư hỏng + Quá hạn
- Tạo 2 phiếu phạt: Trả muộn + Hư hỏng
- Cập nhật đơn mượn thành "Đã trả"

### Trường hợp 5: Mất
- Tạo 1 phiếu phạt: Mất sách
- Cập nhật đơn mượn thành "Đã trả"
- KHÔNG tăng số lượng sách có sẵn

## Validation Rules

| Trường | Quy tắc |
|--------|---------|
| Tình trạng sách | Bắt buộc chọn (Bình thường/Hư hỏng/Mất) |
| Mức phạt | Bắt buộc khi Hư hỏng/Trả muộn/Mất |
| Ghi chú | Bắt buộc khi Hư hỏng/Mất, tối đa 500 ký tự |

## Cập nhật số lượng sách

| Tình trạng | Số lượng có sẵn | Số lượng đang mượn |
|------------|-----------------|-------------------|
| Bình thường | +1 | -1 |
| Hư hỏng | +1 | -1 |
| Mất | Không đổi | -1 |

## Thông tin phiếu phạt được tạo

| Trường | Giá trị |
|--------|---------|
| Loại phạt | Trả muộn / Hư hỏng / Mất sách |
| Mức phạt | Từ danh sách mức phạt đã cấu hình |
| Số tiền | Theo mức phạt đã chọn |
| Ngày phạt | Ngày hiện tại |
| Trạng thái | Chưa thanh toán |
| Ghi chú | Nội dung nhân viên nhập |
| Đơn mượn liên quan | ID đơn mượn |

