const path = require('path');
require('dotenv').config({ path: path.resolve(__dirname, '../../.env') });
const { createClient } = require('@supabase/supabase-js');

const supabaseUrl = process.env.SUPABASE_URL;
const supabaseAnonKey = process.env.SUPABASE_ANON_KEY;
const supabaseServiceKey = process.env.SUPABASE_SERVICE_ROLE_KEY;

// Debug: kiểm tra biến môi trường
if (!supabaseUrl) {
  console.error('SUPABASE_URL không được tìm thấy trong .env');
  console.error('Đường dẫn .env:', path.resolve(__dirname, '../../.env'));
  process.exit(1);
}

// Client cho user operations (có RLS)
const supabase = createClient(supabaseUrl, supabaseAnonKey);

// Admin client (bypass RLS) - chỉ dùng cho server-side operations
const supabaseAdmin = createClient(supabaseUrl, supabaseServiceKey, {
  auth: {
    autoRefreshToken: false,
    persistSession: false
  }
});

module.exports = { supabase, supabaseAdmin };

