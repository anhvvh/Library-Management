# 2.2.4 Xem Chi Tiết Sách

## Thông tin chung
- **Actor:** Tất cả người dùng (không cần đăng nhập)
- **Yêu cầu:** Không có
- **Mục đích:** Xem thông tin chi tiết của một cuốn sách

## Flowchart

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Chi tiết sách]
    A --> B{Sách tồn tại?}
    
    B -->|Không| C[Hiển thị lỗi 404:<br/>Sách không tồn tại]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Lấy thông tin sách<br/>từ database]
    D --> E[Hiển thị thông tin:<br/>- Tên sách<br/>- Tác giả<br/>- ISBN<br/>- Năm xuất bản<br/>- Thể loại<br/>- Mô tả chi tiết<br/>- Số lượng có sẵn<br/>- Số lượng đang mượn]
    
    E --> F{Kiểm tra vai trò<br/>người dùng}
    
    F -->|Khách/Độc giả| G[Hiển thị nút<br/>Mượn sách]
    
    F -->|Nhân viên| H[Hiển thị:<br/>- Nút Sửa<br/>- Nút Xóa<br/>- Lịch sử mượn]
    H --> I[Lấy lịch sử mượn<br/>từ database]
    I --> J[Hiển thị bảng lịch sử:<br/>- Độc giả<br/>- Ngày mượn<br/>- Ngày hết hạn<br/>- Trạng thái]
    
    G --> End2([Kết thúc])
    J --> End3([Kết thúc])
```

## Flowchart - Độc giả mượn sách

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Mượn sách]
    A --> B{Đã đăng nhập?}
    
    B -->|Chưa| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Rồi| D[Chuyển tới flow<br/>Mượn sách 2.3.1]
    D --> End2([Kết thúc])
```

## Thông tin hiển thị

### Cho tất cả người dùng

| Thông tin | Mô tả |
|-----------|-------|
| Tên sách | Tên đầy đủ |
| Tác giả | Tên tác giả |
| ISBN | Mã ISBN (nếu có) |
| Năm xuất bản | Năm sách được xuất bản |
| Thể loại | Danh sách thể loại |
| Mô tả | Mô tả chi tiết về sách |
| Số lượng có sẵn | Số bản còn trong thư viện |
| Số lượng đang mượn | Số bản đang được mượn |

### Chỉ cho Nhân viên thư viện

| Thông tin | Mô tả |
|-----------|-------|
| Lịch sử mượn | Bảng hiển thị lịch sử mượn sách |
| Độc giả | Tên độc giả đã/đang mượn |
| Ngày mượn | Ngày bắt đầu mượn |
| Ngày hết hạn | Ngày phải trả sách |
| Trạng thái | Đang mượn / Đã trả / Quá hạn |

## Thao tác theo vai trò

| Vai trò | Thao tác |
|---------|----------|
| Khách (chưa đăng nhập) | Xem thông tin, Click Mượn sách → Đăng nhập |
| Độc giả | Xem thông tin, Mượn sách |
| Nhân viên | Xem thông tin, Xem lịch sử mượn, Sửa, Xóa |

## Luồng thay thế

### A1: Sách không tồn tại
- Hiển thị trang lỗi 404
- Cung cấp link quay về danh sách sách

