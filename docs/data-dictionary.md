# Data Dictionary · ERD Group

Lab 21 · isi satu tabel per bagian, salin bagian "Tabel" untuk setiap entity di ERD group. Data dictionary ini dipakai langsung di sesi 22 untuk menulis `CREATE TABLE`, jadi lengkapi sampai tidak ada sel kosong.

Group: `Kelompok 6 (ERD Sistem Autodebet Smart Bill — WONDR by BNI)` · Tanggal: `2026-11-30`

`cek-erd.mjs` (lab sesi 21) membaca file ini: judul bagian tetap berbentuk ``## Tabel: `NAMA_TABEL` `` (sama dengan judul tabel di ERD) dan nama kolom tabel markdown tidak diubah.

## Cara mengisi

| Kolom | Isi |
| --- | --- |
| Kolom | Nama kolom `snake_case`, sama persis dengan di ERD |
| Tipe Oracle | `NUMBER`, `NUMBER(15,2)` untuk uang, `VARCHAR2(n)`, `DATE` atau `TIMESTAMP` |
| Wajib diisi? | `YA` (`NOT NULL`) atau `TIDAK` (boleh kosong) |
| Constraint | `PK`, `FK -> TABEL.kolom`, `UQ`, atau `CK` disertai aturannya; kosongkan bila tidak ada |
| Default | `DEFAULT` bila ada, mis. `SYSTIMESTAMP` atau `'AKTIF'` |
| Contoh nilai | Satu contoh data simulasi (pakai `SIM` atau `example.com`) |

Catatan: tipe `UUID` di ERD dipetakan ke `VARCHAR2(36)` di Oracle; `DECIMAL` ke `NUMBER(15,2)`; `ENUM` ke `VARCHAR2` + `CK`; `BOOLEAN` ke `NUMBER(1)` + `CK (0,1)`.

## Tabel: `WONDR_USERS`

Fungsi tabel (satu kalimat): `Menyimpan data nasabah BNI pengguna WONDR yang memakai fitur autodebet Smart Bill.`

| Kolom | Tipe Oracle | Wajib diisi? | Constraint | Default | Contoh nilai |
| --- | --- | --- | --- | --- | --- |
| `user_id` | `VARCHAR2(36)` | YA | `PK` | | `SIM-USR-0001` |
| `cif_number` | `VARCHAR2(20)` | YA | `UQ` | | `SIMCIF000001` |
| `full_name` | `VARCHAR2(100)` | YA | | | `Budi Santoso SIM` |
| `phone_number` | `VARCHAR2(20)` | YA | | | `081200000001` |
| `email` | `VARCHAR2(100)` | TIDAK | | | `budi.sim@example.com` |
| `fcm_device_token` | `VARCHAR2(255)` | TIDAK | | | `SIM-FCM-TOKEN-abc123` |
| `account_status` | `VARCHAR2(10)` | YA | `CK IN ('ACTIVE','SUSPENDED')` | `'ACTIVE'` | `ACTIVE` |
| `created_at` | `TIMESTAMP` | YA | | `SYSTIMESTAMP` | `2026-11-30 09:00:00` |

Relasi dari tabel ini: `WONDR_USERS 1:N FUNDING_ACCOUNTS` lewat kolom `user_id` (memiliki, 1..N); `WONDR_USERS 1:N SMART_BILL_SCHEDULES` lewat kolom `user_id` (mengatur).

## Tabel: `FUNDING_ACCOUNTS`

Fungsi tabel (satu kalimat): `Menyimpan rekening sumber dana milik nasabah yang didebet untuk pembayaran tagihan.`

| Kolom | Tipe Oracle | Wajib diisi? | Constraint | Default | Contoh nilai |
| --- | --- | --- | --- | --- | --- |
| `account_id` | `VARCHAR2(36)` | YA | `PK` | | `SIM-ACC-0001` |
| `user_id` | `VARCHAR2(36)` | YA | `FK -> WONDR_USERS.user_id` | | `SIM-USR-0001` |
| `account_number` | `VARCHAR2(20)` | YA | `UQ` | | `0123456789` |
| `account_type` | `VARCHAR2(15)` | YA | `CK IN ('TAPLUS','TAPLUS_MUDA','GIRO')` | | `TAPLUS` |
| `is_primary` | `NUMBER(1)` | YA | `CK IN (0,1)` | `0` | `1` |
| `account_status` | `VARCHAR2(10)` | YA | `CK IN ('ACTIVE','DORMANT','BLOCKED')` | `'ACTIVE'` | `ACTIVE` |
| `updated_at` | `TIMESTAMP` | YA | | `SYSTIMESTAMP` | `2026-11-30 09:05:00` |

