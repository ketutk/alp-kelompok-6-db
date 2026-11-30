# Smart Bill · ALP Database Group Kelompok 6

Ide: `Smart Bill (Manajemen Autodebet & Pengingat Tagihan)` · Tema: `Perbankan` · Awalan tabel: `K6_` · Anggota: `Kelompok 6 (Lita, Charles, Kris)`

Repo ini berisi database ALP group dari sesi 21-23, dipresentasikan di akhir sesi 24, lalu diserahkan ke pengajar backend (Node.js/Express). Titik awalnya folder starter ide dari instruktur (`docs/product-brief.md`, `docs/erd.drawio.png`, `docs/data-dictionary.md`). Semua data simulasi: kode bertanda `SIM`, email `example.com`, tanpa data nasabah atau data internal bank.

## Alur project

Hasil tiap sesi masuk ke repo ini, lalu repo diserahkan ke sesi backend:

```mermaid
---
config:
  look: classic
  flowchart:
    wrappingWidth: 260
---
flowchart LR
  s21["Sesi 21<br/>Tahap 1<br/>ERD + data dictionary"]
  s22["Sesi 22<br/>Tahap 2<br/>tabel + data contoh"]
  s23["Sesi 23<br/>Tahap 3<br/>laporan + index"]
  s24["Sesi 24<br/>16.00<br/>presentasi group"]
  be["Sesi backend<br/>Node.js/Express"]
  s21 -->|data dictionary| s22
  s22 -->|tabel + data| s23
  s23 -->|README + bukti cek| s24
  s24 -->|repo group| be
  style s21 fill:#1C4587,color:#fff,stroke:#1C4587
  style s22 fill:#F06634,color:#fff,stroke:#F06634
  style s23 fill:#1C4587,color:#fff,stroke:#1C4587
  style s24 fill:#F06634,color:#fff,stroke:#F06634
  style be fill:#1C4587,color:#fff,stroke:#1C4587
```

## Masalah dan pengguna

**Ide:** Fitur *Smart Bill* terpusat untuk mengelola autodebet tagihan rutin dan langganan, mengirim pengingat sebelum jatuh tempo/debet, serta menyatukan riwayat transaksi tagihan nasabah.

| Posisi ide | Isi |
| --- | --- |
| Jenis ide | Integrasi produk BNI yang sudah ada |
| Produk BNI yang dikaitkan | wondr by BNI (menu Bayar/Beli & rekening sumber dana BNI) |
| Titik integrasi di database | `K6_FUNDING_ACCOUNTS.account_number`, `K6_BILLER_CATALOG.biller_code`, serta `K6_SMART_BILL_TRANSACTIONS.execution_mode` (`AUTO_DEBIT` / `MANUAL_PAY`) dan `core_reference_no` |

Integrasi disimulasikan di database group dengan data `SIM`, tanpa API atau data nasabah sungguhan.

| Pengguna | Kebutuhan |
| --- | --- |
| Nasabah wondr by BNI | Mengatur jadwal autodebet bulanan, batas maksimum debet, pengingat sebelum tanggal debet, serta memantau riwayat tagihan terbayar/gagal dalam satu tempat |
| Operator / Admin internal | Memantau katalog mitra tagihan (`biller`), status eksekusi autodebet (`SUCCESS`, `FAILED_FUNDS`, `FAILED_LIMIT`, `FAILED_API`), serta rekonsiliasi nomor referensi transaksi |
| Auditor / Backend API | Mengakses data tervalidasi, laporan ringkasan, dan endpoint transaksi secara konsisten dengan kontrol peran |

## Fitur MVP

1. Login dengan role `ADMIN`, `OPERATOR`, `AUDITOR` melalui `K6_APP_USERS`.
2. Manajemen profil nasabah (`K6_WONDR_USERS`) dan rekening sumber dana (`K6_FUNDING_ACCOUNTS`) termasuk pengecekan saldo dan status rekening.
3. Katalog mitra tagihan (`K6_BILLER_CATALOG`) beserta kategori, jenis tagihan, biaya admin, dan dukungan autodebet.
4. Pengaturan jadwal autodebet (`K6_SMART_BILL_SCHEDULES`) meliputi tanggal debet (`1..28`), batas maksimum debet, hari pengingat, persetujuan nasabah, dan status jadwal.
5. Pengiriman dan pelacakan pengingat tagihan (`K6_BILL_REMINDERS`) sebelum tanggal debet (`H_MINUS_3`, `H_MINUS_1`, `LOW_BALANCE`).
6. Pencatatan dan riwayat eksekusi pembayaran/autodebet (`K6_SMART_BILL_TRANSACTIONS`) beserta nomor referensi inti dan status eksekusi.

## Cara menjalankan

