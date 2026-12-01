-- 02 Data contoh (Lab sesi 22) - Data simulasi bertanda SIM, tanpa pasangan untuk nasabah ke-4

-- 1. Nasabah bank pengguna mobile wondr by BNI
INSERT INTO k6_users (cif_number, email, password_hash, full_name, phone_number, status)
VALUES ('CIF-SIM-001', 'raka.sim@example.com', 'HASH-SIMULASI-BUKAN-PASSWORD', 'Raka Pratama SIM', '081234567801', 'ACTIVE');

INSERT INTO k6_users (cif_number, email, password_hash, full_name, phone_number, status)
VALUES ('CIF-SIM-002', 'siti.sim@example.com', 'HASH-SIMULASI-BUKAN-PASSWORD', 'Siti Rahma SIM', '081234567802', 'ACTIVE');

INSERT INTO k6_users (cif_number, email, password_hash, full_name, phone_number, status)
VALUES ('CIF-SIM-003', 'bima.sim@example.com', 'HASH-SIMULASI-BUKAN-PASSWORD', 'Bima Santoso SIM', '081234567803', 'ACTIVE');

-- Nasabah ke-4 sengaja tidak punya rekening/mandat pasangan untuk laporan tanpa pasangan
INSERT INTO k6_users (cif_number, email, password_hash, full_name, phone_number, status)
VALUES ('CIF-SIM-004', 'dina.sim@example.com', 'HASH-SIMULASI-BUKAN-PASSWORD', 'Dina Lestari SIM', '081234567804', 'ACTIVE');

-- 2. Staf admin internal portal web BNI
INSERT INTO k6_admin_users (username, email, password_hash, full_name, role, status)
VALUES ('ops_sim', 'ops.sim@example.com', 'HASH-SIMULASI-BUKAN-PASSWORD', 'Admin Ops SubSync SIM', 'ADMIN_OPS', 'ACTIVE');

INSERT INTO k6_admin_users (username, email, password_hash, full_name, role, status)
VALUES ('biz_sim', 'biz.sim@example.com', 'HASH-SIMULASI-BUKAN-PASSWORD', 'Admin Biz SubSync SIM', 'ADMIN_BIZ', 'ACTIVE');

-- 3. Sesi JWT refresh token (1 nasabah + 1 admin)
INSERT INTO k6_refresh_tokens (user_id, admin_id, token_hash, device_info, expires_at, is_revoked)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-001'),
    NULL,
    'RT-HASH-SIM-USER-001',
    'wondr-Android/14 (SIM Device)',
    SYSTIMESTAMP + INTERVAL '7' DAY,
    'N'
);

INSERT INTO k6_refresh_tokens (user_id, admin_id, token_hash, device_info, expires_at, is_revoked)
VALUES (
    NULL,
    (SELECT admin_id FROM k6_admin_users WHERE username = 'ops_sim'),
    'RT-HASH-SIM-ADMIN-001',
    'Chrome/130.0 (SIM Ops Portal)',
    SYSTIMESTAMP + INTERVAL '1' DAY,
    'N'
);

-- 4. Katalog biller Direct API
INSERT INTO k6_billers (biller_code, display_name, category, billing_nature, fixed_amount, bni_fee, merchant_fee, regex_validator, endpoint_url, logo_url, status)
VALUES ('SPOTIFY_SIM', 'Spotify Premium SIM', 'STREAMING', 'FIXED', 54990.00, 1500.00, 0.00, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$', 'https://api.example.com/mock/spotify/charge', 'https://cdn.example.com/logos/spotify.png', 'ACTIVE');

INSERT INTO k6_billers (biller_code, display_name, category, billing_nature, fixed_amount, bni_fee, merchant_fee, regex_validator, endpoint_url, logo_url, status)
VALUES ('NETFLIX_SIM', 'Netflix Standard SIM', 'STREAMING', 'FIXED', 186000.00, 2000.00, 0.00, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$', 'https://api.example.com/mock/netflix/charge', 'https://cdn.example.com/logos/netflix.png', 'ACTIVE');

INSERT INTO k6_billers (biller_code, display_name, category, billing_nature, fixed_amount, bni_fee, merchant_fee, regex_validator, endpoint_url, logo_url, status)
VALUES ('PLN_SIM', 'PLN Pascabayar SIM', 'UTILITIES', 'DYNAMIC', 0.00, 2500.00, 1000.00, '^IDPEL-SIM-[0-9]{3}$', 'https://api.example.com/mock/pln/inquiry', 'https://cdn.example.com/logos/pln.png', 'ACTIVE');

INSERT INTO k6_billers (biller_code, display_name, category, billing_nature, fixed_amount, bni_fee, merchant_fee, regex_validator, endpoint_url, logo_url, status)
VALUES ('INDIHOME_SIM', 'IndiHome Fiber SIM', 'TELCO', 'DYNAMIC', 0.00, 2500.00, 1500.00, '^INET-SIM-[0-9]{3}$', 'https://api.example.com/mock/indihome/inquiry', 'https://cdn.example.com/logos/indihome.png', 'ACTIVE');

-- 5. Rekening operasional nasabah
INSERT INTO k6_accounts (user_id, account_number, account_type, balance, currency, status)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-001'),
    '1001000001', 'BNI TAPLUS', 15000000.00, 'IDR', 'ACTIVE'
);

INSERT INTO k6_accounts (user_id, account_number, account_type, balance, currency, status)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-002'),
    '1001000002', 'BNI TAPLUS MUDA', 5000000.00, 'IDR', 'ACTIVE'
);

