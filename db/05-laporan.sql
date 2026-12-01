-- 05 View laporan untuk dashboard dan backend (Lab sesi 23)

-- 1. Laporan ringkasan performa biller & fee-based income (mengecualikan data UJI)
CREATE OR REPLACE VIEW k6_lap_ringkasan AS
SELECT
    b.category,
    b.display_name,
    COUNT(t.transaction_id) AS total_transaksi,
    NVL(SUM(t.total_debited), 0) AS total_nominal_debet,
    NVL(SUM(t.fee_amount), 0) AS total_fee_bni
FROM k6_billers b
LEFT JOIN k6_subscription_mandates m
    ON m.biller_id = b.biller_id
LEFT JOIN k6_transaction_logs t
    ON t.mandate_id = m.mandate_id
   AND t.status = 'SUCCESS'
   AND t.idempotency_key NOT LIKE 'UJI-%'
GROUP BY b.category, b.display_name;

-- 2. Data tanpa pasangan: nasabah yang belum memiliki mandat autodebet
CREATE OR REPLACE VIEW k6_lap_tanpa_pasangan AS
SELECT
    u.user_id,
    u.cif_number,
    u.full_name,
    u.status
FROM k6_users u
LEFT JOIN k6_subscription_mandates m ON m.user_id = u.user_id
WHERE u.role = 'NASABAH'
  AND m.mandate_id IS NULL;

-- 3. Validasi: tampilkan transaksi sukses dengan total_debited <> amount + fee_amount (sehat = 0 baris)
CREATE OR REPLACE VIEW k6_cek_validasi AS
SELECT
    transaction_id,
    idempotency_key,
    amount,
    fee_amount,
    total_debited
FROM k6_transaction_logs
WHERE status = 'SUCCESS'
  AND total_debited <> (amount + fee_amount);

-- 4. Query utama: log transaksi berstatus SUCCESS pada rentang waktu contoh
CREATE OR REPLACE VIEW k6_query_utama AS
SELECT
    t.transaction_id,
    t.mandate_id,
    t.amount,
    t.fee_amount,
    t.total_debited,
    t.status,
    t.idempotency_key,
    t.executed_at
FROM k6_transaction_logs t
WHERE t.status = 'SUCCESS'
  AND t.executed_at >= TIMESTAMP '2026-03-01 00:00:00'
  AND t.executed_at <  TIMESTAMP '2026-04-01 00:00:00';

-- Tampilkan hasilnya
SELECT * FROM k6_lap_ringkasan;
SELECT * FROM k6_lap_tanpa_pasangan;
SELECT COUNT(*) AS baris_bermasalah FROM k6_cek_validasi;
SELECT * FROM k6_query_utama;
