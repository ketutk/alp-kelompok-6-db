-- 02 Data contoh (Lab sesi 22) - Data simulasi bertanda SIM, tanpa pasangan untuk nasabah ke-4

INSERT INTO k6_app_users (username, password_hash, full_name, role, is_active)
VALUES ('admin_sim', 'HASH-SIMULASI-BUKAN-PASSWORD', 'Admin Smart Bill SIM', 'ADMIN', 1);

INSERT INTO k6_app_users (username, password_hash, full_name, role, is_active)
VALUES ('ops_sim', 'HASH-SIMULASI-BUKAN-PASSWORD', 'Operator Smart Bill SIM', 'OPERATOR', 1);

INSERT INTO k6_app_users (username, password_hash, full_name, role, is_active)
VALUES ('audit_sim', 'HASH-SIMULASI-BUKAN-PASSWORD', 'Auditor Smart Bill SIM', 'AUDITOR', 1);

INSERT INTO k6_wondr_users (cif_number, full_name, phone_number, email, fcm_device_token, account_status)
VALUES ('CIF-SIM-001', 'Raka Pratama SIM', '081234567801', 'raka.sim@example.com', 'FCM-SIM-001', 'ACTIVE');

INSERT INTO k6_wondr_users (cif_number, full_name, phone_number, email, fcm_device_token, account_status)
VALUES ('CIF-SIM-002', 'Siti Rahma SIM', '081234567802', 'siti.sim@example.com', 'FCM-SIM-002', 'ACTIVE');

INSERT INTO k6_wondr_users (cif_number, full_name, phone_number, email, fcm_device_token, account_status)
VALUES ('CIF-SIM-003', 'Bima Santoso SIM', '081234567803', 'bima.sim@example.com', 'FCM-SIM-003', 'ACTIVE');

-- Nasabah ke-4 sengaja tidak punya jadwal/rekening pasangan untuk laporan tanpa pasangan
INSERT INTO k6_wondr_users (cif_number, full_name, phone_number, email, fcm_device_token, account_status)
VALUES ('CIF-SIM-004', 'Dina Lestari SIM', '081234567804', 'dina.sim@example.com', 'FCM-SIM-004', 'ACTIVE');

INSERT INTO k6_biller_catalog (biller_code, biller_name, category, billing_type, admin_fee, is_autodebet_supported, status)
VALUES ('PLN-SIM', 'PLN Pascabayar SIM', 'LISTRIK', 'POSTPAID_INQUIRY', 2500, 1, 'ACTIVE');

INSERT INTO k6_biller_catalog (biller_code, biller_name, category, billing_type, admin_fee, is_autodebet_supported, status)
VALUES ('BPJS-SIM', 'BPJS Kesehatan SIM', 'BPJS', 'POSTPAID_INQUIRY', 2500, 1, 'ACTIVE');

INSERT INTO k6_biller_catalog (biller_code, biller_name, category, billing_type, admin_fee, is_autodebet_supported, status)
VALUES ('NET-SIM', 'IndiHome Fiber SIM', 'INTERNET', 'POSTPAID_INQUIRY', 3000, 1, 'ACTIVE');

INSERT INTO k6_biller_catalog (biller_code, biller_name, category, billing_type, admin_fee, is_autodebet_supported, status)
VALUES ('SUB-SIM', 'Streaming Musik SIM', 'LANGGANAN', 'FIXED_SUBSCRIPTION', 0, 1, 'ACTIVE');

INSERT INTO k6_funding_accounts (user_id, account_number, account_type, balance, is_primary, account_status)
VALUES (
    (SELECT user_id FROM k6_wondr_users WHERE cif_number = 'CIF-SIM-001'),
    '1001000001', 'TAPLUS', 15000000, 1, 'ACTIVE'
);

INSERT INTO k6_funding_accounts (user_id, account_number, account_type, balance, is_primary, account_status)
VALUES (
    (SELECT user_id FROM k6_wondr_users WHERE cif_number = 'CIF-SIM-002'),
    '1001000002', 'TAPLUS_MUDA', 5000000, 1, 'ACTIVE'
);

INSERT INTO k6_funding_accounts (user_id, account_number, account_type, balance, is_primary, account_status)
VALUES (
    (SELECT user_id FROM k6_wondr_users WHERE cif_number = 'CIF-SIM-003'),
    '1001000003', 'GIRO', 25000000, 1, 'ACTIVE'
);

INSERT INTO k6_smart_bill_schedules (
    user_id, account_id, biller_id, customer_bill_number, bill_alias,
    debit_day_of_month, max_debit_limit, reminder_days_before, autodebet_status, next_run_date
)
VALUES (
    (SELECT user_id FROM k6_wondr_users WHERE cif_number = 'CIF-SIM-001'),
    (SELECT account_id FROM k6_funding_accounts WHERE account_number = '1001000001'),
    (SELECT biller_id FROM k6_biller_catalog WHERE biller_code = 'PLN-SIM'),
    'IDPEL-SIM-101', 'Listrik Rumah SIM', 15, 1000000, 3, 'ACTIVE', DATE '2026-12-15'
);

