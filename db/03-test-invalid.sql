-- 03 Test invalid input (Lab sesi 22) - Jalankan terpisah dengan F5 setelah 00-run-all.sql

-- 1. Tanggal siklus tagihan di luar rentang 1..31. Expected: ORA-02290 (ck_k6_mandates_cycle)
UPDATE k6_subscription_mandates
SET billing_cycle_day = 32
WHERE customer_ref_number = 'IDPEL-SIM-101';

-- 2. Duplikasi idempotency_key transaksi. Expected: ORA-00001 (uq_k6_tx_idempotency)
INSERT INTO k6_transaction_logs (
    mandate_id, amount, fee_amount, total_debited, status, response_code, retry_count, idempotency_key
)
VALUES (
    (SELECT mandate_id FROM k6_subscription_mandates WHERE customer_ref_number = 'IDPEL-SIM-101'),
    400000.00, 2500.00, 402500.00, 'SUCCESS', '200', 0, 'IDEM-SIM-20261115-001'
);

-- 3. Menghapus nasabah parent yang masih dirujuk child. Expected: ORA-02292 (fk_k6_accounts_user / fk_k6_notif_user / fk_k6_mandates_user)
DELETE FROM k6_users
WHERE cif_number = 'CIF-SIM-001';

ROLLBACK;
