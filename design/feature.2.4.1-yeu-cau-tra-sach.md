# 2.4.1 Yêu Cầu Trả Sách

## Thông tin chung
- **Actor:** Độc giả
- **Yêu cầu:** Đăng nhập với vai trò Độc giả
- **Mục đích:** Tạo yêu cầu trả sách để nhân viên xác nhận

## Flowchart

```mermaid
flowchart TD
    Start([Bắt đầu]) --> A[Truy cập trang<br/>Lịch sử mượn sách]
    A --> B{Đã đăng nhập?}
    
    B -->|Chưa| C[Chuyển hướng tới<br/>trang Đăng nhập]
    C --> End1([Kết thúc])
    
    B -->|Rồi| D[Xem danh sách<br/>sách đang mượn]
    D --> E[Click Xin trả sách<br/>trên sách muốn trả]
    E --> F{Kiểm tra đã có<br/>yêu cầu trả đang chờ?}
    
    F -->|Đã có yêu cầu| G[Hiển thị thông báo:<br/>Bạn đã tạo yêu cầu trả<br/>cho sách này. Vui lòng chờ<br/>nhân viên xác nhận]
    G --> End2([Kết thúc])
    
    F -->|Chưa có| H[Hiển thị modal xác nhận:<br/>Bạn muốn trả sách này?<br/>Vui lòng mang sách đến thư viện<br/>để nhân viên xác nhận]
    H --> I{Xác nhận?}
    
    I -->|Hủy| End3([Kết thúc])
    
    I -->|Xác nhận| J[Tạo yêu cầu trả sách<br/>Trạng thái: Chờ xác nhận]
    J --> K[Hiển thị thông báo:<br/>Yêu cầu trả sách thành công.<br/>Vui lòng mang sách đến thư viện]
    K --> L[Cập nhật giao diện:<br/>Hiển thị trạng thái Chờ xác nhận trả]
    L --> End4([Kết thúc])
```

## Điều kiện tạo yêu cầu trả

| Điều kiện | Mô tả |
|-----------|-------|
| Đơn mượn đang hoạt động | Trạng thái: Đang mượn hoặc Quá hạn |
| Chưa có yêu cầu trả | Không có yêu cầu trả ở trạng thái Chờ xác nhận cho đơn này |

## Trạng thái sau tạo yêu cầu

| Trường | Giá trị |
|--------|---------|
| Yêu cầu trả - Trạng thái | Chờ xác nhận |
| Yêu cầu trả - Ngày tạo | Ngày hiện tại |
| Đơn mượn - Trạng thái | Không đổi (vẫn Đang mượn/Quá hạn) |

## Lưu ý quan trọng

1. **Độc giả cần mang sách đến thư viện** để nhân viên kiểm tra và xác nhận
2. **Một đơn mượn chỉ có thể tạo một yêu cầu trả** ở trạng thái "Chờ xác nhận" tại một thời điểm
3. **Trạng thái đơn mượn không đổi** cho đến khi nhân viên xác nhận trả

## Hiển thị trên giao diện

### Trước khi tạo yêu cầu
- Nút "Xin trả sách" hiển thị

### Sau khi tạo yêu cầu
- Nút "Xin trả sách" ẩn
- Hiển thị badge "Chờ xác nhận trả"
- Hiển thị thông báo: "Vui lòng mang sách đến thư viện"

## Luồng thay thế

### A1: Đã có yêu cầu trả đang chờ
- Không cho phép tạo yêu cầu mới
- Hiển thị thông báo yêu cầu đang chờ xử lý
- Hiển thị ngày tạo yêu cầu

