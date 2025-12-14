-- =====================================================
-- HỆ THỐNG QUẢN LÝ THƯ VIỆN - DATABASE SCHEMA
-- Supabase PostgreSQL Migration Script
-- =====================================================

-- =====================================================
-- PHẦN 1: ENUM TYPES
-- =====================================================

-- Vai trò người dùng
CREATE TYPE user_role AS ENUM ('reader', 'librarian', 'admin');

-- Trạng thái tài khoản
CREATE TYPE user_status AS ENUM ('pending', 'active', 'disabled');

-- Trạng thái đơn mượn
CREATE TYPE borrowing_status AS ENUM ('pending', 'borrowed', 'returned', 'rejected');

-- Tình trạng sách khi trả
CREATE TYPE book_condition AS ENUM ('normal', 'damaged', 'lost');

-- Trạng thái yêu cầu trả sách
CREATE TYPE return_request_status AS ENUM ('pending', 'approved');

-- Loại phạt
CREATE TYPE fine_type AS ENUM ('late', 'damaged', 'lost');

-- Trạng thái phiếu phạt
CREATE TYPE fine_status AS ENUM ('unpaid', 'pending_confirmation', 'paid', 'rejected');

-- =====================================================
-- PHẦN 2: TABLES (theo thứ tự dependency)
-- =====================================================

-- -----------------------------------------------------
-- 2.1 profiles - Mở rộng thông tin từ auth.users
-- -----------------------------------------------------
CREATE TABLE profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    full_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(255),
    role user_role NOT NULL DEFAULT 'reader',
    status user_status NOT NULL DEFAULT 'pending',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

COMMENT ON TABLE profiles IS 'Thông tin mở rộng của người dùng, liên kết với auth.users';
COMMENT ON COLUMN profiles.role IS 'Vai trò: reader (độc giả), librarian (nhân viên), admin (quản lý)';
COMMENT ON COLUMN profiles.status IS 'Trạng thái: pending (chờ xác nhận), active (kích hoạt), disabled (vô hiệu)';

-- -----------------------------------------------------
-- 2.2 categories - Thể loại sách
-- -----------------------------------------------------
CREATE TABLE categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(50) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    
    CONSTRAINT categories_name_unique UNIQUE (name)
);

COMMENT ON TABLE categories IS 'Danh mục thể loại sách';

