-- 03 Test invalid input (Lab sesi 22) - Jalankan terpisah dengan F5 setelah 00-run-all.sql

-- 1. Tanggal debet di luar rentang 1..28. Expected: ORA-02290 (ck_k6_schedules_debit_day)
UPDATE k6_smart_bill_schedules
SET debit_day_of_month = 31
WHERE customer_bill_number = 'IDPEL-SIM-101';

-- 2. Duplikasi nomor referensi transaksi inti. Expected: ORA-00001 (uq_k6_trx_core_ref)
INSERT INTO k6_smart_bill_transactions (
    schedule_id, account_id, biller_id, billing_period,
    bill_amount, admin_fee, total_debited, execution_mode, trx_status, core_reference_no
)
VALUES (
    (SELECT schedule_id FROM k6_smart_bill_schedules WHERE customer_bill_number = 'IDPEL-SIM-101'),
    (SELECT account_id FROM k6_funding_accounts WHERE account_number = '1001000001'),
    (SELECT biller_id FROM k6_biller_catalog WHERE biller_code = 'PLN-SIM'),
    '2026-12', 400000, 2500, 402500, 'AUTO_DEBIT', 'SUCCESS', 'REF-SIM-20261115-001'
);

-- 3. Menghapus nasabah parent yang masih dirujuk rekening child. Expected: ORA-02292 (fk_k6_funding_accounts_user)
DELETE FROM k6_wondr_users
WHERE cif_number = 'CIF-SIM-001';

ROLLBACK;