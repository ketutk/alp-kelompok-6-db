-- 00 Bangun ulang database group dari nol
-- Buka file ini di VS Code, pasang koneksi ALP_DEV @ FREEPDB1, tekan F5 (Run Script).
-- Harus aman dijalankan berkali-kali: 01-ddl.sql menghapus objek lama dulu.
-- 03-test-invalid.sql dan 06-transaksi.sql tidak dipanggil di sini (sengaja memicu error); jalankan terpisah.
-- File yang belum diisi (hanya komentar) tetap aman dipanggil.

@@01-ddl.sql
@@02-seed.sql
@@04-test-data.sql
@@05-laporan.sql
@@07-index.sql

-- Tampilkan jumlah baris pada setiap tabel yang dibuat oleh 01-ddl.sql.
SELECT 'K6_USERS' AS tabel, COUNT(*) AS jumlah FROM k6_users
UNION ALL SELECT 'K6_ADMIN_USERS', COUNT(*) FROM k6_admin_users
UNION ALL SELECT 'K6_REFRESH_TOKENS', COUNT(*) FROM k6_refresh_tokens
UNION ALL SELECT 'K6_BILLERS', COUNT(*) FROM k6_billers
UNION ALL SELECT 'K6_ACCOUNTS', COUNT(*) FROM k6_accounts
UNION ALL SELECT 'K6_NOTIFICATION_PREFERENCES', COUNT(*) FROM k6_notification_preferences
UNION ALL SELECT 'K6_SUBSCRIPTION_MANDATES', COUNT(*) FROM k6_subscription_mandates
UNION ALL SELECT 'K6_TRANSACTION_LOGS', COUNT(*) FROM k6_transaction_logs;