-- -----------------------------------------------------
-- 2.3 books - Sách
-- -----------------------------------------------------
CREATE TABLE books (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    publication_year INTEGER,
    isbn VARCHAR(17),
    description TEXT,
    total_quantity INTEGER NOT NULL DEFAULT 0,
    available_quantity INTEGER NOT NULL DEFAULT 0,
    borrowed_quantity INTEGER NOT NULL DEFAULT 0,
    created_by UUID REFERENCES profiles(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    
    CONSTRAINT books_isbn_unique UNIQUE (isbn),
    CONSTRAINT books_publication_year_check CHECK (publication_year >= 1900 AND publication_year <= EXTRACT(YEAR FROM now()) + 1),
    CONSTRAINT books_total_quantity_check CHECK (total_quantity >= 0),
    CONSTRAINT books_available_quantity_check CHECK (available_quantity >= 0),
    CONSTRAINT books_borrowed_quantity_check CHECK (borrowed_quantity >= 0),
    CONSTRAINT books_quantity_sum_check CHECK (available_quantity + borrowed_quantity <= total_quantity)
);

COMMENT ON TABLE books IS 'Thông tin sách trong thư viện';
COMMENT ON COLUMN books.isbn IS 'Mã ISBN-10 hoặc ISBN-13';
COMMENT ON COLUMN books.total_quantity IS 'Tổng số bản sách';
COMMENT ON COLUMN books.available_quantity IS 'Số bản đang có sẵn';
COMMENT ON COLUMN books.borrowed_quantity IS 'Số bản đang được mượn';

-- -----------------------------------------------------
-- 2.4 book_categories - Quan hệ sách-thể loại
-- -----------------------------------------------------
CREATE TABLE book_categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    book_id UUID NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    category_id UUID NOT NULL REFERENCES categories(id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    
    CONSTRAINT book_categories_unique UNIQUE (book_id, category_id)
);

COMMENT ON TABLE book_categories IS 'Quan hệ nhiều-nhiều giữa sách và thể loại';

-- -----------------------------------------------------
-- 2.5 borrowings - Đơn mượn sách
-- -----------------------------------------------------
CREATE TABLE borrowings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE RESTRICT,
    book_id UUID NOT NULL REFERENCES books(id) ON DELETE RESTRICT,
    borrow_duration INTEGER NOT NULL DEFAULT 14,
    requested_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    borrowed_at TIMESTAMPTZ,
    due_date TIMESTAMPTZ,
    returned_at TIMESTAMPTZ,
    status borrowing_status NOT NULL DEFAULT 'pending',
    rejection_reason TEXT,
    return_condition book_condition,
    return_notes TEXT,
    is_extended BOOLEAN NOT NULL DEFAULT false,
    processed_by UUID REFERENCES profiles(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    
    CONSTRAINT borrowings_duration_check CHECK (borrow_duration >= 7 AND borrow_duration <= 30),
    CONSTRAINT borrowings_rejection_reason_check CHECK (
        (status = 'rejected' AND rejection_reason IS NOT NULL) OR 
        (status != 'rejected')
    ),
    CONSTRAINT borrowings_return_condition_check CHECK (
        (status = 'returned' AND return_condition IS NOT NULL) OR
        (status != 'returned')
    ),
    CONSTRAINT borrowings_return_notes_check CHECK (
        (return_condition IN ('damaged', 'lost') AND return_notes IS NOT NULL) OR
        (return_condition = 'normal' OR return_condition IS NULL)
    )
);

COMMENT ON TABLE borrowings IS 'Đơn mượn sách - theo dõi toàn bộ vòng đời mượn/trả';
COMMENT ON COLUMN borrowings.borrow_duration IS 'Thời hạn mượn (ngày): mặc định 14, tối thiểu 7, tối đa 30';
COMMENT ON COLUMN borrowings.is_extended IS 'Đã gia hạn hay chưa (tối đa 1 lần, +7 ngày)';
COMMENT ON COLUMN borrowings.return_condition IS 'Tình trạng sách khi trả: normal, damaged, lost';

-- -----------------------------------------------------
-- 2.6 return_requests - Yêu cầu trả sách
-- -----------------------------------------------------
CREATE TABLE return_requests (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    borrowing_id UUID NOT NULL REFERENCES borrowings(id) ON DELETE CASCADE,
    status return_request_status NOT NULL DEFAULT 'pending',
    requested_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    processed_at TIMESTAMPTZ,
    processed_by UUID REFERENCES profiles(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

COMMENT ON TABLE return_requests IS 'Yêu cầu trả sách từ độc giả, chờ nhân viên xác nhận';

-- -----------------------------------------------------
-- 2.7 fine_levels - Cấu hình mức phạt
-- -----------------------------------------------------
CREATE TABLE fine_levels (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(25) NOT NULL,
    amount INTEGER NOT NULL,
    type fine_type NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    
    CONSTRAINT fine_levels_name_unique UNIQUE (name),
    CONSTRAINT fine_levels_amount_check CHECK (amount > 0)
);

COMMENT ON TABLE fine_levels IS 'Cấu hình các mức phạt do Admin quản lý';
COMMENT ON COLUMN fine_levels.amount IS 'Số tiền phạt (VND)';
COMMENT ON COLUMN fine_levels.type IS 'Loại phạt: late (trả muộn), damaged (hư hỏng), lost (mất)';

-- -----------------------------------------------------
-- 2.8 fines - Phiếu phạt
-- -----------------------------------------------------
CREATE TABLE fines (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    borrowing_id UUID NOT NULL REFERENCES borrowings(id) ON DELETE RESTRICT,
    user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE RESTRICT,
    fine_level_id UUID NOT NULL REFERENCES fine_levels(id) ON DELETE RESTRICT,
    amount INTEGER NOT NULL,
    type fine_type NOT NULL,
    notes TEXT,
    status fine_status NOT NULL DEFAULT 'unpaid',
    payment_date TIMESTAMPTZ,
    confirmed_at TIMESTAMPTZ,
    confirmed_by UUID REFERENCES profiles(id) ON DELETE SET NULL,
    rejection_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    
    CONSTRAINT fines_amount_check CHECK (amount > 0),
    CONSTRAINT fines_rejection_reason_check CHECK (
        (status = 'rejected' AND rejection_reason IS NOT NULL) OR
        (status != 'rejected')
    )
);

COMMENT ON TABLE fines IS 'Phiếu phạt khi trả sách muộn, hư hỏng, hoặc mất';

-- =====================================================
-- PHẦN 3: INDEXES
-- =====================================================

-- profiles indexes
CREATE INDEX idx_profiles_role ON profiles(role);
CREATE INDEX idx_profiles_status ON profiles(status);
CREATE INDEX idx_profiles_full_name ON profiles(full_name);

-- categories indexes (unique already created via constraint)

-- books indexes
CREATE INDEX idx_books_title ON books(title);
CREATE INDEX idx_books_author ON books(author);
CREATE INDEX idx_books_created_by ON books(created_by);
CREATE INDEX idx_books_publication_year ON books(publication_year);

-- book_categories indexes
CREATE INDEX idx_book_categories_book_id ON book_categories(book_id);
CREATE INDEX idx_book_categories_category_id ON book_categories(category_id);

-- borrowings indexes
CREATE INDEX idx_borrowings_user_id ON borrowings(user_id);
CREATE INDEX idx_borrowings_book_id ON borrowings(book_id);
CREATE INDEX idx_borrowings_status ON borrowings(status);
CREATE INDEX idx_borrowings_due_date ON borrowings(due_date);
CREATE INDEX idx_borrowings_processed_by ON borrowings(processed_by);
-- Composite index cho kiểm tra điều kiện mượn sách
CREATE INDEX idx_borrowings_user_book_status ON borrowings(user_id, book_id, status);

-- return_requests indexes
CREATE INDEX idx_return_requests_borrowing_id ON return_requests(borrowing_id);
CREATE INDEX idx_return_requests_status ON return_requests(status);

-- fine_levels indexes
CREATE INDEX idx_fine_levels_type ON fine_levels(type);

-- fines indexes
CREATE INDEX idx_fines_user_id ON fines(user_id);
CREATE INDEX idx_fines_borrowing_id ON fines(borrowing_id);
CREATE INDEX idx_fines_status ON fines(status);
CREATE INDEX idx_fines_fine_level_id ON fines(fine_level_id);

-- =====================================================
-- PHẦN 4: FUNCTIONS & TRIGGERS
-- =====================================================

-- -----------------------------------------------------
-- 4.1 Trigger: Auto-update updated_at
-- -----------------------------------------------------
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply trigger to all tables with updated_at
CREATE TRIGGER trigger_profiles_updated_at
    BEFORE UPDATE ON profiles
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER trigger_categories_updated_at
    BEFORE UPDATE ON categories
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER trigger_books_updated_at
    BEFORE UPDATE ON books
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER trigger_borrowings_updated_at
    BEFORE UPDATE ON borrowings
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER trigger_fine_levels_updated_at
    BEFORE UPDATE ON fine_levels
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER trigger_fines_updated_at
    BEFORE UPDATE ON fines
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- -----------------------------------------------------
-- 4.2 Function: Create profile when user signs up
-- -----------------------------------------------------
CREATE OR REPLACE FUNCTION handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.profiles (id, full_name, role, status)
    VALUES (
        NEW.id,
        COALESCE(NEW.raw_user_meta_data->>'full_name', 'User'),
        'reader',
        'pending'
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger on auth.users insert
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW
    EXECUTE FUNCTION handle_new_user();

-- -----------------------------------------------------
-- 4.3 Function: Check borrowing conditions
-- -----------------------------------------------------
CREATE OR REPLACE FUNCTION check_borrowing_conditions(p_user_id UUID, p_book_id UUID)
RETURNS TABLE (
    can_borrow BOOLEAN,
    error_message TEXT
) AS $$
DECLARE
    v_active_borrows INTEGER;
    v_unpaid_fines INTEGER;
    v_available_quantity INTEGER;
    v_already_borrowed INTEGER;
BEGIN
    -- Check active borrows count (max 5)
    SELECT COUNT(*) INTO v_active_borrows
    FROM borrowings
    WHERE user_id = p_user_id AND status IN ('pending', 'borrowed');
    
    IF v_active_borrows >= 5 THEN
        RETURN QUERY SELECT false, 'Bạn đã mượn tối đa 5 cuốn sách';
        RETURN;
    END IF;
    
    -- Check unpaid fines
    SELECT COUNT(*) INTO v_unpaid_fines
    FROM fines
    WHERE user_id = p_user_id AND status = 'unpaid';
    
    IF v_unpaid_fines > 0 THEN
        RETURN QUERY SELECT false, 'Bạn có khoản phạt chưa thanh toán';
        RETURN;
    END IF;
    
    -- Check book availability
    SELECT available_quantity INTO v_available_quantity
    FROM books
    WHERE id = p_book_id;
    
    IF v_available_quantity <= 0 THEN
        RETURN QUERY SELECT false, 'Sách đã hết';
        RETURN;
    END IF;
    
    -- Check if already borrowing this book
    SELECT COUNT(*) INTO v_already_borrowed
    FROM borrowings
    WHERE user_id = p_user_id 
      AND book_id = p_book_id 
      AND status IN ('pending', 'borrowed');
    
    IF v_already_borrowed > 0 THEN
        RETURN QUERY SELECT false, 'Bạn đang mượn sách này';
        RETURN;
    END IF;
    
    RETURN QUERY SELECT true, NULL::TEXT;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- PHẦN 5: ROW LEVEL SECURITY (RLS)
-- =====================================================

-- Enable RLS on all tables
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE books ENABLE ROW LEVEL SECURITY;
ALTER TABLE book_categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE borrowings ENABLE ROW LEVEL SECURITY;
ALTER TABLE return_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE fine_levels ENABLE ROW LEVEL SECURITY;
ALTER TABLE fines ENABLE ROW LEVEL SECURITY;

-- -----------------------------------------------------
-- 5.1 profiles policies
-- -----------------------------------------------------
-- Everyone can view profiles (for displaying names)
CREATE POLICY "profiles_select_all" ON profiles
    FOR SELECT
    USING (true);

-- Users can update their own profile
CREATE POLICY "profiles_update_own" ON profiles
    FOR UPDATE
    USING (auth.uid() = id)
    WITH CHECK (auth.uid() = id);

-- Admins can update any profile (role, status)
CREATE POLICY "profiles_update_admin" ON profiles
    FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role = 'admin'
        )
    );

-- Profile is created by trigger, no insert policy needed for users

-- -----------------------------------------------------
-- 5.2 categories policies
-- -----------------------------------------------------
-- Everyone can view categories
CREATE POLICY "categories_select_all" ON categories
    FOR SELECT
    USING (true);

-- Only librarians and admins can insert/update/delete
CREATE POLICY "categories_insert_staff" ON categories
    FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

CREATE POLICY "categories_update_staff" ON categories
    FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

CREATE POLICY "categories_delete_staff" ON categories
    FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- -----------------------------------------------------
-- 5.3 books policies
-- -----------------------------------------------------
-- Everyone can view books
CREATE POLICY "books_select_all" ON books
    FOR SELECT
    USING (true);

-- Only librarians and admins can insert/update/delete
CREATE POLICY "books_insert_staff" ON books
    FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

CREATE POLICY "books_update_staff" ON books
    FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

CREATE POLICY "books_delete_staff" ON books
    FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- -----------------------------------------------------
-- 5.4 book_categories policies
-- -----------------------------------------------------
-- Everyone can view
CREATE POLICY "book_categories_select_all" ON book_categories
    FOR SELECT
    USING (true);

-- Only staff can modify
CREATE POLICY "book_categories_insert_staff" ON book_categories
    FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

CREATE POLICY "book_categories_delete_staff" ON book_categories
    FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- -----------------------------------------------------
-- 5.5 borrowings policies
-- -----------------------------------------------------
-- Users can view their own borrowings
CREATE POLICY "borrowings_select_own" ON borrowings
    FOR SELECT
    USING (auth.uid() = user_id);

-- Staff can view all borrowings
CREATE POLICY "borrowings_select_staff" ON borrowings
    FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- Readers can insert borrowings (create borrow request)
CREATE POLICY "borrowings_insert_reader" ON borrowings
    FOR INSERT
    WITH CHECK (
        auth.uid() = user_id AND
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role = 'reader' AND status = 'active'
        )
    );

-- Staff can update borrowings (approve/reject, confirm return)
CREATE POLICY "borrowings_update_staff" ON borrowings
    FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- Users can update their own borrowings (for extend)
CREATE POLICY "borrowings_update_own" ON borrowings
    FOR UPDATE
    USING (auth.uid() = user_id AND status = 'borrowed')
    WITH CHECK (auth.uid() = user_id);

-- -----------------------------------------------------
-- 5.6 return_requests policies
-- -----------------------------------------------------
-- Users can view their own return requests
CREATE POLICY "return_requests_select_own" ON return_requests
    FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM borrowings 
            WHERE borrowings.id = return_requests.borrowing_id 
              AND borrowings.user_id = auth.uid()
        )
    );

