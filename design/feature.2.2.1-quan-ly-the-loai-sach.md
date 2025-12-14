# 2.2.1 Quản Lý Thể Loại Sách

## Thông tin chung
- **Actor:** Nhân viên thư viện
- **Yêu cầu:** Đăng nhập với vai trò Nhân viên thư viện
- **Mục đích:** Quản lý danh sách thể loại sách (thêm, sửa, xóa)

## Flowchart - Xem danh sách thể loại

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Quản lý thể loại sách]
    A --> B{Đã đăng nhập<br/>với vai trò Nhân viên?}
    
    B -->|Không| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Lấy danh sách thể loại<br/>từ database]
    D --> E[Hiển thị bảng thể loại:<br/>- ID<br/>- Tên thể loại<br/>- Số lượng sách<br/>- Thao tác]
    E --> End2([Kết thúc])
```

## Flowchart - Thêm thể loại mới

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Thêm thể loại sách]
    A --> B[Hiển thị form thêm mới]
    B --> C[Nhập tên thể loại]
    C --> D[Click Lưu]
    D --> E{Validate dữ liệu}
    
    E -->|Lỗi| F[Hiển thị lỗi validation]
    F --> C
    
    E -->|Hợp lệ| G{Kiểm tra tên<br/>đã tồn tại?}
    
    G -->|Đã tồn tại| H[Hiển thị lỗi:<br/>Thể loại đã tồn tại]
    H --> C
    
    G -->|Chưa tồn tại| I[Thêm thể loại mới<br/>vào database]
    I --> J[Hiển thị thông báo:<br/>Thêm thành công]
    J --> K[Cập nhật danh sách]
    K --> End([Kết thúc])
```

## Flowchart - Sửa thể loại

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click vào ô tên thể loại<br/>trên bảng]
    A --> B[Chuyển sang chế độ<br/>chỉnh sửa inline]
    B --> C[Sửa tên thể loại]
    C --> D[Nhấn Enter hoặc<br/>click ra ngoài]
    D --> E{Validate dữ liệu}
    
    E -->|Lỗi| F[Hiển thị lỗi validation]
    F --> C
    
    E -->|Hợp lệ| G{Kiểm tra tên<br/>đã tồn tại?}
    
    G -->|Đã tồn tại| H[Hiển thị lỗi:<br/>Thể loại đã tồn tại]
    H --> C
    
    G -->|Chưa tồn tại| I[Cập nhật database]
    I --> J[Hiển thị thông báo:<br/>Cập nhật thành công]
    J --> End([Kết thúc])
```

## Flowchart - Xóa thể loại

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Xóa trên<br/>thể loại cần xóa]
    A --> B{Kiểm tra có sách<br/>thuộc thể loại này?}
    
    B -->|Có sách| C[Hiển thị lỗi:<br/>Không thể xóa thể loại<br/>đang có sách]
    C --> End1([Kết thúc])
    
    B -->|Không có sách| D[Hiển thị modal xác nhận:<br/>Bạn có chắc chắn muốn xóa?]
    D --> E{Xác nhận?}
    
    E -->|Hủy| End2([Kết thúc])
    
    E -->|Xác nhận| F[Xóa thể loại<br/>khỏi database]
    F --> G[Hiển thị thông báo:<br/>Xóa thành công]
    G --> H[Cập nhật danh sách]
    H --> End3([Kết thúc])
```

## Validation Rules

| Trường | Quy tắc |
|--------|---------|
| Tên thể loại | Không được trống, tối đa 50 ký tự, không trùng lặp |

## Điều kiện xóa
- Chỉ được xóa thể loại khi không có sách nào thuộc thể loại đó
- Phải xác nhận trước khi xóa

