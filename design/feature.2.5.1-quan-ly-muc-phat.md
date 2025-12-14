# 2.5.1 Quản Lý Mức Phạt

## Thông tin chung
- **Actor:** Quản lý viên
- **Yêu cầu:** Đăng nhập với vai trò Quản lý viên
- **Mục đích:** Quản lý danh sách các mức phạt áp dụng trong thư viện

## Flowchart - Xem danh sách mức phạt

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Quản lý mức phạt]
    A --> B{Đã đăng nhập<br/>với vai trò Admin?}
    
    B -->|Không| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Lấy danh sách mức phạt<br/>từ database]
    D --> E[Hiển thị bảng mức phạt:<br/>- ID<br/>- Tên mức phạt<br/>- Số tiền<br/>- Loại phạt<br/>- Thao tác]
    E --> End2([Kết thúc])
```

## Flowchart - Thêm mức phạt mới

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Thêm mức phạt]
    A --> B[Hiển thị form thêm mới]
    B --> C[Nhập thông tin:<br/>- Tên mức phạt<br/>- Số tiền<br/>- Loại phạt]
    C --> D[Click Lưu]
    D --> E{Validate dữ liệu}
    
    E -->|Lỗi| F[Hiển thị lỗi validation]
    F --> C
    
    E -->|Hợp lệ| G{Kiểm tra tên<br/>đã tồn tại?}
    
    G -->|Đã tồn tại| H[Hiển thị lỗi:<br/>Tên mức phạt đã tồn tại]
    H --> C
    
    G -->|Chưa tồn tại| I[Thêm mức phạt mới<br/>vào database]
    I --> J[Hiển thị thông báo:<br/>Thêm mức phạt thành công]
    J --> K[Cập nhật danh sách]
    K --> End([Kết thúc])
```

## Flowchart - Sửa mức phạt

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click vào ô cần sửa<br/>trên bảng]
    A --> B[Chuyển sang chế độ<br/>chỉnh sửa inline]
    B --> C[Sửa thông tin]
    C --> D[Nhấn Enter hoặc<br/>click ra ngoài]
    D --> E{Validate dữ liệu}
    
    E -->|Lỗi| F[Hiển thị lỗi validation]
    F --> C
    
    E -->|Hợp lệ| G[Cập nhật database]
    G --> H[Hiển thị thông báo:<br/>Cập nhật thành công]
    H --> End([Kết thúc])
```

## Flowchart - Xóa mức phạt

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Xóa trên<br/>mức phạt cần xóa]
    A --> B{Kiểm tra mức phạt<br/>đang được sử dụng?}
    
    B -->|Đang sử dụng| C[Hiển thị lỗi:<br/>Không thể xóa mức phạt<br/>đang được sử dụng]
    C --> End1([Kết thúc])
    
    B -->|Không sử dụng| D[Hiển thị modal xác nhận:<br/>Bạn có chắc chắn muốn xóa?]
    D --> E{Xác nhận?}
    
    E -->|Hủy| End2([Kết thúc])
    
    E -->|Xác nhận| F[Xóa mức phạt<br/>khỏi database]
    F --> G[Hiển thị thông báo:<br/>Xóa thành công]
    G --> H[Cập nhật danh sách]
    H --> End3([Kết thúc])
```

## Validation Rules

| Trường | Quy tắc |
|--------|---------|
| Tên mức phạt | Không được trống, tối đa 25 ký tự, không trùng lặp |
| Số tiền | Bắt buộc, phải > 0, kiểu số |
| Loại phạt | Bắt buộc chọn (Trả muộn/Hư hỏng/Mất sách) |

## Loại phạt

| Loại | Mô tả | Ví dụ mức phạt |
|------|-------|----------------|
| Trả muộn | Áp dụng khi trả sách quá hạn | 5,000đ/ngày |
| Hư hỏng | Áp dụng khi sách bị hư hỏng | 50,000đ - 200,000đ |
| Mất sách | Áp dụng khi làm mất sách | 100,000đ - 500,000đ |

## Mức phạt mẫu

| Tên | Loại | Số tiền |
|-----|------|---------|
| Trả muộn - Mức 1 | Trả muộn | 5,000đ |
| Trả muộn - Mức 2 | Trả muộn | 10,000đ |
| Hư hỏng nhẹ | Hư hỏng | 50,000đ |
| Hư hỏng nặng | Hư hỏng | 150,000đ |
| Mất sách thường | Mất sách | 200,000đ |
| Mất sách quý | Mất sách | 500,000đ |

## Điều kiện xóa mức phạt
- Mức phạt không được sử dụng trong bất kỳ phiếu phạt nào
- Nếu đang được sử dụng, không cho phép xóa