1. Pastikan container `oracle-alp` jalan (`docker ps` menunjukkan `(healthy)`).
2. Buka `db/00-run-all.sql` di VS Code, pasang koneksi `KELOMPOK6 @ FREEPDB1`, tekan **F5**.
3. Hasil akhir: Isi dengan output ringkasan jumlah baris per tabel `K6_` setelah menjalankan `00-run-all.sql` (`K6_WONDR_USERS`, `K6_FUNDING_ACCOUNTS`, `K6_BILLER_CATALOG`, `K6_SMART_BILL_SCHEDULES`, `K6_BILL_REMINDERS`, `K6_SMART_BILL_TRANSACTIONS`, `K6_APP_USERS`).
4. Test aturan data: `db/03-test-invalid.sql`, **F5**. Semua perintah harus ditolak (`ORA-02290`, `ORA-00001`, `ORA-02292`).
5. Test transaksi: `db/06-transaksi.sql`, **F5**.

Isi folder `db/` dan urutan yang dipanggil `00-run-all.sql`:

```mermaid
---
config:
  look: classic
  flowchart:
    wrappingWidth: 260
---
flowchart TB
  run["00-run-all.sql · F5"]
  run -->|1| f01["01-ddl.sql<br/>tabel + constraint · sesi 22"]
  run -->|2| f02["02-seed.sql<br/>data contoh · sesi 22"]
  run -->|3| f04["04-test-data.sql<br/>test data · sesi 23"]
  run -->|4| f05["05-laporan.sql<br/>4 view · sesi 23"]
  run -->|5| f07["07-index.sql<br/>index · sesi 23"]
  subgraph sendiri["Dijalankan sendiri, tidak lewat 00-run-all.sql"]
    f03["03-test-invalid.sql<br/>harus ditolak · sesi 22"]
    f06["06-transaksi.sql<br/>COMMIT dan ROLLBACK · sesi 23"]
  end
  f04 ~~~ sendiri
  style sendiri fill:#EEF3FA,stroke:#1C4587,color:#1B3868
  style run fill:#1C4587,color:#fff,stroke:#1C4587
  style f01 fill:#1C4587,color:#fff,stroke:#1C4587
  style f02 fill:#1C4587,color:#fff,stroke:#1C4587
  style f04 fill:#F06634,color:#fff,stroke:#F06634
  style f05 fill:#F06634,color:#fff,stroke:#F06634
  style f07 fill:#F06634,color:#fff,stroke:#F06634
  style f03 fill:#1C4587,color:#fff,stroke:#1C4587
  style f06 fill:#F06634,color:#fff,stroke:#F06634
```

## ERD

![ERD](docs/erd.drawio.png)

| Relasi | Arti |
| --- | --- |
| `K6_WONDR_USERS 1:N K6_FUNDING_ACCOUNTS` | Satu nasabah wondr dapat memiliki satu atau lebih rekening sumber dana BNI |
| `K6_WONDR_USERS 1:N K6_SMART_BILL_SCHEDULES` | Satu nasabah dapat mengatur beberapa jadwal autodebet tagihan |
| `K6_FUNDING_ACCOUNTS 1:N K6_SMART_BILL_SCHEDULES` | Satu rekening sumber dana dapat membiayai beberapa jadwal autodebet |
| `K6_BILLER_CATALOG 1:N K6_SMART_BILL_SCHEDULES` | Satu mitra tagihan dapat terdaftar pada banyak jadwal autodebet nasabah |
| `K6_SMART_BILL_SCHEDULES 1:N K6_BILL_REMINDERS` | Satu jadwal autodebet dapat memicu beberapa notifikasi pengingat per periode tagihan |
| `K6_SMART_BILL_SCHEDULES 1:N K6_SMART_BILL_TRANSACTIONS` | Satu jadwal autodebet menghasilkan catatan riwayat eksekusi pembayaran/debet |
| `K6_FUNDING_ACCOUNTS 1:N K6_SMART_BILL_TRANSACTIONS` | Satu rekening sumber dana dapat terdebet pada banyak transaksi tagihan |
| `K6_BILLER_CATALOG 1:N K6_SMART_BILL_TRANSACTIONS` | Satu mitra tagihan menjadi tujuan pembayaran pada banyak transaksi |

## Aturan data penting

| Aturan | Constraint | Alasan bisnis |
| --- | --- | --- |
| Tanggal debet bulanan dibatasi tanggal 1–28 | `ck_k6_schedules_debit_day` | Menghindari ketidakkonsistenan jadwal pada bulan dengan jumlah hari kurang dari 30/31 (seperti Februari) |
| Batas maksimum debet harus lebih besar dari 0 | `ck_k6_schedules_max_limit` | Mencegah jadwal autodebet dibuat tanpa batas nominal positif yang jelas |
| Saldo rekening dan total debet tidak boleh negatif | `ck_k6_funding_accounts_balance`, `ck_k6_trx_total_debited` | Menjaga integritas saldo rekening agar tidak terjadi overdraft/saldo minus |
| Nomor referensi inti transaksi harus unik | `uq_k6_trx_core_ref` | Mencegah pencatatan ganda (*double posting*) untuk transaksi yang sama dari sistem inti |
| Kombinasi user, biller, dan nomor pelanggan unik | `uq_k6_schedules_user_biller_cust` | Mencegah duplikasi jadwal autodebet untuk tagihan yang sama pada satu nasabah |

