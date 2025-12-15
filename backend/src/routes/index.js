const express = require('express');
const router = express.Router();

const authRoutes = require('./auth.routes');

// Health check
router.get('/health', (req, res) => {
  res.json({ status: 'OK', timestamp: new Date().toISOString() });
});

// Routes
router.use('/auth', authRoutes);

module.exports = router;