INSERT INTO k6_smart_bill_schedules (
    user_id, account_id, biller_id, customer_bill_number, bill_alias,
    debit_day_of_month, max_debit_limit, reminder_days_before, autodebet_status, next_run_date
)
VALUES (
    (SELECT user_id FROM k6_wondr_users WHERE cif_number = 'CIF-SIM-002'),
    (SELECT account_id FROM k6_funding_accounts WHERE account_number = '1001000002'),
    (SELECT biller_id FROM k6_biller_catalog WHERE biller_code = 'BPJS-SIM'),
    'VA-SIM-202', 'BPJS Keluarga SIM', 10, 500000, 3, 'ACTIVE', DATE '2026-12-10'
);

INSERT INTO k6_smart_bill_schedules (
    user_id, account_id, biller_id, customer_bill_number, bill_alias,
    debit_day_of_month, max_debit_limit, reminder_days_before, autodebet_status, next_run_date
)
VALUES (
    (SELECT user_id FROM k6_wondr_users WHERE cif_number = 'CIF-SIM-003'),
    (SELECT account_id FROM k6_funding_accounts WHERE account_number = '1001000003'),
    (SELECT biller_id FROM k6_biller_catalog WHERE biller_code = 'NET-SIM'),
    'INET-SIM-303', 'Internet Kantor SIM', 20, 1500000, 3, 'ACTIVE', DATE '2026-12-20'
);

INSERT INTO k6_bill_reminders (
    schedule_id, billing_period, inquired_amount, reminder_type, scheduled_send_at, sent_at, delivery_status
)
VALUES (
    (SELECT schedule_id FROM k6_smart_bill_schedules WHERE customer_bill_number = 'IDPEL-SIM-101'),
    '2026-11', 450000, 'H_MINUS_3', TIMESTAMP '2026-11-12 08:00:00', TIMESTAMP '2026-11-12 08:00:05', 'SENT'
);

INSERT INTO k6_bill_reminders (
    schedule_id, billing_period, inquired_amount, reminder_type, scheduled_send_at, sent_at, delivery_status
)
VALUES (
    (SELECT schedule_id FROM k6_smart_bill_schedules WHERE customer_bill_number = 'VA-SIM-202'),
    '2026-11', 150000, 'H_MINUS_3', TIMESTAMP '2026-11-07 08:00:00', TIMESTAMP '2026-11-07 08:00:02', 'READ'
);

INSERT INTO k6_bill_reminders (
    schedule_id, billing_period, inquired_amount, reminder_type, scheduled_send_at, sent_at, delivery_status
)
VALUES (
    (SELECT schedule_id FROM k6_smart_bill_schedules WHERE customer_bill_number = 'INET-SIM-303'),
    '2026-11', 385000, 'H_MINUS_3', TIMESTAMP '2026-11-17 08:00:00', TIMESTAMP '2026-11-17 08:00:04', 'SENT'
);

INSERT INTO k6_smart_bill_transactions (
    schedule_id, account_id, biller_id, billing_period,
    bill_amount, admin_fee, total_debited, execution_mode, trx_status, core_reference_no, executed_at
)
VALUES (
    (SELECT schedule_id FROM k6_smart_bill_schedules WHERE customer_bill_number = 'IDPEL-SIM-101'),
    (SELECT account_id FROM k6_funding_accounts WHERE account_number = '1001000001'),
    (SELECT biller_id FROM k6_biller_catalog WHERE biller_code = 'PLN-SIM'),
    '2026-11', 450000, 2500, 452500, 'AUTO_DEBIT', 'SUCCESS', 'REF-SIM-20261115-001', TIMESTAMP '2026-11-15 09:00:00'
);

INSERT INTO k6_smart_bill_transactions (
    schedule_id, account_id, biller_id, billing_period,
    bill_amount, admin_fee, total_debited, execution_mode, trx_status, core_reference_no, executed_at
)
VALUES (
    (SELECT schedule_id FROM k6_smart_bill_schedules WHERE customer_bill_number = 'VA-SIM-202'),
    (SELECT account_id FROM k6_funding_accounts WHERE account_number = '1001000002'),
    (SELECT biller_id FROM k6_biller_catalog WHERE biller_code = 'BPJS-SIM'),
    '2026-11', 150000, 2500, 152500, 'AUTO_DEBIT', 'SUCCESS', 'REF-SIM-20261110-002', TIMESTAMP '2026-11-10 09:00:00'
);

INSERT INTO k6_smart_bill_transactions (
    schedule_id, account_id, biller_id, billing_period,
    bill_amount, admin_fee, total_debited, execution_mode, trx_status, core_reference_no, executed_at
)
VALUES (
    (SELECT schedule_id FROM k6_smart_bill_schedules WHERE customer_bill_number = 'INET-SIM-303'),
    (SELECT account_id FROM k6_funding_accounts WHERE account_number = '1001000003'),
    (SELECT biller_id FROM k6_biller_catalog WHERE biller_code = 'NET-SIM'),
    '2026-11', 385000, 3000, 388000, 'AUTO_DEBIT', 'SUCCESS', 'REF-SIM-20261120-003', TIMESTAMP '2026-11-20 09:00:00'
);

COMMIT;