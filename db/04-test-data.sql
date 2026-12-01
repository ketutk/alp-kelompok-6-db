-- 04 Test data untuk optimasi (Lab sesi 23) - Penanda UJI agar laporan data SIM tetap bersih

-- 1. Parent test (500 nasabah UJI)
INSERT INTO k6_users (cif_number, email, password_hash, full_name, phone_number, role, status)
SELECT
    'CIF-UJI-' || LPAD(LEVEL, 4, '0'),
    'uji' || LEVEL || '@example.com',
    'HASH-UJI-BUKAN-PASSWORD',
    'Nasabah Uji ' || LEVEL,
    '0899' || LPAD(LEVEL, 8, '0'),
    'NASABAH',
    'ACTIVE'
FROM dual
CONNECT BY LEVEL <= 500;

-- Rekening & mandat test untuk 500 nasabah UJI
INSERT INTO k6_accounts (user_id, account_number, account_type, balance, currency, status)
SELECT
    u.user_id,
    '9001' || LPAD(ROWNUM, 6, '0'),
    'TAPLUS',
    50000000.00,
    'IDR',
    'ACTIVE'
FROM k6_users u
WHERE u.cif_number LIKE 'CIF-UJI-%';

INSERT INTO k6_subscription_mandates (
    user_id, account_id, biller_id, customer_ref_number, billing_cycle_day,
    biometric_token, is_biometric_verified, status, last_detected_amount, is_inactivity_flagged
)
SELECT
    u.user_id,
    a.account_id,
    (SELECT biller_id FROM k6_billers WHERE biller_code = 'PLN_SIM'),
    'UJI-REF-' || LPAD(ROWNUM, 6, '0'),
    15,
    'BIO-UJI-' || LPAD(ROWNUM, 6, '0'),
    'Y',
    'ACTIVE',
    100000.00,
    'N'
FROM k6_users u
JOIN k6_accounts a ON a.user_id = u.user_id
WHERE u.cif_number LIKE 'CIF-UJI-%';

-- 2. Baris test di tabel transaksi utama (50.000 baris tersebar pada 500 mandat/nasabah UJI)
INSERT INTO k6_transaction_logs (
    mandate_id, amount, fee_amount, total_debited, status, response_code, retry_count, idempotency_key, executed_at
)
SELECT
    m.mandate_id,
    100000.00,
    2500.00,
    102500.00,
    'SUCCESS',
    '200',
    0,
    'UJI-' || LPAD(n.lvl, 6, '0'),
    TIMESTAMP '2026-03-01 08:00:00' + NUMTODSINTERVAL(MOD(n.lvl * 17, 25), 'DAY')
FROM (SELECT LEVEL AS lvl FROM dual CONNECT BY LEVEL <= 50000) n
JOIN k6_users u ON u.cif_number = 'CIF-UJI-' || LPAD(MOD(n.lvl - 1, 500) + 1, 4, '0')
JOIN k6_subscription_mandates m ON m.user_id = u.user_id;

COMMIT;

-- 3. Statistik
BEGIN
    DBMS_STATS.GATHER_TABLE_STATS(USER, 'K6_TRANSACTION_LOGS');
    DBMS_STATS.GATHER_TABLE_STATS(USER, 'K6_SUBSCRIPTION_MANDATES');
    DBMS_STATS.GATHER_TABLE_STATS(USER, 'K6_USERS');
END;
/