Relasi dari tabel ini: `FUNDING_ACCOUNTS 1:N SMART_BILL_SCHEDULES` lewat kolom `account_id` (mendanai); `FUNDING_ACCOUNTS 1:N SMART_BILL_TRANSACTIONS` lewat kolom `account_id` (mendebet saldo).

## Tabel: `BILLER_CATALOG`

Fungsi tabel (satu kalimat): `Menyimpan daftar mitra biller bayar/beli yang sudah ada beserta jenis penagihan dan dukungan autodebet.`

| Kolom | Tipe Oracle | Wajib diisi? | Constraint | Default | Contoh nilai |
| --- | --- | --- | --- | --- | --- |
| `biller_id` | `VARCHAR2(36)` | YA | `PK` | | `SIM-BLR-0001` |
| `biller_code` | `VARCHAR2(30)` | YA | `UQ` | | `SIM-PLN-POSTPAID` |
| `biller_name` | `VARCHAR2(100)` | YA | | | `PLN Pascabayar SIM` |
| `category` | `VARCHAR2(15)` | YA | `CK IN ('LISTRIK','BPJS','INTERNET','PULSA','LANGGANAN')` | | `LISTRIK` |
| `billing_type` | `VARCHAR2(20)` | YA | `CK IN ('POSTPAID_INQUIRY','FIXED_SUBSCRIPTION')` | | `POSTPAID_INQUIRY` |
| `admin_fee` | `NUMBER(15,2)` | YA | `CK >= 0` | `0` | `2500.00` |
| `is_autodebet_supported` | `NUMBER(1)` | YA | `CK IN (0,1)` | `1` | `1` |
| `status` | `VARCHAR2(12)` | YA | `CK IN ('ACTIVE','MAINTENANCE')` | `'ACTIVE'` | `ACTIVE` |

Relasi dari tabel ini: `BILLER_CATALOG 1:N SMART_BILL_SCHEDULES` lewat kolom `biller_id` (terdaftar pada); `BILLER_CATALOG 1:N SMART_BILL_TRANSACTIONS` lewat kolom `biller_id` (tujuan bayar).

## Tabel: `SMART_BILL_SCHEDULES`

Fungsi tabel (satu kalimat): `Menyimpan jadwal autodebet tagihan yang diatur nasabah, termasuk batas debit, persetujuan, dan jadwal eksekusi berikutnya.`

| Kolom | Tipe Oracle | Wajib diisi? | Constraint | Default | Contoh nilai |
| --- | --- | --- | --- | --- | --- |
| `schedule_id` | `VARCHAR2(36)` | YA | `PK` | | `SIM-SCH-0001` |
| `user_id` | `VARCHAR2(36)` | YA | `FK -> WONDR_USERS.user_id` | | `SIM-USR-0001` |
| `account_id` | `VARCHAR2(36)` | YA | `FK -> FUNDING_ACCOUNTS.account_id` | | `SIM-ACC-0001` |
| `biller_id` | `VARCHAR2(36)` | YA | `FK -> BILLER_CATALOG.biller_id` | | `SIM-BLR-0001` |
| `customer_bill_number` | `VARCHAR2(50)` | YA | | | `SIM532100000001` |
| `bill_alias` | `VARCHAR2(60)` | TIDAK | | | `Listrik Rumah` |
| `debit_day_of_month` | `NUMBER(2)` | YA | `CK BETWEEN 1 AND 28` | | `20` |
| `max_debit_limit` | `NUMBER(15,2)` | YA | `CK > 0` | | `500000.00` |
| `reminder_days_before` | `NUMBER(2)` | YA | `CK >= 0` | `3` | `3` |
| `consent_verified_at` | `TIMESTAMP` | TIDAK | | | `2026-11-30 09:10:00` |
| `autodebet_status` | `VARCHAR2(10)` | YA | `CK IN ('ACTIVE','PAUSED','CANCELLED')` | `'ACTIVE'` | `ACTIVE` |
| `next_run_date` | `DATE` | TIDAK | | | `2026-12-20` |

Relasi dari tabel ini: `SMART_BILL_SCHEDULES 1:N BILL_REMINDERS` lewat kolom `schedule_id` (memicu pengingat); `SMART_BILL_SCHEDULES 1:N SMART_BILL_TRANSACTIONS` lewat kolom `schedule_id` (mengeksekusi).

## Tabel: `BILL_REMINDERS`

