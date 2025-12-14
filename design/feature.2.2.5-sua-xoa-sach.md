# 2.2.5 Sửa & Xóa Sách

## Thông tin chung
- **Actor:** Nhân viên thư viện
- **Yêu cầu:** Đăng nhập với vai trò Nhân viên thư viện
- **Mục đích:** Cập nhật thông tin sách hoặc xóa sách khỏi hệ thống

## Flowchart - Sửa sách

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Xem chi tiết sách]
    A --> B{Đã đăng nhập<br/>với vai trò Nhân viên?}
    
    B -->|Không| C[Không hiển thị nút Sửa]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Click nút Sửa]
    D --> E[Hiển thị form chỉnh sửa<br/>với dữ liệu hiện tại]
    E --> F[Chỉnh sửa thông tin:<br/>- Tên sách<br/>- Tác giả<br/>- Năm xuất bản<br/>- ISBN<br/>- Thể loại<br/>- Mô tả<br/>- Số lượng]
    F --> G[Click Lưu]
    G --> H{Validate dữ liệu}
    
    H -->|Lỗi| I[Hiển thị lỗi validation]
    I --> F
    
    H -->|Hợp lệ| J{Kiểm tra ISBN<br/>đã tồn tại ở sách khác?}
    
    J -->|Đã tồn tại| K[Hiển thị lỗi:<br/>ISBN đã tồn tại]
    K --> F
    
    J -->|OK| L[Cập nhật database]
    L --> M[Hiển thị thông báo:<br/>Cập nhật thành công]
    M --> N[Hiển thị lại<br/>chi tiết sách mới]
    N --> End2([Kết thúc])
```

## Flowchart - Xóa sách

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Xem chi tiết sách]
    A --> B{Đã đăng nhập<br/>với vai trò Nhân viên?}
    
    B -->|Không| C[Không hiển thị nút Xóa]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Click nút Xóa]
    D --> E{Kiểm tra sách có<br/>đơn mượn đang hoạt động?}
    
    E -->|Có đơn mượn| F[Hiển thị lỗi:<br/>Không thể xóa sách<br/>đang có đơn mượn hoạt động]
    F --> End2([Kết thúc])
    
    E -->|Không có| G[Hiển thị modal xác nhận:<br/>Bạn có chắc chắn muốn xóa?<br/>Hành động này không thể hoàn tác]
    G --> H{Xác nhận?}
    
    H -->|Hủy| End3([Kết thúc])
    
    H -->|Xác nhận| I[Xóa sách khỏi database]
    I --> J[Hiển thị thông báo:<br/>Xóa sách thành công]
    J --> K[Chuyển hướng tới<br/>Danh sách sách]
    K --> End4([Kết thúc])
```

## Validation Rules (Sửa sách)

| Trường | Quy tắc |
|--------|---------|
| Tên sách | Không được trống, tối đa 100 ký tự |
| Tác giả | Không được trống, tối đa 100 ký tự |
| Năm xuất bản | Năm hợp lệ (1900 - năm hiện tại) |
| ISBN | Định dạng ISBN-10 hoặc ISBN-13 (tùy chọn), không trùng với sách khác |
| Thể loại | Bắt buộc chọn ít nhất 1 thể loại |
| Mô tả | Không được trống, tối đa 255 ký tự |
| Số lượng | Bắt buộc, phải >= số lượng đang mượn |

## Điều kiện xóa sách

| Điều kiện | Mô tả |
|-----------|-------|
| Không có đơn mượn hoạt động | Không có đơn mượn ở trạng thái: Chờ xác nhận, Đang mượn, Quá hạn |
| Xác nhận xóa | Phải xác nhận trong modal trước khi xóa |

## Lưu ý khi sửa số lượng

- Số lượng mới không được nhỏ hơn số lượng đang mượn
- Nếu giảm số lượng: Số lượng có sẵn = Số lượng mới - Số lượng đang mượn
- Nếu tăng số lượng: Số lượng có sẵn tăng tương ứng

## Luồng thay thế

### A1: Sách đang được mượn
- Không cho phép xóa
- Hiển thị danh sách đơn mượn đang hoạt động
- Nhân viên cần xử lý các đơn mượn trước

