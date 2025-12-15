const express = require('express');
const router = express.Router();
const authController = require('../controllers/auth.controller');
const { registerSchema, validate } = require('../validators/auth.validator');

// POST /api/auth/register - Đăng ký tài khoản mới
router.post('/register', validate(registerSchema), authController.register);

module.exports = router;

