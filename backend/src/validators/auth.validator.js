const Joi = require('joi');

const registerSchema = Joi.object({
  email: Joi.string()
    .email()
    .required()
    .messages({
      'string.email': 'Email không hợp lệ',
      'string.empty': 'Email không được để trống',
      'any.required': 'Email là bắt buộc'
    }),
  
  fullName: Joi.string()
    .min(1)
    .max(50)
    .required()
    .messages({
      'string.empty': 'Tên không được để trống',
      'string.max': 'Tên tối đa 50 ký tự',
      'any.required': 'Tên là bắt buộc'
    }),
  
  password: Joi.string()
    .min(8)
    .max(16)
    .required()
    .messages({
      'string.empty': 'Mật khẩu không được để trống',
      'string.min': 'Mật khẩu tối thiểu 8 ký tự',
      'string.max': 'Mật khẩu tối đa 16 ký tự',
      'any.required': 'Mật khẩu là bắt buộc'
    }),
  
  confirmPassword: Joi.string()
    .valid(Joi.ref('password'))
    .required()
    .messages({
      'any.only': 'Xác nhận mật khẩu không trùng khớp',
      'string.empty': 'Xác nhận mật khẩu không được để trống',
      'any.required': 'Xác nhận mật khẩu là bắt buộc'
    })
});

const validate = (schema) => {
  return (req, res, next) => {
    const { error } = schema.validate(req.body, { abortEarly: false });
    
    if (error) {
      const errors = error.details.map(detail => ({
        field: detail.path[0],
        message: detail.message
      }));
      
      return res.status(400).json({
        success: false,
        message: 'Dữ liệu không hợp lệ',
        errors
      });
    }
    
    next();
  };
};

module.exports = {
  registerSchema,
  validate
};