INSERT INTO k6_accounts (user_id, account_number, account_type, balance, currency, status)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-003'),
    '1001000003', 'BNI TAPLUS BISNIS', 25000000.00, 'IDR', 'ACTIVE'
);

-- 6. Preferensi notifikasi nasabah
INSERT INTO k6_notification_preferences (user_id, days_before, is_enabled, alert_on_price_hike, alert_on_inactivity)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-001'),
    3, 'Y', 'Y', 'Y'
);

INSERT INTO k6_notification_preferences (user_id, days_before, is_enabled, alert_on_price_hike, alert_on_inactivity)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-002'),
    2, 'Y', 'Y', 'N'
);

INSERT INTO k6_notification_preferences (user_id, days_before, is_enabled, alert_on_price_hike, alert_on_inactivity)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-003'),
    5, 'Y', 'Y', 'Y'
);

-- 7. Mandat autodebet & biometrik awal
INSERT INTO k6_subscription_mandates (
    user_id, account_id, biller_id, customer_ref_number, billing_cycle_day,
    biometric_token, is_biometric_verified, status, last_detected_amount, last_activity_date, is_inactivity_flagged
)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-001'),
    (SELECT account_id FROM k6_accounts WHERE account_number = '1001000001'),
    (SELECT biller_id FROM k6_billers WHERE biller_code = 'PLN_SIM'),
    'IDPEL-SIM-101', 15, 'BIO-SIM-101-XF9', 'Y', 'ACTIVE', 450000.00, DATE '2026-11-28', 'N'
);

INSERT INTO k6_subscription_mandates (
    user_id, account_id, biller_id, customer_ref_number, billing_cycle_day,
    biometric_token, is_biometric_verified, status, last_detected_amount, last_activity_date, is_inactivity_flagged
)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-002'),
    (SELECT account_id FROM k6_accounts WHERE account_number = '1001000002'),
    (SELECT biller_id FROM k6_billers WHERE biller_code = 'SPOTIFY_SIM'),
    'siti.sim@example.com', 10, 'BIO-SIM-202-QA2', 'Y', 'ACTIVE', 54990.00, DATE '2026-11-25', 'N'
);

INSERT INTO k6_subscription_mandates (
    user_id, account_id, biller_id, customer_ref_number, billing_cycle_day,
    biometric_token, is_biometric_verified, status, last_detected_amount, last_activity_date, is_inactivity_flagged
)
VALUES (
    (SELECT user_id FROM k6_users WHERE cif_number = 'CIF-SIM-003'),
    (SELECT account_id FROM k6_accounts WHERE account_number = '1001000003'),
    (SELECT biller_id FROM k6_billers WHERE biller_code = 'NETFLIX_SIM'),
    'bima.sim@example.com', 20, 'BIO-SIM-303-MM1', 'Y', 'ACTIVE', 186000.00, DATE '2026-10-01', 'Y'
);

-- 8. Log transaksi autodebet SIM
INSERT INTO k6_transaction_logs (
    mandate_id, amount, fee_amount, total_debited, status, response_code, failure_reason, retry_count, idempotency_key, executed_at
)
VALUES (
    (SELECT mandate_id FROM k6_subscription_mandates WHERE customer_ref_number = 'IDPEL-SIM-101'),
    450000.00, 2500.00, 452500.00, 'SUCCESS', '200', NULL, 0, 'IDEM-SIM-20261115-001', TIMESTAMP '2026-11-15 09:00:00'
);

INSERT INTO k6_transaction_logs (
    mandate_id, amount, fee_amount, total_debited, status, response_code, failure_reason, retry_count, idempotency_key, executed_at
)
VALUES (
    (SELECT mandate_id FROM k6_subscription_mandates WHERE customer_ref_number = 'siti.sim@example.com'),
    54990.00, 1500.00, 56490.00, 'SUCCESS', '200', NULL, 0, 'IDEM-SIM-20261110-002', TIMESTAMP '2026-11-10 09:00:00'
);

INSERT INTO k6_transaction_logs (
    mandate_id, amount, fee_amount, total_debited, status, response_code, failure_reason, retry_count, idempotency_key, executed_at
)
VALUES (
    (SELECT mandate_id FROM k6_subscription_mandates WHERE customer_ref_number = 'bima.sim@example.com'),
    186000.00, 2000.00, 188000.00, 'SUCCESS', '200', NULL, 0, 'IDEM-SIM-20261120-003', TIMESTAMP '2026-11-20 09:00:00'
);

COMMIT;
