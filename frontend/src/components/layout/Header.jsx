import { Link, useLocation } from 'react-router-dom';

export function Header() {
  const location = useLocation();

  const isActive = (path) => location.pathname === path;

  return (
    <header className="bg-primary text-white shadow-lg sticky top-0 z-50">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-center justify-between h-16">
          {/* Logo */}
          <Link to="/" className="flex items-center gap-3 group">
            <div className="w-10 h-10 bg-accent rounded-lg flex items-center justify-center shadow-md group-hover:scale-105 transition-transform">
              <svg
                className="w-6 h-6 text-primary-dark"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"
                />
              </svg>
            </div>
            <span className="font-display text-xl font-semibold tracking-wide">
              Thư Viện
            </span>
          </Link>

          {/* Navigation */}
          <nav className="hidden md:flex items-center gap-8">
            <Link
              to="/sach"
              className={`text-sm font-medium transition-colors hover:text-accent ${
                isActive('/sach') ? 'text-accent' : 'text-white/90'
              }`}
            >
              Danh sách sách
            </Link>
          </nav>

          {/* Auth Buttons */}
          <div className="flex items-center gap-4">
            <Link
              to="/dang-nhap"
              className="text-sm font-medium text-white/90 hover:text-accent transition-colors"
            >
              Đăng nhập
            </Link>
            <Link
              to="/dang-ky"
              className="btn btn-accent text-sm px-4 py-2"
            >
              Đăng ký
            </Link>
          </div>
        </div>
      </div>
    </header>
  );
}

export default Header;

