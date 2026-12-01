# wondr SubSync · ALP Database Group Kelompok 6

Ide: `wondr SubSync (Smart Recurring Hub — Manajemen Autodebet, Notifikasi H-X & Audit Transaksi)` · Tema: `Perbankan` · Awalan tabel: `K6_` · Anggota: `Kelompok 6 (Lita, Charles, Kris)`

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

**Ide:** Fitur *wondr SubSync (Smart Recurring Hub)* terpusat untuk mengelola mandat autodebet tagihan utilitas dan langganan digital dengan otorisasi biometrik awal, preferensi notifikasi pengingat H-X yang fleksibel, deteksi anomali (*price hike* & *zombie subscription*), serta audit trail riwayat transaksi dan antrean *retry*.

| Posisi ide | Isi |
| --- | --- |
| Jenis ide | Integrasi produk BNI yang sudah ada |
| Produk BNI yang dikaitkan | wondr by BNI (Mobile) & wondr SubSync Operations Portal (Web Admin BNI) |
| Titik integrasi di database | `K6_ACCOUNTS.account_number` & `balance`, `K6_BILLERS.biller_code` & `endpoint_url` (Direct REST API), serta `K6_TRANSACTION_LOGS.idempotency_key` dan `response_code` |

Integrasi disimulasikan di database group dengan data `SIM`, tanpa API atau data nasabah sungguhan.

| Pengguna | Kebutuhan |
| --- | --- |
| Nasabah wondr by BNI (`NASABAH`) | Mendaftarkan mandat autodebet bulanan dengan verifikasi biometrik awal, mengatur preferensi notifikasi H-X / mute, memantau deteksi kenaikan tarif atau langganan tidak aktif, serta melihat riwayat transaksi |
| Staf Operasional & Bisnis BNI (`ADMIN_OPS`, `ADMIN_BIZ`) | Mengelola katalog mitra biller Direct API (`FIXED` / `DYNAMIC`), memantau status eksekusi autodebet (`PENDING`, `SUCCESS`, `FAILED`, `RETRY_QUEUE`), serta analitik *Fee-Based Income* (`bni_fee`) |
| Backend API & Scheduler | Menjalankan job pengingat H-X, job eksekusi autodebet hari H, dan pencatatan log transaksi yang idempoten secara konsisten dengan kontrol peran |

## Fitur MVP

1. Autentikasi & RBAC terpadu (`NASABAH`, `ADMIN_OPS`, `ADMIN_BIZ`) melalui `K6_USERS`.
2. Manajemen rekening operasional nasabah (`K6_ACCOUNTS`) termasuk saldo riil (`balance >= 0`), mata uang, dan status rekening.
3. Katalog mitra biller Direct API (`K6_BILLERS`) beserta kategori (`STREAMING`, `UTILITIES`, `SAAS`, `TELCO`), sifat tagihan (`FIXED` / `DYNAMIC`), `bni_fee`, `merchant_fee`, dan `regex_validator`.
4. Pengaturan preferensi notifikasi personal (`K6_NOTIFICATION_PREFERENCES`) meliputi H-X (`days_before` 0..14), toggle *mute* (`is_enabled`), peringatan kenaikan tarif, dan peringatan ketidakaktifan.
5. Pendaftaran mandat autodebet (`K6_SUBSCRIPTION_MANDATES`) meliputi tanggal siklus (`1..31`), bukti token biometrik awal, status mandat, nominal terakhir terdeteksi, dan flag *zombie subscription* (`is_inactivity_flagged`).
6. Audit trail & antrean *retry* eksekusi autodebet (`K6_TRANSACTION_LOGS`) dilengkapi `idempotency_key` unik, `response_code`, `failure_reason`, dan `retry_count`.

## Cara menjalankan

1. Pastikan container `oracle-alp` jalan (`docker ps` menunjukkan `(healthy)`).
2. Buka `db/00-run-all.sql` di VS Code, pasang koneksi `KELOMPOK6 @ FREEPDB1`, tekan **F5**.
3. Hasil akhir: Isi dengan output ringkasan jumlah baris per tabel `K6_` setelah menjalankan `00-run-all.sql` (`K6_USERS`, `K6_BILLERS`, `K6_ACCOUNTS`, `K6_NOTIFICATION_PREFERENCES`, `K6_SUBSCRIPTION_MANDATES`, `K6_TRANSACTION_LOGS`).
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
| `K6_USERS 1:N K6_ACCOUNTS` | Satu pengguna (nasabah) dapat memiliki nol atau lebih rekening tabungan operasional BNI |
| `K6_USERS 1:1 K6_NOTIFICATION_PREFERENCES` | Satu nasabah memiliki paling banyak satu set preferensi notifikasi pengingat H-X / mute |
| `K6_USERS 1:N K6_SUBSCRIPTION_MANDATES` | Satu nasabah dapat membuat beberapa mandat autodebet untuk berbagai tagihan/langganan |
| `K6_ACCOUNTS 1:N K6_SUBSCRIPTION_MANDATES` | Satu rekening operasional dapat mendanai beberapa mandat autodebet |
| `K6_BILLERS 1:N K6_SUBSCRIPTION_MANDATES` | Satu mitra biller di katalog dapat didaftarkan pada banyak mandat autodebet nasabah |
| `K6_SUBSCRIPTION_MANDATES 1:N K6_TRANSACTION_LOGS` | Satu mandat autodebet mengeksekusi dan menghasilkan banyak catatan log transaksi / retry |

