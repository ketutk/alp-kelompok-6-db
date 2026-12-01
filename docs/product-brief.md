## Project Brief

Smart Recurring & Subscription Hub

## WONDR SUBSYNC

## Prepared by:

Charles Pandurand (T073067)

I Ketut Krisna K. (T073072) 

Nindya Alita Rosalia (T073081)


## PROJECT BRIEF: WONDR SUBSYNC

Smart Recurring & Subscription Hub

| Nama Inisiatif | Wondr SubSync (Smart Recurring & Subscription Hub) |
| --- | --- |
| Platform BNI | Wondr by BNI (Mobile) & Wondr SubSync Operations Portal (Web) |
| Teknologi Utama | React Native (Mobile), React.js (Web), Node.js / Spring Boot (REST API Direct), Oracle DB |

## 1. Industri & Penyelarasan Strategis (Strategic Context)

Proyek ini berada dalam domain Perbankan Konsumer Digital (Consumer Digital Banking) dengan fokus utama pada Lifestyle Banking dan Manajemen Pengeluaran Rutin Nasabah. Inisiatif ini dirancang secara khusus untuk memperkuat proposisi nilai Wondr by BNI, aplikasi mobile perbankan unggulan BNI yang ditujukan bagi generasi muda produktif, profesional perkotaan, dan keluarga modern.

Secara strategis, inisiatif ini memperkokoh posisi BNI dalam mengamankan dana murah (CASA) dengan mencegah dana operasional nasabah berpindah ke dompet digital (e-wallet) pihak ketiga untuk membayar tagihan. Selain itu, proyek ini memaksimalkan perolehan Fee-Based Income (FBI) dari transaksi berulang serta memanfaatkan arsitektur Direct API yang menghubungkan perbankan secara aman dan langsung dengan penyedia layanan utilitas dan mitra digital global.

## 2. Latar Belakang & Identifikasi Masalah (Problem Statement)

Meskipun transaksi non-tunai di Indonesia tumbuh secara eksponensial, pengelolaan pengeluaran rutin nasabah masih mengalami gesekan finansial yang signifikan:

- Fragmentasi Ekstrem & Subscription Fatigue: Rata-rata profesional muda berlangganan 5 hingga 9 layanan digital (Spotify, Netflix, YouTube Premium, ChatGPT Plus, iCloud, gym) dan tagihan utilitas esensial (PLN, air, internet). Tidak adanya visibilitas terpadu membuat pengguna kesulitan melacak total pengeluaran bulanan.

- Ketiadaan Kontrol Transparan & Debet Siluman: Pada sistem auto-debit kartu tradisional (card- on-file), merchant menarik saldo secara sepihak tanpa konfirmasi awal yang transparan. Nasabah kerap terkejut saat saldo rekening terpotong secara mendadak.

- Kekakuan Notifikasi Pengingat: Setiap nasabah memiliki preferensi waktu yang berbeda dalam memantau keuangannya. Sebagian nasabah ingin diingatkan 3 atau 7 hari sebelumnya agar sempat mengecek saldo, sebagian ingin 1 hari sebelumnya, dan sebagian lainnya menginginkan kenyamanan auto-debit tanpa gangguan notifikasi sama sekali. Sistem perbankan konvensional saat ini tidak memberikan kebebasan kustomisasi ini.

- Beban Autentikasi Berulang vs. Keamanan: Meminta nasabah melakukan otorisasi biometrik setiap kali transaksi rutin terjadi setiap bulan akan merusak kenyamanan auto-debit, sementara tidak adanya verifikasi biometrik di awal pendaftaran menimbulkan celah sengketa otorisasi (dispute). Solusi ideal membutuhkan otorisasi biometrik berkekuatan hukum di awal, diikuti eksekusi otomatis tanpa friksi pada jadwal jatuh tempo.


- Jebakan 'Zombie Subscriptions' & Kenaikan Tarif Sepihak: Banyak nasabah tetap membayar biaya langganan bulanan untuk aplikasi yang sudah berbulan-bulan tidak digunakan, diperparah oleh merchant yang kerap menaikkan tarif langganan tanpa disadari oleh nasabah.

