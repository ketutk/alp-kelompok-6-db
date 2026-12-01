-- 04 Test data untuk optimasi (Lab sesi 23) - Penanda UJI agar laporan data SIM tetap bersih

-- 1. Parent test (500 nasabah UJI)
INSERT INTO k6_wondr_users (cif_number, full_name, phone_number, email, fcm_device_token, account_status)
SELECT
    'CIF-UJI-' || LPAD(LEVEL, 4, '0'),
    'Nasabah Uji ' || LEVEL,
    '0899' || LPAD(LEVEL, 8, '0'),
    'uji' || LEVEL || '@example.com',
    'FCM-UJI-' || LEVEL,
    'ACTIVE'
FROM dual
CONNECT BY LEVEL <= 500;

-- Rekening & jadwal test untuk 500 nasabah UJI
INSERT INTO k6_funding_accounts (user_id, account_number, account_type, balance, is_primary, account_status)
SELECT
    u.user_id,
    '9001' || LPAD(ROWNUM, 6, '0'),
    'TAPLUS',
    50000000,
    1,
    'ACTIVE'
FROM k6_wondr_users u
WHERE u.cif_number LIKE 'CIF-UJI-%';

INSERT INTO k6_smart_bill_schedules (
    user_id, account_id, biller_id, customer_bill_number, bill_alias,
    debit_day_of_month, max_debit_limit, reminder_days_before, autodebet_status, next_run_date
)
SELECT
    u.user_id,
    a.account_id,
    (SELECT biller_id FROM k6_biller_catalog WHERE biller_code = 'PLN-SIM'),
    'UJI-BILL-' || LPAD(ROWNUM, 6, '0'),
    'Tagihan Uji ' || ROWNUM,
    15,
    2000000,
    3,
    'ACTIVE',
    DATE '2026-12-15'
FROM k6_wondr_users u
JOIN k6_funding_accounts a ON a.user_id = u.user_id
WHERE u.cif_number LIKE 'CIF-UJI-%';

-- 2. Baris test di tabel transaksi utama (50.000 baris tersebar pada 500 jadwal/nasabah UJI)
INSERT INTO k6_smart_bill_transactions (
    schedule_id, account_id, biller_id, billing_period,
    bill_amount, admin_fee, total_debited, execution_mode, trx_status, core_reference_no, executed_at
)
SELECT
    s.schedule_id,
    s.account_id,
    s.biller_id,
    '2026-03',
    100000,
    2500,
    102500,
    'AUTO_DEBIT',
    'SUCCESS',
    'UJI-' || LPAD(n.lvl, 6, '0'),
    TIMESTAMP '2026-03-01 08:00:00' + NUMTODSINTERVAL(MOD(n.lvl * 17, 25), 'DAY')
FROM (SELECT LEVEL AS lvl FROM dual CONNECT BY LEVEL <= 50000) n
JOIN k6_wondr_users u ON u.cif_number = 'CIF-UJI-' || LPAD(MOD(n.lvl - 1, 500) + 1, 4, '0')
JOIN k6_smart_bill_schedules s ON s.user_id = u.user_id;

COMMIT;

-- 3. Statistik
BEGIN
    DBMS_STATS.GATHER_TABLE_STATS(USER, 'K6_SMART_BILL_TRANSACTIONS');
    DBMS_STATS.GATHER_TABLE_STATS(USER, 'K6_SMART_BILL_SCHEDULES');
    DBMS_STATS.GATHER_TABLE_STATS(USER, 'K6_WONDR_USERS');
END;
/