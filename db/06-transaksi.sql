-- 06 Proses bisnis sebagai transaksi (Lab sesi 23) - Jalankan dengan F5 setelah 00-run-all.sql

-- Skenario A: berhasil -> COMMIT (potong saldo rekening & catat log transaksi sukses)
SELECT account_number, balance
FROM k6_accounts
WHERE account_number = '1001000001';

UPDATE k6_accounts
SET balance = balance - 102500.00
WHERE account_number = '1001000001';

INSERT INTO k6_transaction_logs (
    mandate_id, amount, fee_amount, total_debited, status, response_code, retry_count, idempotency_key
)
VALUES (
    (SELECT mandate_id FROM k6_subscription_mandates WHERE customer_ref_number = 'IDPEL-SIM-101'),
    100000.00, 2500.00, 102500.00, 'SUCCESS', '200', 0, 'IDEM-SIM-20261215-001'
);

COMMIT;

SELECT account_number, balance
FROM k6_accounts
WHERE account_number = '1001000001';

-- Skenario B: perintah kedua sengaja ditolak constraint -> ROLLBACK -> buktikan data kembali
SELECT account_number, balance
FROM k6_accounts
WHERE account_number = '1001000002';

UPDATE k6_accounts
SET balance = balance - 50000.00
WHERE account_number = '1001000002';

-- Memicu ORA-02290 (ck_k6_accounts_balance: balance >= 0)
UPDATE k6_accounts
SET balance = -1000.00
WHERE account_number = '1001000002';

ROLLBACK;

SELECT account_number, balance
FROM k6_accounts
WHERE account_number = '1001000002';
SELECT COUNT(*) AS baris_bermasalah FROM k6_cek_validasi;