## Aturan data penting

| Aturan | Constraint | Alasan bisnis |
| --- | --- | --- |
| Tanggal siklus tagihan dibatasi 1–31 | `ck_k6_mandates_cycle` | Memastikan tanggal jatuh tempo bulanan valid sesuai kalender |
| Pengingat notifikasi H-X dibatasi 0–14 hari | `ck_k6_notif_days` | Memberi fleksibilitas pengingat (0 = Hari H hingga H-14) tanpa nilai tidak wajar |
| Saldo rekening tidak boleh negatif & nominal debet harus positif | `ck_k6_accounts_balance`, `ck_k6_tx_amount`, `ck_k6_tx_total` | Menjaga integritas saldo rekening agar tidak terjadi overdraft/saldo minus |
| Kunci idempotensi transaksi harus unik | `uq_k6_tx_idempotency` | Mencegah pendebetan ganda (*double debit*) saat terjadi gangguan jaringan atau retry |
| Kombinasi user, biller, dan ID pelanggan unik | `uq_k6_mandates_user_biller_ref` | Mencegah duplikasi mandat autodebet untuk layanan dan nomor pelanggan yang sama pada satu nasabah |

## Peta fitur → tabel → query

| Fitur MVP | Tabel | Query / pola | Endpoint usulan |
| --- | --- | --- | --- |
| Login + RBAC (`NASABAH`, `ADMIN_OPS`, `ADMIN_BIZ`) | `K6_USERS` | `SELECT ... WHERE email = :email` | `POST /auth/login` |
| Daftar rekening operasional nasabah | `K6_ACCOUNTS`, `K6_USERS` | `SELECT ... WHERE user_id = :user_id` | `GET /users/:userId/accounts` |
| Katalog biller Direct API | `K6_BILLERS` | `SELECT ... WHERE status = 'ACTIVE'` | `GET /billers`, `POST /admin/billers` |
| Preferensi notifikasi H-X / mute | `K6_NOTIFICATION_PREFERENCES` | `SELECT` / `UPDATE` berdasarkan `user_id` | `GET /users/:userId/notif-preferences`, `PUT /users/:userId/notif-preferences` |
| Kelola mandat autodebet & biometrik | `K6_SUBSCRIPTION_MANDATES` | `SELECT` / `INSERT` / `PATCH` per `user_id` | `GET /mandates`, `POST /mandates`, `PATCH /mandates/:id` |
| Eksekusi autodebet & audit trail | `K6_TRANSACTION_LOGS`, `K6_ACCOUNTS` | `SELECT` riwayat & transaksi `UPDATE` saldo + `INSERT` log | `GET /transactions`, `POST /transactions/auto-debit` |

## Laporan untuk dashboard

Tempel hasil `SELECT * FROM k6_lap_ringkasan` setelah menjalankan `05-laporan.sql`, lalu sesuaikan tiga view berikut:

| View | Hasil |
| --- | --- |
| `K6_LAP_TANPA_PASANGAN` | Menampilkan nasabah simulasi tanpa mandat autodebet (`CIF-SIM-004`) |
| `K6_CEK_VALIDASI` | 0 baris |
| `K6_QUERY_UTAMA` | Daftar log transaksi `SUCCESS` pada rentang waktu yang difilter di view (`2026-03-01` s/d `< 2026-04-01`) |

## Pertanyaan bisnis

| Pertanyaan | Dijawab oleh |
| --- | --- |
| Berapa total transaksi berhasil, total nominal debet, dan total *Fee-Based Income* BNI per kategori serta biller (di luar data uji)? | `K6_LAP_RINGKASAN` (`k6_lap_ringkasan`) |
| Nasabah mana saja yang terdaftar tetapi belum memiliki mandat autodebet aktif? | `K6_LAP_TANPA_PASANGAN` (`k6_lap_tanpa_pasangan`) |
| Apakah ada transaksi berstatus `SUCCESS` yang nilai `total_debited`-nya tidak sama dengan `amount + fee_amount`? | `K6_CEK_VALIDASI` (`k6_cek_validasi`) |

## Bukti cek

| Cek | Skor |
| --- | --- |
| `cek-erd.mjs` (sesi 21) | Tempel skor `Subtotal otomatis` (mis. `XX / 80`) |
| `cek-lab.sql` sesi 22 | Tempel skor `Subtotal otomatis` (mis. `XX / 80`) |
| `cek-lab.sql` sesi 23 | Tempel skor `Subtotal otomatis` (mis. `XX / 80`) |
| `00-run-all.sql` dua kali berturut-turut | Tempel status `PASS` / hasil eksekusi 2x tanpa error |
| Plan query utama | cost `X` → `Y` (`INDEX RANGE SCAN` pada `K6_IDX_TX_STATUS_EXEC_AT`) |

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
