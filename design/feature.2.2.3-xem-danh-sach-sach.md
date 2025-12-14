# 2.2.3 Xem Danh Sách Sách

## Thông tin chung
- **Actor:** Tất cả người dùng (không cần đăng nhập)
- **Yêu cầu:** Không có
- **Mục đích:** Tìm kiếm và xem danh sách sách trong thư viện

## Flowchart - Xem danh sách

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Danh sách sách]
    A --> B[Lấy danh sách sách<br/>từ database]
    B --> C[Hiển thị danh sách sách:<br/>- Tên sách<br/>- Tác giả<br/>- Năm xuất bản<br/>- Thể loại<br/>- Số lượng có sẵn<br/>- Số lượng đang mượn]
    C --> D[Hiển thị phân trang<br/>10 sách/trang]
    D --> End([Kết thúc])
```

## Flowchart - Tìm kiếm và lọc

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Người dùng thao tác<br/>tìm kiếm/lọc/sắp xếp]
    A --> B{Loại thao tác?}
    
    B -->|Tìm kiếm| C[Nhập từ khóa<br/>tên sách hoặc tác giả]
    C --> D[Gửi request tìm kiếm]
    
    B -->|Lọc thể loại| E[Chọn thể loại<br/>từ dropdown]
    E --> D
    
    B -->|Sắp xếp| F{Chọn kiểu sắp xếp}
    F -->|Tên A-Z| G[Sắp xếp theo tên]
    F -->|Năm mới nhất| H[Sắp xếp theo năm xuất bản]
    F -->|Phổ biến nhất| I[Sắp xếp theo lượt mượn]
    G --> D
    H --> D
    I --> D
    
    B -->|Chuyển trang| J[Click số trang<br/>hoặc Previous/Next]
    J --> D
    
    D --> K[Query database<br/>với các điều kiện]
    K --> L{Có kết quả?}
    
    L -->|Có| M[Hiển thị danh sách<br/>kết quả tìm kiếm]
    M --> End1([Kết thúc])
    
    L -->|Không| N[Hiển thị thông báo:<br/>Không tìm thấy sách phù hợp]
    N --> End2([Kết thúc])
```

## Flowchart - Click xem chi tiết

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Click vào tên sách<br/>hoặc nút Xem chi tiết]
    A --> B[Chuyển hướng tới<br/>trang Chi tiết sách]
    B --> End([Kết thúc])
```

## Thông tin hiển thị

| Cột | Mô tả |
|-----|-------|
| Tên sách | Tên đầy đủ của sách |
| Tác giả | Tên tác giả |
| Năm xuất bản | Năm sách được xuất bản |
| Thể loại | Thể loại sách |
| Số lượng có sẵn | Số bản sách còn trong thư viện |
| Số lượng đang mượn | Số bản sách đang được mượn |

## Tính năng tìm kiếm & lọc

| Tính năng | Mô tả |
|-----------|-------|
| Tìm kiếm | Theo tên sách hoặc tác giả (tìm kiếm gần đúng) |
| Lọc thể loại | Dropdown chọn thể loại |
| Sắp xếp | Tên (A-Z), Năm xuất bản (Mới nhất), Lượt mượn (Phổ biến nhất) |
| Phân trang | 10 sách/trang |

## Trạng thái hiển thị số lượng

| Trạng thái | Hiển thị |
|------------|----------|
| Còn sách | Số lượng có sẵn (màu xanh) |
| Hết sách | "Hết sách" (màu đỏ) |