## 3. Target Pengguna (Target Users & Personas)

Sistem ini melayani dua segmen nasabah pada kanal mobile dan satu segmen pengguna internal bank pada portal web:

- Primary Consumer Mobile (Dimas Aditya - 26 th, Digital Native): Memiliki banyak langganan digital lifestyle & SaaS produktivitas. Membutuhkan kalender terpadu, otorisasi biometrik sekali di awal registrasi produk, pengaturan notifikasi pengingat yang fleksibel (misal H-3), serta sistem peringatan dini jika ada aplikasi yang sudah jarang digunakan (zombie subscription) atau jika terjadi kenaikan harga.

- Secondary Consumer Mobile (Ratna Sari - 34 th, Household Manager): Mengelola tagihan rutin keluarga (PLN, PDAM, Wi-Fi, BPJS). Memerlukan kemudahan registrasi satu kali dengan biometrik awal, opsi notifikasi sesuai jadwal gajian, dan kepastian seluruh fasilitas rumah tangga terbayar otomatis tepat waktu tanpa repot input nomor pelanggan setiap bulan.

- Internal Enterprise User Web (Budi Hartanto - 38 th, BNI Operations Admin): Memerlukan portal web untuk konfigurasi Direct API mitra biller, pemantauan kelancaran batch scheduler harian, penanganan antrean transaksi gagal (retry queue), dan audit data analitik perolehan Fee-Based Income.

## 4. Solusi & Proposisi Nilai (Proposed Solution & Value Proposition)

Wondr SubSync mentransformasikan fitur auto-debit pasif menjadi pusat kendali keuangan rutin yang cerdas, aman, dan dapat disesuaikan secara personal:

- Otorisasi Mandat Biometrik Awal (One-Time Initial Biometric Consent): Verifikasi biometrik (Fingerprint / Face ID) diwajibkan secara tegas HANYA pada saat pertama kali nasabah mengonfigurasi dan mengaktifkan autodebet untuk suatu produk layanan. Otorisasi ini mengikat mandat pembayaran secara sah di sistem perbankan. Setelah mandat aktif, pendebetan bulanan pada hari H dieksekusi secara otomatis oleh sistem tanpa interupsi biometrik berulang, menjaga pengalaman pengguna tetap mulus dan praktis.

- Kustomisasi Fleksibel Waktu Notifikasi Pengingat: Pengguna diberikan kendali penuh untuk menyetel waktu pengiriman notifikasi pengingat secara personal per produk maupun secara menyeluruh: dapat dipilih H-3 (default), H-7, H-5, H-1, atau dinonaktifkan sepenuhnya (tanpa notifikasi) bagi pengguna yang menginginkan auto-debit otomatis tanpa gangguan.

- Unified Subscription Calendar & Inactivity Detection: Menyajikan kalender visual terpadu pengeluaran rutin bulanan. Jika notifikasi diaktifkan, sistem memberikan actionable notification sebelum jatuh tempo yang menginformasikan nominal resmi, mendeteksi kenaikan tarif di luar kewajaran, serta menandai langganan yang jarang diakses (inactivity alert), lengkap dengan tombol satu-sentuhan untuk menjeda (pause) atau membatalkan langganan.

- Konektivitas Direct REST API Antar-Sistem: Interaksi antara core backend wondr SubSync dan sistem penyedia layanan luar (outer party) dihubungkan secara direct API, menjamin alur inquiry status tagihan dan eksekusi pembayaran berjalan cepat, terstandarisasi, dan andal.


- BNI Operations & Biller Management Portal (Web): Portal web operasional terpusat bagi admin internal BNI untuk mengelola katalog biller, konfigurasi biaya admin, pemantauan scheduler batch harian, eksekusi retry queue transaksi gagal, dan dasbor analitik FBI.

## 5. Tujuan & Indikator Keberhasilan (Goals & Metrics)