-- Staff can view all return requests
CREATE POLICY "return_requests_select_staff" ON return_requests
    FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- Users can insert return requests for their borrowings
CREATE POLICY "return_requests_insert_own" ON return_requests
    FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM borrowings 
            WHERE borrowings.id = return_requests.borrowing_id 
              AND borrowings.user_id = auth.uid()
              AND borrowings.status = 'borrowed'
        )
    );

-- Staff can update return requests (approve)
CREATE POLICY "return_requests_update_staff" ON return_requests
    FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- -----------------------------------------------------
-- 5.7 fine_levels policies
-- -----------------------------------------------------
-- Everyone can view fine levels
CREATE POLICY "fine_levels_select_all" ON fine_levels
    FOR SELECT
    USING (true);

-- Only admins can manage fine levels
CREATE POLICY "fine_levels_insert_admin" ON fine_levels
    FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role = 'admin'
        )
    );

CREATE POLICY "fine_levels_update_admin" ON fine_levels
    FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role = 'admin'
        )
    );

CREATE POLICY "fine_levels_delete_admin" ON fine_levels
    FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role = 'admin'
        )
    );

-- -----------------------------------------------------
-- 5.8 fines policies
-- -----------------------------------------------------
-- Users can view their own fines
CREATE POLICY "fines_select_own" ON fines
    FOR SELECT
    USING (auth.uid() = user_id);

-- Staff can view all fines
CREATE POLICY "fines_select_staff" ON fines
    FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- Staff can insert fines
CREATE POLICY "fines_insert_staff" ON fines
    FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- Users can update their own fines (mark as pending_confirmation)
CREATE POLICY "fines_update_own" ON fines
    FOR UPDATE
    USING (auth.uid() = user_id AND status = 'unpaid')
    WITH CHECK (auth.uid() = user_id);

-- Staff can update fines (confirm/reject payment)
CREATE POLICY "fines_update_staff" ON fines
    FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM profiles 
            WHERE id = auth.uid() AND role IN ('librarian', 'admin')
        )
    );

-- =====================================================
-- PHẦN 6: SEED DATA (Optional - Fine levels mẫu)
-- =====================================================
-- Bỏ comment để chạy seed data

/*
INSERT INTO fine_levels (name, amount, type) VALUES
    ('Trả muộn - Mức 1', 5000, 'late'),
    ('Trả muộn - Mức 2', 10000, 'late'),
    ('Hư hỏng nhẹ', 50000, 'damaged'),
    ('Hư hỏng nặng', 150000, 'damaged'),
    ('Mất sách thường', 200000, 'lost'),
    ('Mất sách quý', 500000, 'lost');
*/