Fungsi tabel (satu kalimat): `Menyimpan pengingat tagihan (H-3 / H-1 / saldo kurang) yang dikirim ke nasabah untuk sebuah jadwal autodebet.`

| Kolom | Tipe Oracle | Wajib diisi? | Constraint | Default | Contoh nilai |
| --- | --- | --- | --- | --- | --- |
| `reminder_id` | `VARCHAR2(36)` | YA | `PK` | | `SIM-REM-0001` |
| `schedule_id` | `VARCHAR2(36)` | YA | `FK -> SMART_BILL_SCHEDULES.schedule_id` | | `SIM-SCH-0001` |
| `billing_period` | `VARCHAR2(7)` | YA | | | `2026-12` |
| `inquired_amount` | `NUMBER(15,2)` | TIDAK | `CK >= 0` | | `350000.00` |
| `reminder_type` | `VARCHAR2(15)` | YA | `CK IN ('H_MINUS_3','H_MINUS_1','LOW_BALANCE')` | | `H_MINUS_3` |
| `scheduled_send_at` | `TIMESTAMP` | YA | | | `2026-12-17 08:00:00` |
| `sent_at` | `TIMESTAMP` | TIDAK | | | `2026-12-17 08:00:05` |
| `delivery_status` | `VARCHAR2(10)` | YA | `CK IN ('PENDING','SENT','READ','FAILED')` | `'PENDING'` | `SENT` |

Relasi dari tabel ini: `SMART_BILL_SCHEDULES 1:N BILL_REMINDERS` lewat kolom `schedule_id`.

## Tabel: `SMART_BILL_TRANSACTIONS`

Fungsi tabel (satu kalimat): `Menyimpan riwayat terpusat transaksi pembayaran tagihan, baik autodebet maupun bayar manual.`

| Kolom | Tipe Oracle | Wajib diisi? | Constraint | Default | Contoh nilai |
| --- | --- | --- | --- | --- | --- |
| `trx_id` | `VARCHAR2(36)` | YA | `PK` | | `SIM-TRX-0001` |
| `schedule_id` | `VARCHAR2(36)` | TIDAK | `FK -> SMART_BILL_SCHEDULES.schedule_id` | | `SIM-SCH-0001` |
| `account_id` | `VARCHAR2(36)` | YA | `FK -> FUNDING_ACCOUNTS.account_id` | | `SIM-ACC-0001` |
| `biller_id` | `VARCHAR2(36)` | YA | `FK -> BILLER_CATALOG.biller_id` | | `SIM-BLR-0001` |
| `billing_period` | `VARCHAR2(7)` | YA | | | `2026-12` |
| `bill_amount` | `NUMBER(15,2)` | YA | `CK >= 0` | | `350000.00` |
| `admin_fee` | `NUMBER(15,2)` | YA | `CK >= 0` | `0` | `2500.00` |
| `total_debited` | `NUMBER(15,2)` | YA | `CK >= 0` | | `352500.00` |
| `execution_mode` | `VARCHAR2(10)` | YA | `CK IN ('AUTO_DEBIT','MANUAL_PAY')` | | `AUTO_DEBIT` |
| `trx_status` | `VARCHAR2(15)` | YA | `CK IN ('SUCCESS','FAILED_FUNDS','FAILED_LIMIT','FAILED_API')` | | `SUCCESS` |
| `core_reference_no` | `VARCHAR2(40)` | TIDAK | `UQ` | | `SIMREF20261220000001` |
| `executed_at` | `TIMESTAMP` | YA | | `SYSTIMESTAMP` | `2026-12-20 06:00:03` |

Relasi dari tabel ini: `SMART_BILL_SCHEDULES 1:N SMART_BILL_TRANSACTIONS` lewat kolom `schedule_id`; `FUNDING_ACCOUNTS 1:N SMART_BILL_TRANSACTIONS` lewat kolom `account_id`; `BILLER_CATALOG 1:N SMART_BILL_TRANSACTIONS` lewat kolom `biller_id`.

## Pemeriksaan sebelum sesi 22

- [x] Setiap tabel di ERD punya satu bagian di data dictionary ini.
- [x] Setiap tabel punya tepat satu `PK`.
- [x] Setiap `FK` menyebut tabel dan kolom yang ditunjuk.
- [x] Kolom uang memakai `NUMBER(15,2)`, bukan `FLOAT`.
- [x] Kolom yang nilainya dibatasi (status, jenis, kategori) punya `CK` dengan daftar nilainya.
- [x] Setiap kolom punya satu contoh nilai simulasi.
