-- 05 View laporan untuk dashboard dan backend (Lab sesi 23)

-- 1. Laporan ringkasan per kategori biller (mengecualikan data UJI)
CREATE OR REPLACE VIEW k6_lap_ringkasan AS
SELECT
    b.category,
    b.biller_name,
    COUNT(t.trx_id) AS total_transaksi,
    NVL(SUM(t.total_debited), 0) AS total_nominal_debet
FROM k6_biller_catalog b
LEFT JOIN k6_smart_bill_transactions t
    ON t.biller_id = b.biller_id
   AND t.trx_status = 'SUCCESS'
   AND t.core_reference_no NOT LIKE 'UJI-%'
GROUP BY b.category, b.biller_name;

-- 2. Data tanpa pasangan: nasabah yang belum memiliki jadwal autodebet
CREATE OR REPLACE VIEW k6_lap_tanpa_pasangan AS
SELECT
    u.user_id,
    u.cif_number,
    u.full_name,
    u.account_status
FROM k6_wondr_users u
LEFT JOIN k6_smart_bill_schedules s ON s.user_id = u.user_id
WHERE s.schedule_id IS NULL;

-- 3. Validasi: tampilkan transaksi sukses dengan total_debited <> bill_amount + admin_fee (sehat = 0 baris)
CREATE OR REPLACE VIEW k6_cek_validasi AS
SELECT
    trx_id,
    core_reference_no,
    bill_amount,
    admin_fee,
    total_debited
FROM k6_smart_bill_transactions
WHERE trx_status = 'SUCCESS'
  AND total_debited <> (bill_amount + admin_fee);

-- 4. Query utama: transaksi AUTO_DEBIT berstatus SUCCESS pada rentang waktu contoh
CREATE OR REPLACE VIEW k6_query_utama AS
SELECT
    t.trx_id,
    t.schedule_id,
    t.account_id,
    t.biller_id,
    t.billing_period,
    t.total_debited,
    t.trx_status,
    t.core_reference_no,
    t.executed_at
FROM k6_smart_bill_transactions t
WHERE t.trx_status = 'SUCCESS'
  AND t.executed_at >= TIMESTAMP '2026-03-01 00:00:00'
  AND t.executed_at <  TIMESTAMP '2026-04-01 00:00:00';

-- Tampilkan hasilnya
SELECT * FROM k6_lap_ringkasan;
SELECT * FROM k6_lap_tanpa_pasangan;
SELECT COUNT(*) AS baris_bermasalah FROM k6_cek_validasi;
SELECT * FROM k6_query_utama;