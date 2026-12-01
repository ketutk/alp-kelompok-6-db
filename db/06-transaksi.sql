-- 06 Proses bisnis sebagai transaksi (Lab sesi 23) - Jalankan dengan F5 setelah 00-run-all.sql

-- Skenario A: berhasil -> COMMIT (potong saldo rekening & catat transaksi sukses)
SELECT account_number, balance
FROM k6_funding_accounts
WHERE account_number = '1001000001';

UPDATE k6_funding_accounts
SET balance = balance - 102500,
    updated_at = CURRENT_TIMESTAMP
WHERE account_number = '1001000001';

INSERT INTO k6_smart_bill_transactions (
    schedule_id, account_id, biller_id, billing_period,
    bill_amount, admin_fee, total_debited, execution_mode, trx_status, core_reference_no
)
VALUES (
    (SELECT schedule_id FROM k6_smart_bill_schedules WHERE customer_bill_number = 'IDPEL-SIM-101'),
    (SELECT account_id FROM k6_funding_accounts WHERE account_number = '1001000001'),
    (SELECT biller_id FROM k6_biller_catalog WHERE biller_code = 'PLN-SIM'),
    '2026-12', 100000, 2500, 102500, 'AUTO_DEBIT', 'SUCCESS', 'REF-SIM-20261215-001'
);

COMMIT;

SELECT account_number, balance
FROM k6_funding_accounts
WHERE account_number = '1001000001';

-- Skenario B: perintah kedua sengaja ditolak constraint -> ROLLBACK -> buktikan data kembali
SELECT account_number, balance
FROM k6_funding_accounts
WHERE account_number = '1001000002';

UPDATE k6_funding_accounts
SET balance = balance - 50000,
    updated_at = CURRENT_TIMESTAMP
WHERE account_number = '1001000002';

-- Memicu ORA-02290 (ck_k6_funding_accounts_balance: balance >= 0)
UPDATE k6_funding_accounts
SET balance = -1000
WHERE account_number = '1001000002';

ROLLBACK;

SELECT account_number, balance
FROM k6_funding_accounts
WHERE account_number = '1001000002';
SELECT COUNT(*) AS baris_bermasalah FROM k6_cek_validasi;