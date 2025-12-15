import { useState } from 'react';
import { useForm } from 'react-hook-form';
import { Link, useNavigate } from 'react-router-dom';
import { Button } from '../components/ui/Button';
import { Input } from '../components/ui/Input';
import authService from '../services/auth.service';

export function RegisterPage() {
  const navigate = useNavigate();
  const [loading, setLoading] = useState(false);
  const [serverError, setServerError] = useState('');
  const [success, setSuccess] = useState(false);

  const {
    register,
    handleSubmit,
    watch,
    formState: { errors },
    setError,
  } = useForm();

  const password = watch('password');

  const onSubmit = async (data) => {
    setLoading(true);
    setServerError('');

    try {
      await authService.register({
        email: data.email,
        fullName: data.fullName,
        password: data.password,
        confirmPassword: data.confirmPassword,
      });

      setSuccess(true);
      setTimeout(() => {
        navigate('/dang-nhap');
      }, 3000);
    } catch (error) {
      const response = error.response?.data;

      if (response?.errors) {
        response.errors.forEach((err) => {
          setError(err.field, { message: err.message });
        });
      } else {
        setServerError(response?.message || 'Đã xảy ra lỗi. Vui lòng thử lại.');
      }
    } finally {
      setLoading(false);
    }
  };

  if (success) {
    return (
      <div className="min-h-[80vh] flex items-center justify-center pattern-bg py-12 px-4">
        <div className="max-w-md w-full">
          <div className="card text-center animate-fade-in-up">
            <div className="w-20 h-20 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-6">
              <svg
                className="w-10 h-10 text-green-600"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M5 13l4 4L19 7"
                />
              </svg>
            </div>
            <h2 className="font-display text-2xl font-bold text-primary mb-4">
              Đăng ký thành công!
            </h2>
            <p className="text-muted mb-6">
              Tài khoản của bạn đang chờ Admin xác nhận. Bạn sẽ được chuyển hướng
              đến trang đăng nhập trong giây lát...
            </p>
            <Link to="/dang-nhap" className="text-primary hover:text-primary-light font-medium">
              Đi đến trang đăng nhập
            </Link>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-[80vh] flex items-center justify-center pattern-bg py-12 px-4">
      <div className="max-w-md w-full">
        <div className="card animate-fade-in-up">
          {/* Header */}
          <div className="text-center mb-8">
            <div className="w-16 h-16 bg-accent/20 rounded-2xl flex items-center justify-center mx-auto mb-4">
              <svg
                className="w-8 h-8 text-accent"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M18 9v3m0 0v3m0-3h3m-3 0h-3m-2-5a4 4 0 11-8 0 4 4 0 018 0zM3 20a6 6 0 0112 0v1H3v-1z"
                />
              </svg>
            </div>
            <h1 className="font-display text-2xl font-bold text-primary">
              Đăng ký tài khoản
            </h1>
            <p className="text-muted mt-2">
              Tạo tài khoản để bắt đầu mượn sách
            </p>
          </div>

          {/* Error Alert */}
          {serverError && (
            <div className="mb-6 p-4 bg-red-50 border border-red-200 rounded-lg text-red-700 text-sm">
              {serverError}
            </div>
          )}

          {/* Form */}
          <form onSubmit={handleSubmit(onSubmit)} className="space-y-5">
            <Input
              label="Email"
              type="email"
              placeholder="example@email.com"
              error={errors.email?.message}
              {...register('email', {
                required: 'Email không được để trống',
                pattern: {
                  value: /^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$/i,
                  message: 'Email không hợp lệ',
                },
              })}
            />

            <Input
              label="Họ và tên"
              type="text"
              placeholder="Nguyễn Văn A"
              error={errors.fullName?.message}
              {...register('fullName', {
                required: 'Tên không được để trống',
                maxLength: {
                  value: 50,
                  message: 'Tên tối đa 50 ký tự',
                },
              })}
            />

            <Input
              label="Mật khẩu"
              type="password"
              placeholder="********"
              error={errors.password?.message}
              {...register('password', {
                required: 'Mật khẩu không được để trống',
                minLength: {
                  value: 8,
                  message: 'Mật khẩu tối thiểu 8 ký tự',
                },
                maxLength: {
                  value: 16,
                  message: 'Mật khẩu tối đa 16 ký tự',
                },
              })}
            />

            <Input
              label="Xác nhận mật khẩu"
              type="password"
              placeholder="********"
              error={errors.confirmPassword?.message}
              {...register('confirmPassword', {
                required: 'Xác nhận mật khẩu không được để trống',
                validate: (value) =>
                  value === password || 'Xác nhận mật khẩu không trùng khớp',
              })}
            />

            <Button
              type="submit"
              variant="primary"
              className="w-full"
              loading={loading}
            >
              Đăng ký
            </Button>
          </form>

          {/* Footer */}
          <div className="mt-6 text-center">
            <p className="text-muted">
              Đã có tài khoản?{' '}
              <Link
                to="/dang-nhap"
                className="text-primary font-medium hover:text-primary-light transition-colors"
              >
                Đăng nhập
              </Link>
            </p>
          </div>
        </div>

        {/* Info */}
        <p className="text-center text-sm text-muted mt-6">
          Sau khi đăng ký, tài khoản sẽ cần được Admin xác nhận trước khi sử dụng.
        </p>
      </div>
    </div>
  );
}

export default RegisterPage;