| Dimensi Dampak | Metrik Keberhasilan | Target Implementasi MVP |
| --- | --- | --- |
| Keterikatan Nasabah (Customer Engagement) | Tingkat Adopsi SubSync & Rasio Penggunaan Aktif | Minimal 60% pengguna terdaftar mengelola >3 produk tagihan/langganan rutin. |
| Efisiensi & Kepuasan Operasional | Tingkat Keberhasilan Eksekusi Auto-Debit Hari H | Tingkat keberhasilan pemotongan saldo >= 98.5% dengan nol sengketa otorisasi. |
| Pertumbuhan Finansial BNI | Fee-Based Income & Retensi Dana CASA Peningkatan volume transaksi biller | berkala sebesar 25% dan penurunan churn nasabah payroll. |

## 6. Ruang Lingkup Proyek (MVP Scope & Role Separation)

Pembagian arsitektur teknis dan batasan pengembangan minimum viable product (MVP) selama 30 hari:

| Platform | Teknologi | Fitur & Batasan Ruang Lingkup MVP |
| --- | --- | --- |
| Frontend Mobile | React Native | • Dasbor wondr SubSync & Kalender Visual Pengeluaran Rutin • Alur Registrasi Mandat Produk dengan Otorisasi Biometrik Awal • Pengaturan Preferensi Notifikasi per Produk (H-X hari atau Nonaktif) • Tampilan Actionable Notification & Deteksi Inactivity/Tarif • Tombol Aksi Mandat: Jeda (Pause), Lanjutkan, dan Batalkan Mandat |
| Frontend Web | React.js | • Portal Admin Operasional BNI terproteksi JWT & Role-Based Access Control • CRUD Manajemen Mitra Biller Direct API (Endpoint URL, Fee, Regex ID) • Dasbor Monitoring Scheduler Batch Eksekusi Harian & Tingkat Keberhasilan • Manajemen Antrean Transaksi Gagal (Retry Queue) • Dasbor Analitik Transaksi & Fee-Based Income (FBI) |
| Backend & Database | Node.js / Spring Boot + Oracle DB | • RESTful API Direct untuk kanal Mobile dan Web Admin • Modul Autentikasi JWT & Enkripsi Otorisasi Mandat Biometrik Awal • Background Cron Scheduler Harian (Trigger Notifikasi H-X & Auto-Debit Hari H) • Adapter Direct API ke simulasi endpoint sistem pihak luar |


## 7. Rencana Aksi & Roadmap Pengembangan Lanjutan (Action Plan)

Untuk menjamin ketepatan waktu penyelesaian MVP selama 30 hari bootcamp, inisiatif-inisiatif tingkat lanjut berikut dialokasikan ke dalam Action Plan (Phase 2):

- Smart 'Bill Pocket' Auto-Protection (Kantong Khusus Tagihan): Pengembangan sub-rekening khusus di wondr yang secara otomatis mengalokasikan (auto-sweeping) estimasi dana tagihan bulanan saat gaji masuk, sehingga dana tagihan tidak terpakai untuk transaksi harian.

- Integrasi Multi-Aggregator & Standarisasi Open Finance SNAP: Ekspansi konektivitas sistem menggunakan gateway aggregator komersial dan standar SNAP Bank Indonesia untuk membuka akses ke ratusan mitra baru dalam satu koneksi terpadu.

- Alternative Credit Scoring Berdasarkan Kepatuhan Pembayaran: Pemanfaatan data rekam jejak ketepatan pembayaran berkala sebagai skor kredit alternatif untuk penawaran fasilitas pembiayaan mikro atau peningkatan limit kartu kredit BNI.

## 8. Batasan & Dependensi Proyek (Assumptions & Dependencies)

- Koneksi Antar-Sistem (Direct API): Diasumsikan hubungan antara backend wondr SubSync dan pihak luar (outer party) berjalan melalui protokol Direct REST API terstandarisasi.

- Otorisasi Biometrik Sekali di Awal: Biometrik dieksekusi melalui sensor smartphone di aplikasi React Native pada saat aktivasi produk, menghasilkan token mandat otorisasi yang disimpan secara aman di backend. Eksekusi hari H tidak memerlukan interupsi biometrik ulang.

- Logika Notifikasi Fleksibel: Sistem scheduler membaca preferensi hari (H-X) yang disimpan per nasabah. Jika pengguna memilih 'Nonaktif', scheduler tidak akan memicu push notification dan langsung mengeksekusi pendebetan pada hari H.
