import api from '../config/api';

export const authService = {
  /**
   * Đăng ký tài khoản mới
   */
  register: async (data) => {
    const response = await api.post('/auth/register', data);
    return response.data;
  },

  /**
   * Đăng nhập
   */
  login: async (data) => {
    const response = await api.post('/auth/login', data);
    return response.data;
  },

  /**
   * Đăng xuất
   */
  logout: async () => {
    const response = await api.post('/auth/logout');
    localStorage.removeItem('access_token');
    return response.data;
  }
};

export default authService;

