-- 07 Index untuk query utama + bukti plan (Lab sesi 23)
-- Index composite: kolom filter "=" dulu (status), kolom rentang waktu sesudahnya (executed_at)

DROP INDEX IF EXISTS k6_idx_tx_status_exec_at;
DROP INDEX IF EXISTS k6_idx_mandates_cycle;
DROP INDEX IF EXISTS k6_idx_tx_mandate_status;

-- Sebelum index
EXPLAIN PLAN SET STATEMENT_ID = 'K6_SEBELUM' FOR
SELECT * FROM k6_query_utama;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY(NULL, 'K6_SEBELUM', 'BASIC +COST +ROWS'));

-- Buat index composite untuk query utama & index operasional scheduler SRD
CREATE INDEX k6_idx_tx_status_exec_at
ON k6_transaction_logs (status, executed_at);

CREATE INDEX k6_idx_mandates_cycle
ON k6_subscription_mandates (billing_cycle_day, status);

CREATE INDEX k6_idx_tx_mandate_status
ON k6_transaction_logs (mandate_id, status);

BEGIN
    DBMS_STATS.GATHER_TABLE_STATS(USER, 'K6_TRANSACTION_LOGS');
END;
/

-- Sesudah index
EXPLAIN PLAN SET STATEMENT_ID = 'K6_SESUDAH' FOR
SELECT * FROM k6_query_utama;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY(NULL, 'K6_SESUDAH', 'BASIC +COST +ROWS'));

DELETE FROM plan_table WHERE statement_id IN ('K6_SEBELUM', 'K6_SESUDAH');
COMMIT;
