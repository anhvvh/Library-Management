# Database Schema - Hệ Thống Quản Lý Thư Viện

## Entity-Relationship Diagram

```mermaid
erDiagram
    %% Supabase Auth (managed by Supabase)
    auth_users {
        uuid id PK
        varchar email
        timestamp created_at
    }

    %% User profiles (extends auth.users)
    profiles {
        uuid id PK,FK
        varchar full_name
        varchar phone
        varchar address
        user_role role
        user_status status
        timestamp created_at
        timestamp updated_at
    }

    %% Book categories
    categories {
        uuid id PK
        varchar name
        timestamp created_at
        timestamp updated_at
    }

    %% Books
    books {
        uuid id PK
        varchar title
        varchar author
        integer publication_year
        varchar isbn
        text description
        integer total_quantity
        integer available_quantity
        integer borrowed_quantity
        uuid created_by FK
        timestamp created_at
        timestamp updated_at
    }

    %% Book-Category relationship (many-to-many)
    book_categories {
        uuid id PK
        uuid book_id FK
        uuid category_id FK
        timestamp created_at
    }

    %% Borrowing records
    borrowings {
        uuid id PK
        uuid user_id FK
        uuid book_id FK
        integer borrow_duration
        timestamp requested_at
        timestamp borrowed_at
        timestamp due_date
        timestamp returned_at
        borrowing_status status
        text rejection_reason
        book_condition return_condition
        text return_notes
        boolean is_extended
        uuid processed_by FK
        timestamp created_at
        timestamp updated_at
    }

    %% Return requests
    return_requests {
        uuid id PK
        uuid borrowing_id FK
        return_request_status status
        timestamp requested_at
        timestamp processed_at
        uuid processed_by FK
        timestamp created_at
    }

    %% Fine levels configuration
    fine_levels {
        uuid id PK
        varchar name
        integer amount
        fine_type type
        timestamp created_at
        timestamp updated_at
    }

    %% Fines
    fines {
        uuid id PK
        uuid borrowing_id FK
        uuid user_id FK
        uuid fine_level_id FK
        integer amount
        fine_type type
        text notes
        fine_status status
        timestamp payment_date
        timestamp confirmed_at
        uuid confirmed_by FK
        text rejection_reason
        timestamp created_at
        timestamp updated_at
    }

    %% Relationships
    auth_users ||--o| profiles : "has"
    profiles ||--o{ books : "creates"
    profiles ||--o{ borrowings : "borrows"
    profiles ||--o{ borrowings : "processes"
    profiles ||--o{ fines : "owes"
    profiles ||--o{ fines : "confirms"
    profiles ||--o{ return_requests : "processes"
    
    categories ||--o{ book_categories : "has"
    books ||--o{ book_categories : "belongs to"
    books ||--o{ borrowings : "is borrowed"
    
    borrowings ||--o{ return_requests : "has"
    borrowings ||--o{ fines : "generates"
    
    fine_levels ||--o{ fines : "applies"
```

## Mô tả các bảng

### 1. profiles
Mở rộng thông tin từ `auth.users` của Supabase. Lưu trữ thông tin cá nhân và vai trò người dùng.

**Indexes:**
- `idx_profiles_role` - Tìm kiếm theo vai trò
- `idx_profiles_status` - Lọc theo trạng thái

### 2. categories
Thể loại sách. Một sách có thể thuộc nhiều thể loại.

**Indexes:**
- `idx_categories_name` (UNIQUE) - Tên thể loại không trùng lặp

### 3. books
Thông tin sách trong thư viện.

**Indexes:**
- `idx_books_isbn` (UNIQUE) - ISBN không trùng lặp
- `idx_books_title` - Tìm kiếm theo tên sách
- `idx_books_author` - Tìm kiếm theo tác giả
- `idx_books_created_by` - FK index

### 4. book_categories
Bảng trung gian cho quan hệ nhiều-nhiều giữa books và categories.

**Indexes:**
- `idx_book_categories_book_id` - FK index
- `idx_book_categories_category_id` - FK index
- Unique constraint: (book_id, category_id)

### 5. borrowings
Đơn mượn sách. Theo dõi toàn bộ vòng đời từ yêu cầu đến trả sách.

**Indexes:**
- `idx_borrowings_user_id` - FK index + tìm lịch sử theo user
- `idx_borrowings_book_id` - FK index
- `idx_borrowings_status` - Lọc theo trạng thái
- `idx_borrowings_due_date` - Kiểm tra sách quá hạn
- Composite: `idx_borrowings_user_book_status` - Kiểm tra điều kiện mượn

### 6. return_requests
Yêu cầu trả sách từ độc giả, chờ nhân viên xác nhận.

**Indexes:**
- `idx_return_requests_borrowing_id` - FK index
- `idx_return_requests_status` - Lọc theo trạng thái

### 7. fine_levels
Cấu hình các mức phạt do Admin quản lý.

**Indexes:**
- `idx_fine_levels_name` (UNIQUE) - Tên mức phạt không trùng
- `idx_fine_levels_type` - Lọc theo loại phạt

### 8. fines
Phiếu phạt được tạo khi trả sách muộn/hư hỏng/mất.

**Indexes:**
- `idx_fines_user_id` - FK index + tìm phiếu phạt theo user
- `idx_fines_borrowing_id` - FK index
- `idx_fines_status` - Lọc theo trạng thái thanh toán

## Enums

```sql
-- Vai trò người dùng
CREATE TYPE user_role AS ENUM ('reader', 'librarian', 'admin');

-- Trạng thái tài khoản
CREATE TYPE user_status AS ENUM ('pending', 'active', 'disabled');

-- Trạng thái đơn mượn
CREATE TYPE borrowing_status AS ENUM ('pending', 'borrowed', 'returned', 'rejected');

-- Tình trạng sách khi trả
CREATE TYPE book_condition AS ENUM ('normal', 'damaged', 'lost');

-- Trạng thái yêu cầu trả
CREATE TYPE return_request_status AS ENUM ('pending', 'approved');

-- Loại phạt
CREATE TYPE fine_type AS ENUM ('late', 'damaged', 'lost');

-- Trạng thái phiếu phạt
CREATE TYPE fine_status AS ENUM ('unpaid', 'pending_confirmation', 'paid', 'rejected');
```