## Peta fitur → tabel → query

| Fitur MVP | Tabel | Query / pola | Endpoint usulan |
| --- | --- | --- | --- |
| Login + role | `K6_APP_USERS` | `SELECT ... WHERE username = :u` | `POST /auth/login` |
| Daftar rekening sumber dana nasabah | `K6_FUNDING_ACCOUNTS`, `K6_WONDR_USERS` | `SELECT ... WHERE user_id = :user_id` | `GET /users/:userId/accounts` |
| Katalog biller pendukung autodebet | `K6_BILLER_CATALOG` | `SELECT ... WHERE is_autodebet_supported = 1 AND status = 'ACTIVE'` | `GET /billers` |
| Kelola jadwal autodebet | `K6_SMART_BILL_SCHEDULES` | `SELECT` / `INSERT` / `UPDATE` jadwal per `user_id` | `GET /schedules`, `POST /schedules`, `PATCH /schedules/:id` |
| Riwayat pengingat tagihan | `K6_BILL_REMINDERS`, `K6_SMART_BILL_SCHEDULES` | `SELECT ... WHERE schedule_id = :schedule_id` | `GET /schedules/:id/reminders` |
| Riwayat & eksekusi transaksi Smart Bill | `K6_SMART_BILL_TRANSACTIONS`, `K6_FUNDING_ACCOUNTS` | `SELECT` riwayat & transaksi `UPDATE` saldo + `INSERT` transaksi | `GET /transactions`, `POST /transactions/auto-debit` |

## Laporan untuk dashboard

Tempel hasil `SELECT * FROM k6_lap_ringkasan` setelah menjalankan `05-laporan.sql`, lalu sesuaikan tiga view berikut:

| View | Hasil |
| --- | --- |
| `K6_LAP_TANPA_PASANGAN` | Menampilkan nasabah simulasi tanpa jadwal autodebet (`CIF-SIM-004` dan/atau data `UJI` sesuai kondisi tabel) |
| `K6_CEK_VALIDASI` | 0 baris |
| `K6_QUERY_UTAMA` | Daftar transaksi `SUCCESS` pada rentang waktu yang difilter di view |

## Pertanyaan bisnis

| Pertanyaan | Dijawab oleh |
| --- | --- |
| Berapa total transaksi berhasil dan total nominal debet per kategori serta mitra tagihan (di luar data uji)? | `K6_LAP_RINGKASAN` (`k6_lap_ringkasan`) |
| Nasabah mana saja yang terdaftar tetapi belum memiliki jadwal autodebet aktif? | `K6_LAP_TANPA_PASANGAN` (`k6_lap_tanpa_pasangan`) |
| Apakah ada transaksi berstatus `SUCCESS` yang nilai `total_debited`-nya tidak sama dengan `bill_amount + admin_fee`? | `K6_CEK_VALIDASI` (`k6_cek_validasi`) |

## Bukti cek

| Cek | Skor |
| --- | --- |
| `cek-erd.mjs` (sesi 21) | Tempel skor `Subtotal otomatis` (mis. `XX / 80`) |
| `cek-lab.sql` sesi 22 | Tempel skor `Subtotal otomatis` (mis. `XX / 80`) |
| `cek-lab.sql` sesi 23 | Tempel skor `Subtotal otomatis` (mis. `XX / 80`) |
| `00-run-all.sql` dua kali berturut-turut | Tempel status `PASS` / hasil eksekusi 2x tanpa error |
| Plan query utama | cost `X` → `Y` (`INDEX RANGE SCAN` pada `K6_IDX_TRX_STATUS_EXEC_AT`) |

## Alur presentasi (5 menit)

1. Masalah, ide dan produk BNI yang dikaitkan, fitur MVP (30 detik).
2. ERD: entity pusat, relasi, tabel user + role, perubahan dari starter beserta alasannya, satu aturan data penting.
3. Demo: `00-run-all.sql`, satu perintah dari `03-test-invalid.sql`, view `k6_lap_ringkasan`.
4. Peta fitur: 2-3 endpoint pertama.

## Checklist sebelum presentasi

- [ ] `00-run-all.sql` jalan dua kali berturut-turut tanpa error, di laptop yang dipakai presentasi.
- [ ] ERD punya tabel user + role; ERD dan data dictionary sama dengan tabel di database.
- [ ] Bagian "Perubahan dari starter" di `docs/starter-changes.md` terisi.
- [ ] `03-test-invalid.sql` minimal 3 perintah ditolak, kode ORA dicatat di komentar.
- [ ] Empat view Lab 23 ada; `k6_cek_validasi` 0 baris.
- [ ] Bagian "Bukti cek" terisi.
- [ ] Posisi ide terhadap produk BNI terisi dan titik integrasinya ada di ERD.
- [ ] Semua bagian `TODO` di README terisi.