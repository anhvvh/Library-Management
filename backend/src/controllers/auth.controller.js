const { supabaseAdmin } = require('../config/supabase');

/**
 * Đăng ký tài khoản mới
 * POST /api/auth/register
 */
const register = async (req, res) => {
  try {
    const { email, password, fullName } = req.body;

    // Đăng ký user với Supabase Auth
    const { data, error } = await supabaseAdmin.auth.admin.createUser({
      email,
      password,
      email_confirm: true, // Bỏ qua email confirmation
      user_metadata: {
        full_name: fullName
      }
    });

    if (error) {
      // Kiểm tra lỗi email đã tồn tại
      if (error.message.includes('already been registered') || 
          error.message.includes('already exists')) {
        return res.status(409).json({
          success: false,
          message: 'Email đã được sử dụng',
          errors: [{ field: 'email', message: 'Email đã được sử dụng' }]
        });
      }

      return res.status(400).json({
        success: false,
        message: error.message
      });
    }

    // Trigger handle_new_user() trong database sẽ tự động tạo profile
    // với status = 'pending' và role = 'reader'

    res.status(201).json({
      success: true,
      message: 'Đăng ký thành công. Tài khoản đang chờ xác nhận từ Admin.',
      data: {
        id: data.user.id,
        email: data.user.email,
        fullName: fullName
      }
    });

  } catch (error) {
    console.error('Register error:', error);
    res.status(500).json({
      success: false,
      message: 'Lỗi server. Vui lòng thử lại sau.'
    });
  }
};

module.exports = {
  register
};

