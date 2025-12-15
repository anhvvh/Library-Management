import { Link } from 'react-router-dom';

export function LandingPage() {
  return (
    <div className="pattern-bg">
      {/* Hero Section */}
      <section className="relative overflow-hidden">
        {/* Decorative background */}
        <div className="absolute inset-0 bg-gradient-to-br from-primary/5 via-transparent to-accent/10" />
        
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-20 md:py-32 relative">
          <div className="grid md:grid-cols-2 gap-12 items-center">
            {/* Content */}
            <div className="animate-fade-in-up">
              <div className="inline-flex items-center gap-2 text-accent mb-6">
                <span className="w-8 h-px bg-accent" />
                <span className="text-sm font-medium tracking-wider uppercase">
                  Chào mừng đến với
                </span>
              </div>
              
              <h1 className="font-display text-5xl md:text-6xl lg:text-7xl font-bold text-primary leading-tight mb-6">
                Thư Viện
                <span className="block text-accent">Tri Thức</span>
              </h1>
              
              <p className="text-lg md:text-xl text-muted leading-relaxed mb-8 max-w-lg">
                Khám phá kho tàng sách phong phú và đa dạng. Mượn sách dễ dàng, 
                quản lý tiện lợi, trải nghiệm đọc sách tuyệt vời.
              </p>
              
              <div className="flex flex-wrap gap-4">
                <Link to="/sach" className="btn btn-primary text-lg">
                  <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253" />
                  </svg>
                  Khám phá sách
                </Link>
                <Link to="/dang-ky" className="btn btn-outline text-lg">
                  Đăng ký ngay
                </Link>
              </div>
            </div>

            {/* Illustration */}
            <div className="relative animate-fade-in-up animation-delay-200">
              <div className="relative z-10">
                {/* Book stack illustration */}
                <div className="relative w-full aspect-square max-w-md mx-auto">
                  {/* Background circle */}
                  <div className="absolute inset-8 bg-accent/20 rounded-full" />
                  
                  {/* Books */}
                  <div className="absolute inset-0 flex items-center justify-center">
                    <div className="relative">
                      {/* Book 1 */}
                      <div className="w-32 h-44 bg-primary rounded-r-lg shadow-2xl transform -rotate-6 absolute -left-4">
                        <div className="absolute left-2 inset-y-4 w-1 bg-accent/30 rounded" />
                        <div className="absolute right-4 top-6 w-16 h-2 bg-white/20 rounded" />
                        <div className="absolute right-4 top-10 w-12 h-2 bg-white/10 rounded" />
                      </div>
                      
                      {/* Book 2 */}
                      <div className="w-32 h-44 bg-accent rounded-r-lg shadow-2xl transform rotate-3 relative z-10">
                        <div className="absolute left-2 inset-y-4 w-1 bg-primary/30 rounded" />
                        <div className="absolute right-4 top-6 w-16 h-2 bg-primary/20 rounded" />
                        <div className="absolute right-4 top-10 w-12 h-2 bg-primary/10 rounded" />
                      </div>
                      
                      {/* Book 3 */}
                      <div className="w-32 h-44 bg-primary-light rounded-r-lg shadow-xl transform rotate-12 absolute -right-8 -top-4">
                        <div className="absolute left-2 inset-y-4 w-1 bg-white/20 rounded" />
                        <div className="absolute right-4 top-6 w-16 h-2 bg-white/20 rounded" />
                        <div className="absolute right-4 top-10 w-12 h-2 bg-white/10 rounded" />
                      </div>
                    </div>
                  </div>

                  {/* Floating elements */}
                  <div className="absolute top-4 right-8 w-8 h-8 bg-accent/40 rounded-full animate-bounce" style={{ animationDelay: '0s' }} />
                  <div className="absolute bottom-12 left-4 w-6 h-6 bg-primary/30 rounded-full animate-bounce" style={{ animationDelay: '0.5s' }} />
                  <div className="absolute top-1/3 -right-2 w-4 h-4 bg-accent rounded-full animate-bounce" style={{ animationDelay: '1s' }} />
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Features Section */}
      <section className="py-20 bg-white">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="text-center mb-16">
            <h2 className="font-display text-3xl md:text-4xl font-bold text-primary mb-4">
              Tính năng nổi bật
            </h2>
            <p className="text-muted text-lg max-w-2xl mx-auto">
              Hệ thống quản lý thư viện hiện đại với đầy đủ tính năng
            </p>
          </div>

          <div className="grid md:grid-cols-3 gap-8">
            {/* Feature 1 */}
            <div className="card card-hover text-center group">
              <div className="w-16 h-16 bg-accent/20 rounded-2xl flex items-center justify-center mx-auto mb-6 group-hover:bg-accent/30 transition-colors">
                <svg className="w-8 h-8 text-accent" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                </svg>
              </div>
              <h3 className="font-display text-xl font-semibold text-primary mb-3">
                Tìm kiếm dễ dàng
              </h3>
              <p className="text-muted">
                Tìm kiếm sách theo tên, tác giả, thể loại một cách nhanh chóng và chính xác.
              </p>
            </div>

            {/* Feature 2 */}
            <div className="card card-hover text-center group">
              <div className="w-16 h-16 bg-primary/10 rounded-2xl flex items-center justify-center mx-auto mb-6 group-hover:bg-primary/20 transition-colors">
                <svg className="w-8 h-8 text-primary" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
              </div>
              <h3 className="font-display text-xl font-semibold text-primary mb-3">
                Mượn sách online
              </h3>
              <p className="text-muted">
                Đặt mượn sách trực tuyến, theo dõi thời hạn và gia hạn dễ dàng.
              </p>
            </div>

            {/* Feature 3 */}
            <div className="card card-hover text-center group">
              <div className="w-16 h-16 bg-accent/20 rounded-2xl flex items-center justify-center mx-auto mb-6 group-hover:bg-accent/30 transition-colors">
                <svg className="w-8 h-8 text-accent" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                </svg>
              </div>
              <h3 className="font-display text-xl font-semibold text-primary mb-3">
                Quản lý minh bạch
              </h3>
              <p className="text-muted">
                Theo dõi lịch sử mượn trả, khoản phạt một cách rõ ràng và minh bạch.
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Stats Section */}
      <section className="py-20 bg-primary">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="grid grid-cols-2 md:grid-cols-4 gap-8">
            <div className="text-center">
              <div className="font-display text-4xl md:text-5xl font-bold text-accent mb-2">
                1000+
              </div>
              <p className="text-white/80">Đầu sách</p>
            </div>
            <div className="text-center">
              <div className="font-display text-4xl md:text-5xl font-bold text-accent mb-2">
                500+
              </div>
              <p className="text-white/80">Độc giả</p>
            </div>
            <div className="text-center">
              <div className="font-display text-4xl md:text-5xl font-bold text-accent mb-2">
                50+
              </div>
              <p className="text-white/80">Thể loại</p>
            </div>
            <div className="text-center">
              <div className="font-display text-4xl md:text-5xl font-bold text-accent mb-2">
                24/7
              </div>
              <p className="text-white/80">Hỗ trợ</p>
            </div>
          </div>
        </div>
      </section>

      {/* CTA Section */}
      <section className="py-20">
        <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
          <h2 className="font-display text-3xl md:text-4xl font-bold text-primary mb-6">
            Bắt đầu hành trình đọc sách ngay hôm nay
          </h2>
          <p className="text-muted text-lg mb-8 max-w-2xl mx-auto">
            Đăng ký tài khoản miễn phí để khám phá kho sách phong phú và tận hưởng 
            dịch vụ mượn sách tiện lợi.
          </p>
          <Link to="/dang-ky" className="btn btn-primary text-lg px-10">
            Đăng ký miễn phí
          </Link>
        </div>
      </section>
    </div>
  );
}

export default LandingPage;

