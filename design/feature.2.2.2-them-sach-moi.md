# 2.2.2 Thêm Sách Mới

## Thông tin chung
- **Actor:** Nhân viên thư viện
- **Yêu cầu:** Đăng nhập với vai trò Nhân viên thư viện
- **Mục đích:** Thêm sách mới vào kho sách của thư viện

## Flowchart

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click Thêm Sách Mới]
    A --> B{Đã đăng nhập<br/>với vai trò Nhân viên?}
    
    B -->|Không| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Có| D[Hiển thị form thêm sách]
    D --> E[Lấy danh sách thể loại<br/>từ database]
    E --> F[Nhập thông tin sách:<br/>- Tên sách<br/>- Tác giả<br/>- Năm xuất bản<br/>- ISBN<br/>- Thể loại<br/>- Mô tả<br/>- Số lượng]
    F --> G[Click Thêm sách]
    G --> H{Validate dữ liệu}
    
    H -->|Lỗi| I[Hiển thị lỗi validation]
    I --> F
    
    H -->|Hợp lệ| J{Kiểm tra ISBN<br/>đã tồn tại?}
    
    J -->|Đã tồn tại| K[Hiển thị lỗi:<br/>ISBN đã tồn tại trong hệ thống]
    K --> F
    
    J -->|Chưa tồn tại| L[Lưu sách vào database<br/>Trạng thái: Có sẵn]
    L --> M[Hiển thị thông báo:<br/>Thêm sách thành công]
    M --> N{Thêm sách khác?}
    
    N -->|Có| O[Reset form]
    O --> F
    
    N -->|Không| P[Chuyển tới<br/>Chi tiết sách vừa thêm]
    P --> End2([Kết thúc])
```

## Validation Rules

| Trường | Quy tắc |
|--------|---------|
| Tên sách | Không được trống, tối đa 100 ký tự |
| Tác giả | Không được trống, tối đa 100 ký tự |
| Năm xuất bản | Năm hợp lệ (1900 - năm hiện tại) |
| ISBN | Định dạng ISBN-10 hoặc ISBN-13 (tùy chọn), không trùng lặp |
| Thể loại | Bắt buộc chọn ít nhất 1 thể loại |
| Mô tả | Không được trống, tối đa 255 ký tự |
| Số lượng | Bắt buộc, phải > 0, kiểu số nguyên |

## Dữ liệu được lưu

| Trường | Giá trị |
|--------|---------|
| Trạng thái | Có sẵn |
| Số lượng có sẵn | = Số lượng nhập |
| Số lượng đang mượn | 0 |
| Ngày tạo | Ngày hiện tại |
| Người tạo | ID nhân viên đang đăng nhập |

## Luồng thay thế

### A1: ISBN trùng lặp
- Kiểm tra ISBN trong database
- Nếu trùng, hiển thị lỗi và link tới sách đã tồn tại
- Nhân viên có thể cập nhật số lượng sách hiện có thay vì thêm mới

### A2: Không có thể loại sách
- Nếu chưa có thể loại nào, hiển thị link tới trang Quản lý thể loại
- Nhân viên cần tạo thể loại trước khi thêm sách

