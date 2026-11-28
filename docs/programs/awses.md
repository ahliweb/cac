# AhliWeb Software Engineering Standard (AWSES) — Panduan Belajar Rekayasa Perangkat Lunak

- **Version:** v0.2.1
- **Last updated:** 2026-11-29
- **Status:** **DRAF — materi pengayaan publik, belum ditinjau sebagai modul atau silabus program.**
- **Penyusun:** Tim Riset AhliKoding.com — AhliWeb.com.
- **Lingkup:** pembelajaran umum, netral bahasa pemrograman, framework, cloud dan penyedia AI. Bukan standar nasional/internasional, sertifikasi, atau pernyataan kepatuhan. Tidak mengubah silabus yang disetujui.
- **Changelog:**
  - v0.2.1 (2026-11-29): tautan ke pemetaan per program dan modul `awses-pemetaan.md` di bagian 11 (issue #304).
  - v0.2.0 (2026-11-29): tambah tiga pelajaran lanjutan (bagian 8–10): rate limiting sadar identitas, modular monolith, dan desain/spesifikasi berbantuan AI; bagian peta, latihan dan bacaan dinomori ulang menjadi 11–13 (issue #311).
  - v0.1.0 (2026-11-28): panduan konseptual, peta jenjang, contoh, latihan dan rubrik (issue #302).

## 1. Apa itu AWSES?

AWSES adalah kerangka belajar untuk memahami pengembangan perangkat lunak dari masalah nyata sampai pemeliharaan dan penghentian. Perangkat lunak yang baik bukan hanya dapat dijalankan: ia menyelesaikan kebutuhan manusia, menjaga data, dapat diuji, dan dapat dirawat. AI dapat membantu merancang, menulis, menjelaskan dan meninjau kode, tetapi manusia tetap bertanggung jawab atas keputusan dan hasil. Kerangka ini merupakan sintesis pedagogis AhliWeb; urutan berikut adalah pilihan desain pembelajaran, bukan mandat ISO.

| Prinsip | Arti dalam bahasa sehari-hari | Bukti belajar |
| --- | --- | --- |
| Human-centered | Kenali orang yang memakai sistem | Wawancara simulasi dan hasil uji kegunaan |
| Business process-driven | Pahami cara pekerjaan dilakukan | SOP dan diagram keputusan |
| Specification-driven | Nyatakan apa yang harus benar | Kebutuhan tunggal dan tes penerimaan |
| Domain-driven | Pahami aturan dan batas tanggung jawab | Model domain, invariant, pemilik data |
| Contract-first | Sepakati cara komponen berkomunikasi | Kontrak API, contoh dan mock |
| DevSecOps | Periksa kualitas dan keamanan sejak awal | Tes otomatis, review dan catatan risiko |
| Evidence-driven | Jangan menyebut selesai tanpa bukti | Hasil tes, revisi, laporan |
| AI-assisted, human-governed | Gunakan AI dengan batas dan evaluasi | Catatan penggunaan, verifikasi, persetujuan manusia |

## 2. Hasil belajar

Setelah materi pengayaan tingkat lanjut, peserta dapat menjelaskan delapan prinsip; menyusun satu kebutuhan terukur dari masalah; merancang proses, UX, data, akses dan kontrak yang konsisten; menguji jalur normal dan negatif; menjelaskan bukti keputusan siap implementasi dan siap rilis; mendemonstrasikan proyek kecil dan mempertanggungjawabkan kode tanpa bantuan AI. Untuk pemula, cukup menjelaskan masalah, langkah, aturan, cara menguji dan memperbaiki. Durasi/SKS/jam belajar ditentukan oleh program pengadopsi, bukan panduan ini.

## 3. Peta proses 18 langkah

```mermaid
flowchart TD
  A["1–2: Visi, masalah, kebutuhan pengguna"] --> B["3: Keamanan dan privasi awal"]
  B --> C["4: Prototipe dan evaluasi UX"]
  C --> D["5: Model data"]
  D --> E["6: Aturan akses"]
  D --> F["7: Proses dan algoritme"]
  E --> G["8: Kontrak dan mock"]
  F --> G
  G --> H{"9: Siap dikerjakan?"}
  H -->|Belum| A
  H -->|Ya| I["10: Tugas kecil"]
  I --> J["11: Implementasi dan tes per bagian"]
  J --> K["12: Review dan integrasi kontinu"]
  K --> L["13–14: Latihan rilis dan penerimaan pengguna"]
  L --> M{"15: Siap dirilis?"}
  M -->|Belum| K
  M -->|Ya| N["16–17: Rilis dan verifikasi"]
  N --> O["18: Pantau, pelajari, perbaiki"]
  O --> A
```

Panah menyatakan ketergantungan dan putaran pembelajaran, bukan proses sekali jalan yang kaku. Langkah 6 dan 7 dapat berjalan paralel. Untuk sistem tanpa UI, evaluasi antarmuka pengguna CLI atau konsumen API. Untuk latihan kelas, rilis berarti demo lokal, bukan layanan internet publik. Pengujian, keamanan dan review berlangsung sepanjang siklus.

| No. | Pertanyaan | Contoh keluaran |
| ---: | --- | --- |
| 1 | Mengapa sistem dibuat dan apa batasnya? | Blueprint, diagram konteks, tujuan mutu |
| 2 | Apa yang pengguna perlu lakukan? | PRD, kebutuhan atomik, SOP awal |
| 3 | Apa yang bisa salah, data apa yang perlu dilindungi? | Threat model, klasifikasi, penilaian privasi |
| 4 | Apakah calon pengguna memahami cara menggunakannya? | Wireframe, prototipe, catatan evaluasi |
| 5 | Apa yang perlu disimpan dan dihubungkan? | ERD, kamus data, retensi dan migrasi |
| 6 | Siapa boleh melihat atau melakukan apa? | Matriks akses dan pengujian penolakan |
| 7 | Bagaimana aturan bisnis dijalankan? | SOP, BPMN bila berguna, state machine, invariant |
| 8 | Bagaimana komponen bertukar informasi? | Kontrak API/event jika relevan, contoh/mock |
| 9 | Apakah rancangan konsisten dan cukup siap? | Review lintas spesifikasi, keputusan DoR |
| 10 | Bagaimana pekerjaan dibagi agar dapat diperiksa? | Issue kecil, dependensi, kriteria penerimaan |
| 11 | Bagaimana sistem dibangun dan diuji? | Frontend/konsumen terhadap mock, backend, integrasi E2E |
| 12 | Apakah perubahan ditinjau dan diuji bersama? | PR, hasil CI, dokumentasi dan review |
| 13 | Apakah cara rilis telah dilatih secara aman? | Lingkungan uji terisolasi, dry-run, latihan pemulihan |
| 14 | Apakah pengguna menerima hasilnya? | UAT atau demonstrasi dengan skenario nyata/sintetis |
| 15 | Apakah bukti cukup untuk rilis yang direncanakan? | Go/No-Go, checklist keamanan dan rollback |
| 16 | Bagaimana versi dipasang atau didemokan? | Catatan rilis, versi dan prosedur |
| 17 | Apakah versi tersebut benar-benar berfungsi? | Smoke test, verifikasi hasil dan data |
| 18 | Apa yang dipelajari dan apa yang harus diperbaiki? | Metrik, retrospektif, maintenance, rencana penghentian |

**Tailoring:** proyek kecil dapat menggunakan satu halaman kebutuhan, sketsa, tabel aturan dan checklist; proyek multiaktor atau berisiko tinggi membutuhkan spesifikasi lebih rinci. Fondasi yang stabil (arsitektur, keputusan, keamanan) dapat dipakai ulang; setiap fitur dikembangkan sebagai slice kecil dari kebutuhan sampai verifikasi. Jangan memaksakan diagram database untuk aplikasi tanpa penyimpanan atau API untuk aplikasi tanpa antarmuka layanan. Catat alasan bila artefak tidak relevan. Sebaliknya, jangan menghilangkan kontrol yang relevan hanya karena proyek kecil. UI-first dan contract-first adalah teknik untuk mengurangi ketidakpastian, bukan hukum universal: domain dan keamanan membatasi UI, integrasi dini menguji asumsi.

## 4. Kamus artefak

| Istilah | Kegunaan |
| --- | --- |
| PRD / SRS | Kebutuhan produk dan kebutuhan perangkat lunak, bukan daftar teknologi semata |
| SOP / BPMN | Prosedur manusia; BPMN adalah notasi untuk memodelkan aktivitas, peran dan keputusan |
| SDD / ADR | Desain sistem dan alasan keputusan arsitektur |
| ERD / kamus data | Entitas, relasi, atribut, pemilik dan aturan penyimpanan |
| RBAC / ABAC / RLS | Akses menurut peran, atribut/konteks, dan kebijakan tingkat baris bila didukung database |
| ALG / invariant | Aturan domain, kondisi yang harus selalu benar, termasuk saat gagal atau berulang |
| OpenAPI / AsyncAPI | Deskripsi antarmuka HTTP dan antarmuka pesan/event; tidak wajib untuk semua jenis aplikasi |
| UX/UI / UXT | Rancangan pengalaman dan hasil evaluasi kegunaan |
| RTM / test case | Keterlacakan kebutuhan, risiko, desain, implementasi dan hasil pengujian |
| DoR / DoD | Kriteria siap dikerjakan / kriteria pekerjaan benar-benar selesai |
| CI / CD | Integrasi dan delivery berkelanjutan; deployment bukan selalu otomatis |
| SLO / rollback | Tujuan tingkat layanan terukur / cara kembali ke keadaan aman |

## 5. Contoh berjalan: aplikasi peminjaman alat kelas (sintetis)

**Masalah:** petugas meminjamkan alat praktik, tetapi pencatatan kertas kadang mencatat satu alat kepada dua peminjam. Gunakan kode ALAT-001 dan ANGGOTA-DEMO, bukan nama siswa, nomor identitas, foto atau data nyata.

**Kebutuhan:** REQ-001: Sistem harus mencegah dua pinjaman aktif untuk alat yang sama. REQ-002: Sistem harus menolak pencatatan pinjaman oleh pengguna tanpa izin. REQ-003: Sistem harus memperlihatkan alasan penolakan yang tidak membuka data peminjam lain. Tiap kalimat memiliki satu hasil yang dapat diperiksa.

```mermaid
flowchart TD
  A["Petugas memilih alat dan anggota demo"] --> B{"Akses diizinkan?"}
  B -->|Tidak| X["Tolak dan catat kejadian sesuai kebutuhan"]
  B -->|Ya| C{"Alat tersedia?"}
  C -->|Tidak| Y["Tolak: alat tidak tersedia"]
  C -->|Ya| D["Catat pinjaman dalam transaksi"]
  D --> E{"Konflik serentak?"}
  E -->|Ya| Y
  E -->|Tidak| F["Tampilkan bukti pinjaman"]
```

Ketersediaan awal bukan jaminan pada saat pencatatan. Pemeriksaan dan penulisan harus dijaga secara atomik (misalnya constraint unik bersyarat atau penguncian yang dirancang sesuai penyimpanan). Menyembunyikan tombol bukan pengganti pemeriksaan izin di server.

```mermaid
erDiagram
  ALAT ||--o{ PINJAMAN : dipinjam
  ANGGOTA_DEMO ||--o{ PINJAMAN : meminjam
  ALAT {
    string id PK
    string label
  }
  ANGGOTA_DEMO {
    string id PK
  }
  PINJAMAN {
    string id PK
    string alat_id FK
    string anggota_id FK
    string status
  }
```

ERD ini konseptual. Invariant: maksimal satu PINJAMAN dengan status AKTIF untuk tiap alat; status dikembalikan tidak boleh kembali aktif tanpa transaksi baru. Pemilik data menetapkan lifecycle; contoh tidak menyimpan identitas nyata. Jika memakai banyak organisasi, uji isolasi dan scope akses; contoh lokal satu organisasi tidak mengklaim multi-tenant.

| Role demo | Melihat ketersediaan | Membuat pinjaman | Mengembalikan |
| --- | --- | --- | --- |
| Petugas | Ya | Ya, sesuai scope | Ya, sesuai scope |
| Pengunjung | Ya, tanpa identitas peminjam | Tidak | Tidak |

**Kontrak ilustratif:** POST /loans menerima `toolId` dan `memberId` sintetis, mengembalikan 201 bila tercatat, 403 bila tidak berizin, 409 bila alat tidak tersedia. Otorisasi di server, input divalidasi; idempotency key yang sama untuk payload sama menghasilkan hasil yang konsisten, pemakaian ulang dengan payload berbeda ditolak. Ini bukan spesifikasi endpoint produksi. Buat mock dari kontrak yang dipilih bila mengimplementasikan aplikasi web; pada latihan unplugged, kartu status berperan sebagai simulator.

| REQ | Proses / desain | Data dan kontrol | Bukti uji |
| --- | --- | --- | --- |
| REQ-001 | SOP-001, UI-001 | ALG-001, TBL-LOAN, API-001 | TST-001 normal, TST-002 serentak, TST-003 retry |
| REQ-002 | SOP-001, UI-001 | PERM-001, THR-001, API-001 | TST-004 akses ditolak |
| REQ-003 | UI-002 | THR-002, API-001 | TST-005 pesan aman |

| Tes | Given | When | Then |
| --- | --- | --- | --- |
| TST-001 | Alat tersedia, petugas berizin | Pinjam | Satu pinjaman aktif |
| TST-002 | Dua petugas memilih satu alat | Permintaan serentak | Tepat satu berhasil, tidak ada dua pinjaman aktif |
| TST-003 | Permintaan sudah tercatat | Retry dengan key/payload sama | Tidak ada pinjaman tambahan |
| TST-004 | Pengunjung tanpa izin | Panggil operasi langsung | Ditolak; data tidak berubah |
| TST-005 | Alat sudah dipinjam | Pengunjung meminta informasi | Tidak membocorkan identitas atau detail privat |

Status seluruh tes di atas: **NOT_RUN**. Tabel adalah rencana uji, bukan laporan hasil. Buat prototipe dua layar (daftar alat dan hasil pinjam), minta teman berperan sebagai petugas tanpa mencatat identitas, perbaiki label yang membingungkan. Untuk demo, siapkan salinan sintetis, latih pemulihan, jalankan tes dan simpan hasil yang benar-benar didapat.

## 6. Dua gerbang dan bukti

| Gate 9: siap dikerjakan | Gate 15: siap dirilis/didemokan |
| --- | --- |
| Kebutuhan tunggal, dapat diuji dan relevan | Tes yang diperlukan benar-benar dijalankan |
| UX/consumer, proses, data, akses, aturan dan kontrak cocok | Kasus gagal, izin dan keamanan diverifikasi |
| Risiko, privasi dan kebutuhan pemulihan dibahas | Pengguna menerima hasil sesuai konteks |
| Tes penerimaan dirancang, N/A beralasan | Prosedur rollback/restore dilatih pada artefak terkait |
| Reviewer memeriksa, blocker dikembalikan ke sumbernya | Versi, laporan, keputusan manusia dan masalah tersisa tercatat |

Contoh catatan mesin-baca **ilustratif** (tidak memerlukan alat khusus):

```yaml
slice: CAP-LOAN
requirement: REQ-001
algorithm: ALG-001
tests:
  - id: TST-002
    status: NOT_RUN
    evidence: null
gate9: pending
gate15: pending
```

Bukti harus menghubungkan artefak dan versi yang benar dengan hasil, tanggal, lingkungan uji, expected/actual dan reviewer yang relevan. Jangan mengubah NOT_RUN menjadi PASS karena AI mengatakan kodenya benar. Jika spesifikasi berubah, ulangi pemeriksaan yang terdampak.

## 7. AI dalam rekayasa dan AI sebagai fitur

| AI untuk membangun software | AI sebagai fitur software |
| --- | --- |
| Menjelaskan konsep, mengusulkan rancangan/tes, membantu review | Menjawab pertanyaan, mengklasifikasi atau menyarankan tindakan bagi pengguna |
| Peserta harus bisa menjelaskan dan menguji kode sendiri | Tentukan intended use, data, evaluasi, fallback, batas dan persetujuan manusia |
| Jangan masukkan rahasia/data nyata; jangan menjalankan tool atau patch tanpa memahami | Cegah kebocoran data, prompt injection dan aksi tanpa izin; uji keluaran keliru |
| Periksa sumber, lisensi, dependency dan hasil tes | Keputusan berisiko atau berdampak penting memerlukan manusia sesuai konteks |

Pagar belajar mengikuti silabus masing-masing: TK/SD tanpa alat AI generatif untuk murid; SMP demonstrasi guru tanpa akun murid, asesmen tanpa AI; SMA penggunaan sesuai aturan etik dan tingkat izin tugas; kuliah/dewasa ikuti kebijakan AI yang berlaku (log penggunaan, wawancara kode, ujian praktik tanpa AI). Jangan memakai AI untuk kontes yang melarangnya. Untuk latihan AI yang diizinkan, gunakan input sintetis, batasi scope, periksa patch dan sumber, catat pemakaian secara minimal tanpa identitas. Jika kemampuan tool tidak terbukti, hentikan aksi berisiko. Lihat [riset AI dalam rekayasa perangkat lunak](../riset/ai-rekayasa-perangkat-lunak.md) dan [peta program](README.md). Tidak ada kewajiban membeli layanan AI atau membuat akun bagi anak.

## 8. Pelajaran lanjutan: pembatasan laju (rate limiting) yang sadar identitas

Pelajaran ini untuk jenjang lanjut (kuliah, dewasa, proyek SMA bila izin tugas sesuai). Tujuannya: membatasi pemakaian sumber daya tanpa menghukum pengguna yang sah dan tanpa membuka data pengguna lain. Ia melanjutkan REQ-002 dan REQ-003 pada bagian 5.

**Mengapa penting.** Tanpa batas, satu klien (sengaja atau karena bug) dapat menghabiskan CPU, memori, kuota pihak ketiga atau biaya; ini dikenal sebagai konsumsi sumber daya tanpa batas ([OWASP API Security 2023, API4](https://api-security.owasp.org/editions/2023/en/0xa4-unrestricted-resource-consumption/)). Pembatasan laju juga tidak sama dengan autentikasi atau otorisasi: ia mengendalikan *seberapa banyak*, bukan *siapa boleh*.

**Kasus sintetis: API perpustakaan sekolah.** Tiga operasi dengan bobot (cost) berbeda, semua data sintetis:

| Operasi | Bobot | Alasan |
| --- | ---: | --- |
| GET /books/search | 1 | Murah, hanya membaca |
| POST /loans | 5 | Menulis dan menjaga invariant (bagian 5) |
| GET /reports/export | 20 | Mahal, memindai banyak baris |

Kuota dasar: ember (bucket) berkapasitas C = 60 token, pengisian r = 1 token per detik, ember awal penuh. Operasi memakai token sesuai bobot; token tidak melebihi C.

**Memilih algoritme.**

| Algoritme | Cara kerja singkat | Kekuatan | Kelemahan |
| --- | --- | --- | --- |
| Fixed window | Hitung per jendela tetap (mis. per menit), reset di batas jendela | Sederhana, memori kecil | Lonjakan di batas jendela: 60 permintaan pada 00:59 dan 60 pada 01:01 = 120 dalam 2 detik |
| Sliding window (log atau pendekatan berbobot) | Hitung permintaan dalam W detik terakhir | Tidak ada lonjakan di batas jendela | Log menyimpan satu catatan per permintaan; versi pendekatan tidak persis |
| Token bucket | Token terisi tetap, dipakai per operasi | Mengizinkan burst sampai C, laju jangka panjang r, mudah diberi bobot | Perlu menyimpan token dan waktu isi terakhir; parameter C dan r harus dibenarkan |

Tidak ada algoritme terbaik universal; pilihan bergantung pada tujuan (melindungi backend, keadilan, kemudahan menjelaskan ke klien) dan biaya penyimpanan. Catat alasan pilihan di ADR.

**Identitas: kunci apa yang dibatasi?** Alamat IP bukan identitas orang. Banyak pengguna dapat berbagi satu alamat publik (misalnya jaringan sekolah di belakang NAT) dan satu pengguna dapat berganti alamat; konsekuensinya diuraikan di [RFC 6269](https://www.rfc-editor.org/rfc/rfc6269). Rancangan berlapis:

- operasi terautentikasi: kunci utama per akun (atau per kunci API) dan per kelas operasi;
- operasi tanpa autentikasi (masuk, pendaftaran): kunci per IP, dengan batas lebih longgar agar satu jaringan bersama tidak terkunci seluruhnya, ditambah batas global sebagai pengaman;
- header seperti `X-Forwarded-For` hanya dipercaya bila berasal dari proxy yang dikenal; selain itu pemanggil dapat memalsukannya;
- privasi: simpan kunci dalam bentuk ter-hash bila memungkinkan, retensi singkat, dan jangan mencatat identitas lebih dari yang perlu untuk penegakan.

**Konkurensi.** Pola baca-ubah-tulis yang tidak atomik rusak saat paralel: dua permintaan membaca hitungan 59, keduanya menulis 60, keduanya diizinkan, padahal batas 60 sudah tercapai pada permintaan pertama. Penghitungan harus atomik (operasi inkremen atomik, compare-and-set, atau transaksi pada penyimpanan yang dipakai). Pada banyak simpul, pembatas lokal murni dapat melampaui batas global; pendekatan terdistribusi menukar ketepatan dengan biaya koordinasi, dibahas pada [Raghavan dkk., 2007](https://doi.org/10.1145/1282380.1282419). Tentukan dan catat toleransi lonjakan yang dapat diterima.

**Respons dan percobaan ulang.** Penolakan memakai HTTP 429 ([RFC 6585](https://www.rfc-editor.org/rfc/rfc6585)); respons dapat menyertakan header `Retry-After` (semantiknya di [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110)) berisi detik tunggu. Badan respons tidak boleh membocorkan pemakaian atau identitas pengguna lain. Klien yang baik menunggu sesuai `Retry-After`, memakai backoff eksponensial dengan jitter bila header tidak ada, dan membatasi jumlah percobaan. Percobaan ulang aman hanya bila operasinya idempoten: `POST /loans` memakai idempotency key (bagian 5) agar retry setelah timeout tidak membuat pinjaman ganda. Penolakan harus terjadi **sebelum** efek samping apa pun. Putuskan dan dokumentasikan juga perilaku saat penyimpanan pembatas gagal: *fail-open* (layanan tetap melayani, risiko penyalahgunaan) atau *fail-closed* (aman, tetapi layanan berhenti); pilihannya bergantung pada risiko operasi.

| Tes (rencana) | Given | When | Then | Status |
| --- | --- | --- | --- | --- |
| RL-001 | Ember penuh | 12 POST /loans bersamaan waktu | Dua belas diterima, ember 0 | NOT_RUN |
| RL-002 | Ember 0 | Permintaan ke-13 | 429 dengan `Retry-After: 5` | NOT_RUN |
| RL-003 | Dua akun, satu IP | Akun A habis kuota | Akun B tetap dilayani pada operasi terautentikasi | NOT_RUN |
| RL-004 | Hitungan 59 | Dua permintaan paralel | Tepat satu diterima | NOT_RUN |
| RL-005 | Respons 429 | Periksa badan | Tidak ada identitas atau pemakaian pengguna lain | NOT_RUN |

Tabel adalah rencana uji, bukan laporan hasil.

**Latihan** (data sintetis, simulasi lokal, tanpa menguji sistem nyata):

1. **Hitung kuota.** Ember penuh (C = 60, r = 1/detik). Seorang klien mengirim 12 `POST /loans` pada t = 0. Berapa token tersisa dan pada detik ke berapa permintaan ke-13 dapat diterima? Berapa detik tunggu bila yang diminta `GET /reports/export`? (Petunjuk: waktu tunggu = kekurangan token dibagi r, dibulatkan ke atas.)
2. **Telusuri pengisian token.** Ember berisi 10 token pada t = 0. Pada t = 0 masuk operasi bobot 5; pada t = 3 masuk operasi bobot 20. Tuliskan token(t) = min(C, token(t₀) + r·(t − t₀)) di tiap langkah, putuskan diterima atau ditolak dan isi `Retry-After`.
3. **Dua akun satu IP.** Rancang kunci pembatas untuk 30 akun di belakang satu NAT. Jelaskan apa yang terjadi bila kunci hanya per IP, hanya per akun, dan berlapis; sebut satu serangan yang masih tersisa pada tiap rancangan.
4. **Race penghitung.** Gambar tabel interleaving dua utas pada penghitung baca-ubah-tulis yang menghasilkan hitungan melebihi batas, lalu perbaiki dengan operasi atomik dan jelaskan mengapa perbaikan itu cukup (atau tidak cukup) pada banyak simpul.
5. **Rancang keadilan.** Ekspor laporan bobot 20 jangan sampai membuat peminjaman bobot 5 terhenti bagi semua orang. Usulkan ember terpisah per kelas operasi dan batas konkurensi untuk ekspor; jelaskan trade-off-nya.

**Rubrik** (0–3 per aspek, total 15, hanya untuk latihan ini):

| Aspek | Bukti untuk skor 3 |
| --- | --- |
| Kebenaran (correctness) | Hitungan token dan waktu tunggu benar, interleaving race benar |
| Keamanan | Batas ada untuk operasi tanpa autentikasi; header proxy tidak dipercaya buta; perilaku fail-open atau fail-closed dibenarkan |
| Privasi | Kunci dan log seminimal mungkin; respons tidak membocorkan pengguna lain |
| Bukti | Jejak hitungan dan hasil simulasi yang benar-benar dijalankan; tes tidak diberi status PASS tanpa dijalankan |
| Keterbatasan | Menyebut batas rancangan (NAT, jam antar simpul, penyalahgunaan dengan banyak akun) dan apa yang tidak diuji |

## 9. Pelajaran lanjutan: modular monolith

Pelajaran ini untuk jenjang lanjut. Pertanyaan intinya: kapan satu unit pemasangan (deployable) yang tersusun dari modul berbatas jelas sudah cukup, dan bagaimana memastikan batas itu nyata, bukan sekadar nama folder.

**Gagasan dasar.** Parnas menunjukkan bahwa modul sebaiknya dipisah menurut keputusan desain yang disembunyikan (information hiding), bukan menurut urutan langkah pemrosesan ([Parnas, 1972](https://doi.org/10.1145/361598.361623)). Di modular monolith, modul berjalan dalam satu proses dan sering satu basis data, tetapi hanya berkomunikasi lewat **kontrak publik**; implementasi dan tabelnya tersembunyi. Tinjauan pustaka tentang arsitektur ini di lingkungan cloud tersedia pada [Al-Qora'n dan Al-Said Ahmad, 2025](https://doi.org/10.3390/fi17110496); dalam materi ini ia dirujuk sebagai bacaan, bukan sebagai bukti bahwa pola tertentu selalu unggul.

**Kasus sintetis: perpustakaan sekolah.** Tiga modul:

| Modul | Tanggung jawab | Pemilik data |
| --- | --- | --- |
| Katalog | Judul, eksemplar, ketersediaan | Tabel `judul`, `eksemplar` |
| Peminjaman | Mencatat pinjam dan kembali, aturan masa pinjam | Tabel `pinjaman`, `outbox` |
| Notifikasi | Pengingat jatuh tempo (data sintetis, tanpa identitas nyata) | Tabel `pengingat` |

Aturan: satu tabel punya tepat satu modul pemilik; hanya pemilik yang menulis. Modul lain meminta lewat port publik, misalnya `KatalogPort.cekKetersediaan(eksemplarId)` dan `KatalogPort.tandaiDipinjam(eksemplarId)`. Kontrak mendeskripsikan perilaku (masukan, keluaran, kesalahan), bukan struktur tabel.

**DAG rancangan vs dependensi nyata.** Rancangan menyatakan arah dependensi: Peminjaman → Katalog, dan Notifikasi bereaksi pada kejadian dari Peminjaman. Dependensi nyata dibaca dari kode dan SQL. Periksa apakah keduanya sama:

```text
rancangan : Peminjaman -> Katalog ;  Notifikasi <- (kejadian) Peminjaman
nyata     : Peminjaman -> Katalog
            Katalog    -> Peminjaman   (SQL JOIN ke tabel pinjaman untuk "jumlah dipinjam")
            Peminjaman -> Notifikasi   (panggilan langsung kirimPengingat)
            Notifikasi -> Peminjaman   (membaca tabel pinjaman untuk jatuh tempo)
```

Dependensi nyata membentuk siklus (Katalog ↔ Peminjaman, Peminjaman ↔ Notifikasi): modul tidak dapat diubah, diuji atau dipisah sendiri. Perbaikan lazim: Katalog menyimpan model baca sendiri yang diperbarui dari kejadian, dan Notifikasi menerima kejadian alih-alih membaca tabel milik modul lain.

**Foreign key selektif.** Foreign key di dalam satu modul menjaga integritas dan dianjurkan. Foreign key **lintas modul** pada satu basis data menjaga konsistensi tetapi mengikat skema dua modul dan mempersulit pemisahan di kemudian hari. Pilihan umum: simpan hanya ID, validasi lewat port saat menulis, dan lakukan rekonsiliasi berkala. Apa pun yang dipilih, catat sebagai keputusan sadar di ADR.

**Kejadian dan outbox.** Agar "pinjaman tercatat" dan "kejadian terkirim" tidak saling meninggalkan, tulis baris pinjaman dan baris `outbox` **dalam satu transaksi**; proses terpisah membaca outbox dan mengirim kejadian ke pelanggan. Pengiriman berpotensi terjadi lebih dari sekali, sehingga penerima harus idempoten (mis. kejadian membawa ID unik yang dicatat penerima).

**Semantik kegagalan: lokal vs jaringan.** Panggilan antarmodul dalam proses berbagi transaksi dan gagal dengan pengecualian yang jelas. Panggilan lewat jaringan dapat habis waktu tanpa tahu apakah efeknya terjadi, sehingga membutuhkan idempotency key, batas waktu, percobaan ulang dan kompensasi. Karena itu kontrak port sebaiknya sudah dirancang dengan semantik kegagalan yang tidak mengandalkan transaksi bersama; jika tidak, memisahkan modul menjadi layanan kelak bukan sekadar mengganti pemanggilan fungsi.

**Tes arsitektur.** Batas yang tidak diuji akan terkikis. Tes arsitektur memeriksa otomatis bahwa modul hanya mengimpor paket publik modul lain dan bahwa graf dependensi tidak memuat siklus. Caranya dapat berupa skrip pemindai impor sederhana, atau fitur verifikasi sebuah kerangka kerja seperti [verifikasi Spring Modulith](https://docs.spring.io/spring-modulith/reference/verification.html) (hanya contoh alat, tidak diwajibkan dan tidak berarti pembatasan pada satu bahasa).

| Tes (rencana) | Given | When | Then | Status |
| --- | --- | --- | --- | --- |
| MM-001 | Graf dependensi hasil pemindaian | Periksa siklus | Tidak ada siklus | NOT_RUN |
| MM-002 | Kode Notifikasi | Impor paket internal Peminjaman | Tes arsitektur gagal | NOT_RUN |
| MM-003 | Katalog | Baca tabel `pinjaman` | Ditolak oleh tes atau aturan akses basis data | NOT_RUN |
| MM-004 | Kejadian `PinjamanDicatat` terkirim dua kali | Notifikasi memproses | Satu pengingat saja | NOT_RUN |

**Latihan:**

1. **Deteksi siklus.** Dari daftar sisi dependensi nyata di atas, tulis graf, temukan semua siklus dan usulkan satu sisi yang dibuang atau diganti kejadian untuk tiap siklus.
2. **Rancang port publik.** Rumuskan `KatalogPort` minimal untuk Peminjaman: operasi, masukan, keluaran, kesalahan (mis. eksemplar tidak tersedia, tidak ditemukan) dan apa yang sengaja *tidak* diekspos.
3. **Telusuri transaksi.** Tuliskan urutan pada `POST /loans`: reservasi eksemplar, simpan pinjaman, simpan outbox, commit, kirim kejadian. Tandai titik gagal dan keadaan data pada tiap titik. Ulangi bila Katalog dipindah ke layanan jaringan: langkah mana yang menjadi ambigu?
4. **Uji pelanggaran batas.** Pada salinan lokal, tambahkan sengaja satu impor terlarang dan tunjukkan bahwa tes arsitektur gagal; kembalikan perubahan dan simpan hasil yang benar-benar didapat.
5. **Nilai pemisahan layanan.** Katalog diusulkan menjadi layanan terpisah. Nilai dengan kriteria: kebutuhan skala berbeda yang terukur, kepemilikan dan jadwal rilis tim berbeda, kebutuhan isolasi keamanan atau kegagalan, kejelasan pemilik data, dan biaya operasional (pemantauan, jaringan, konsistensi). Putuskan pisah atau tidak, dengan bukti dan syarat yang akan mengubah keputusan.

**Rubrik** (0–3 per aspek, total 15, hanya untuk latihan ini):

| Aspek | Bukti untuk skor 3 |
| --- | --- |
| Kebenaran (correctness) | Siklus teridentifikasi lengkap; kontrak konsisten dengan aturan domain; urutan transaksi benar |
| Keamanan | Port tidak membuka data atau operasi lebih dari perlu; akses data lintas modul ditolak |
| Privasi | Kejadian dan model baca hanya membawa data yang diperlukan, tanpa identitas nyata |
| Bukti | Hasil tes arsitektur dan penelusuran yang benar-benar didapat; keputusan pisah layanan disertai data, bukan selera |
| Keterbatasan | Menyebut apa yang tidak dicakup tes arsitektur dan kondisi yang akan membuat keputusan berubah |

## 10. Pelajaran lanjutan: desain dan spesifikasi berbantuan AI

Bagian 7 menetapkan batas AI. Pelajaran ini menunjukkan cara memakainya pada tahap discovery, desain dan spesifikasi **tanpa** menurunkan bukti. Pagar per jenjang tetap berlaku: TK/SD tanpa alat AI generatif untuk murid; SMP hanya demonstrasi guru tanpa akun murid dan asesmen tanpa AI; SMA, kuliah dan dewasa mengikuti kebijakan AI program dan izin tugas. Pelajaran ini tidak mewajibkan produk atau penyedia AI tertentu, dan latihan dapat dikerjakan tanpa AI dengan bertukar review antarteman.

**Apa kata kajian empiris, dan batasnya.** Pembahasan lengkap, penilaian kualitas bukti dan tanggal verifikasi ada di [riset AI dalam rekayasa perangkat lunak](../riset/ai-rekayasa-perangkat-lunak.md) (bagian 4) dan [riset discovery, desain dan spesifikasi berbantuan AI](../riset/ai-assisted-discovery-design-specification-2026-11-28.md); bagian ini hanya meringkas dan tidak menyalinnya.

| Kajian | Yang dilaporkan (ringkas) | Batas yang wajib diingat |
| --- | --- | --- |
| [Peng dkk., 2023](https://arxiv.org/abs/2302.06590) | Percobaan terkontrol: kelompok dengan asisten kode menyelesaikan satu tugas pemrograman lebih cepat | Satu tugas buatan, alat era awal; bukan prediksi proyek nyata |
| [Cui dkk.](https://doi.org/10.1287/mnsc.2025.00535) (Management Science) | Tiga eksperimen lapangan dengan pengembang di perusahaan; efek pada tugas selesai bervariasi antar eksperimen | Ukuran = tugas selesai, bukan mutu atau pemeliharaan; halaman penerbit tidak dapat dibuka otomatis; judul dan keberadaan DOI dikonfirmasi lewat Crossref |
| [METR, pembaruan 2026-02-24](https://metr.org/blog/2026-02-24-uplift-update/) | Melanjutkan studi 2025 pada pengembang berpengalaman di proyek matang; menjelaskan perubahan desain | Penyusunnya sendiri menyebut data barunya bukan sinyal andal efek terkini; jangan memakai angka studi 2025 sebagai gambaran alat sekarang |
| [Perry dkk., 2023](https://arxiv.org/abs/2211.03622) | Studi pengguna: peserta dengan asisten cenderung menulis kode lebih tidak aman dan lebih yakin kodenya aman | Tugas terkait keamanan, model dan peserta tertentu; studi lain memberi hasil berbeda (lihat riset repo) |
| [DORA 2025](https://dora.dev/research/2025/dora-report/) | Laporan industri; AI digambarkan memperbesar kekuatan dan kelemahan organisasi | Hanya halaman ringkasan yang diperiksa; hubungan sebab-akibat tidak dapat disimpulkan dari sini |

Pelajaran yang aman ditarik: hasil bergantung pada tugas, pengalaman, alat dan cara mengukur; jarak antara *rasa* lebih produktif atau lebih aman dan hasil terukur adalah temuan yang paling konsisten; tidak ada angka yang boleh dijadikan janji hasil belajar peserta. Karena itu tiap langkah berikut punya gerbang manusia.

**Alur.**

```mermaid
flowchart LR
  A["PRD ringkas dan asumsi"] --> B["Prototipe dan uji pengguna"]
  B --> C["Design token"]
  C --> D["Kontrak dan mock"]
  D --> E["Review lintas artefak"]
  E --> F["Tes penerimaan"]
  F -->|Spesifikasi berubah| A
```

| Langkah | AI dapat membantu (bila diizinkan) | Manusia wajib |
| --- | --- | --- |
| PRD | Mengkritik kalimat ambigu, mengusulkan pertanyaan klarifikasi | Menentukan masalah dan kriteria keberhasilan sendiri; menyetujui kebutuhan |
| Prototipe | Mengusulkan variasi tata letak dan teks | Mengujinya pada pengguna sintetis atau teman; mencatat hasil nyata |
| Design token | Merapikan penamaan, memeriksa konsistensi | Menetapkan nilai, memeriksa kontras dan aksesibilitas (mis. [WCAG 2.2](https://www.w3.org/TR/WCAG22/)) |
| Kontrak dan mock | Menyusun draf skema dan contoh | Memeriksa aturan akses, kasus gagal dan data tidak sensitif |
| Review | Menandai ketidakkonsistenan antarartefak | Memutuskan; blocker dikembalikan ke sumbernya |
| Tes | Mengusulkan kasus uji | Menjalankan dan menyimpan hasil; menolak PASS tanpa bukti |

Design token adalah nilai desain bernama (warna, jarak, tipografi) yang disimpan terpisah dari kode antarmuka agar konsisten dan dapat diperiksa mesin. Format [Design Tokens 2025.10](https://www.designtokens.org/tr/2025.10/) adalah laporan Community Group, bukan W3C Recommendation, dan tidak diwajibkan. Ilustrasi konsep (bukan sintaks format tertentu):

| Nama token | Tujuan | Pemeriksaan |
| --- | --- | --- |
| `warna.teks.utama` | Teks isi | Kontras terhadap `warna.latar.dasar` memenuhi kriteria WCAG yang dipilih |
| `warna.status.ditolak` | Pesan penolakan pinjaman | Tidak hanya warna: ada teks atau ikon |
| `jarak.sentuh.min` | Area sentuh tombol | Dapat diuji pada layar kecil |

**Data sintetis dan privasi.** Semua contoh memakai kode seperti ALAT-001 dan ANGGOTA-DEMO. Jangan memasukkan data peserta, rahasia, atau dokumen berhak cipta ke alat AI; catat penggunaan secara minimal (alat, tujuan, apa yang diperiksa) tanpa identitas. Rujukan ke produk atau penyedia tidak diperlukan untuk menyelesaikan latihan.

| Tes (rencana) | Given | When | Then | Status |
| --- | --- | --- | --- | --- |
| AI-001 | Draf PRD dari AI | Periksa tiap kebutuhan | Tiap kalimat satu hasil yang dapat diuji, atau dikembalikan | NOT_RUN |
| AI-002 | Kontras token | Hitung manual atau dengan alat | Memenuhi kriteria yang dipilih | NOT_RUN |
| AI-003 | Mock dari kontrak | Panggil jalur gagal 403 dan 409 | Sesuai kontrak, tanpa data peminjam lain | NOT_RUN |
| AI-004 | Usulan tes dari AI | Jalankan | Hasil nyata dicatat; usulan yang salah didokumentasikan | NOT_RUN |

**Latihan** (hanya bila kebijakan AI jenjang mengizinkan; selain itu gantikan peran AI dengan teman reviewer):

1. **Kritik PRD.** Tulis tiga kebutuhan sendiri, minta AI (atau teman) menandai ambiguitas, lalu catat mana yang kamu terima dan tolak beserta alasannya.
2. **Prototipe dan token.** Buat dua layar dan lima token. Hitung kontras teks dan latar pada dua token, lalu perbaiki satu yang gagal.
3. **Kontrak dan mock.** Dari kontrak `POST /loans` (bagian 5) buat mock dan periksa jalur 201, 403 dan 409.
4. **Review berpasangan.** Tukar artefak dengan teman; temukan satu inkonsistensi antara PRD, token dan kontrak.
5. **Evaluasi klaim.** Pilih satu kajian dalam tabel, tulis satu paragraf: apa yang boleh dan tidak boleh disimpulkan darinya untuk proyek kecilmu.

**Rubrik** (0–3 per aspek, total 15, hanya untuk latihan ini):

| Aspek | Bukti untuk skor 3 |
| --- | --- |
| Kebenaran (correctness) | Kebutuhan tunggal dan dapat diuji; kontrak dan mock konsisten; kontras dihitung benar |
| Keamanan | Aturan akses dan jalur gagal diperiksa; patch atau saran AI tidak dipakai tanpa dipahami |
| Privasi | Hanya data sintetis; catatan penggunaan AI tanpa identitas |
| Bukti | Hasil tes dan pemeriksaan benar-benar didapat; keputusan menerima atau menolak saran AI tercatat |
| Keterbatasan | Menyebut batas kajian yang dirujuk dan batas hasil latihan; tidak melebih-lebihkan efek AI |

## 11. Peta pembelajaran lintas jenjang (usulan pengayaan)

| Program | Tingkat penerapan | Aktivitas atau modul yang dapat dikaitkan |
| --- | --- | --- |
| tk-coding | Bermain tanpa layar | Urutkan kartu kegiatan, cek langkah, perbaiki kesalahan bersama guru |
| sd-coding | Dasar | Kartu alat tersedia/dipinjam, aturan sederhana, uji satu contoh dan satu pengecualian |
| smp-coding | Dasar–menengah | Pseudocode, flowchart, data sintetis, test cases; demonstrasi AI oleh guru bila sesuai |
| sma-coding | Menengah | Proyek web kelas XII: B-XII2-M1–M8 (kebutuhan, rancangan, sprint, pengujian, dokumentasi), penilaian tanpa AI |
| kuliah-coding | Lanjut | KUL-I-204 Rekayasa Perangkat Lunak; KUL-I-401 Proyek Perangkat Lunak Tim; KUL-I-301 keamanan; KUL-U-202 etika AI; KUL-I-303 dan KUL-I-305 sesuai topik |
| dewasa-coding | Praktik profesional | DW-FND-M1; DW-PRO-M8–M13 (UI, API, review/tes, operasi, capstone, AI); versi ringan bagi pekerja/UMKM |
| osn | Tidak mengubah silabus kompetisi | Kebiasaan memahami soal, invariant, tes mandiri dan aturan kontes; bukan materi wajib OSN |

Pelajaran lanjutan bagian 8–10 relevan terutama untuk kuliah-coding, dewasa-coding dan proyek lanjut sma-coding yang izin tugasnya sesuai; bagian 10 tunduk pada pagar AI jenjang (bagian 7). Pelajaran itu tidak masuk silabus program mana pun.

Pemetaan rinci per ID modul, CPMK dan minggu, beserta disposisi, rencana PR atomik dan opsi keputusan pemilik, ada di [pemetaan AWSES](awses-pemetaan.md) (DRAF, issue #304).

Peta ini bukan registrasi program baru, penambahan jam/SKS, pengubahan CPMK, atau pengesahan modul. Integrasi formal harus mengikuti review konten karangan, pembaruan silabus/korpus bila perlu, fidelity dan izin pemilik. Jangan menandai modul atau lembar kerja sebagai disetujui tanpa keputusan yang sesuai.

## 12. Latihan dan rubrik

1. **Pemula:** buat tiga kartu kegiatan antrean alat, urutkan, coba kartu yang salah, jelaskan perbaikannya.
2. **Menengah:** gambar SOP dan prototipe, tulis dua kebutuhan tunggal dan tiga tes Given/When/Then.
3. **Lanjut:** tambah ERD, akses, kontrak mock dan tes race/idempotency; jelaskan pilihan transaksi serta risiko.
4. **Keamanan:** temukan cara aturan akses dapat dilanggar dalam simulasi lokal yang diizinkan; buat tes penolakan dan catatan mitigasi. Jangan menguji sistem nyata.
5. **AI dan operasi:** jika diizinkan, minta AI mengusulkan satu tes, periksa secara mandiri, catat kesalahan, lakukan demo dan latihan pemulihan pada data sintetis; jika tanpa AI, tukar review dengan teman.

Rubrik pengayaan usulan: masing-masing aspek 0–3 (0 tidak ada, 1 sebagian, 2 benar dengan kekurangan kecil, 3 benar dengan bukti dan mampu menjelaskan). Total 15 hanya untuk latihan ini, bukan nilai resmi.

| Aspek | Bukti untuk skor 3 |
| --- | --- |
| Pemahaman masalah | Kebutuhan jelas dan dapat diuji |
| Rancangan | Proses, UX dan model sesuai konteks |
| Keamanan dan integritas | Aturan/penolakan benar; tidak memakai data nyata |
| Pengujian | Hasil nyata, termasuk negatif; tidak mengklaim tes fiktif |
| Penjelasan mandiri dan refleksi | Mampu menjelaskan pilihan tanpa AI dan merencanakan perbaikan |

Mentor memeriksa hasil secara langsung. Lembar latihan kosong, tanpa kolom identitas. Tidak mengunggah jawaban atau data peserta ke repo. Untuk proyek tingkat lanjut, tambahkan review sejawat, portofolio sintetis, metrik hasil belajar, kualitas, waktu rework dan biaya bila relevan. Jangan menilai berdasarkan banyaknya kode atau prompt. Tidak ada ambang produksi yang ditetapkan dari latihan.

## 13. Bacaan terbuka dan batas klaim

Bacaan berikut merupakan rujukan konsep, bukan klaim sertifikasi atau adopsi klausul lengkap. Untuk versi/edisi dan penelitian terbaru, lakukan pemeriksaan ulang sebelum mengubah silabus. Rujukan empiris penggunaan AI dan pedagogi sudah dibahas dalam [riset AI](../riset/ai-rekayasa-perangkat-lunak.md) dan [ilmu belajar kognitif](../riset/ilmu-belajar-kognitif.md).

- [ACM/IEEE-CS/AAAI CS2023](https://csed.acm.org/): kerangka pendidikan ilmu komputer, bukan pengakuan SKS otomatis.
- [SWEBOK, IEEE Computer Society](https://www.computer.org/education/bodies-of-knowledge/software-engineering): pengetahuan rekayasa perangkat lunak.
- [ISO — Standards](https://www.iso.org/standards.html): cari ISO/IEC/IEEE 12207 (lifecycle), 29148 (requirements), ISO 9241-210 (human-centered), ISO/IEC 25010 (quality), 29119 (testing), ISO/IEC 27001/27002 (security), 27701 (privacy), 42001 (AI management) dan ISO 22301 (continuity). Teks lengkap mungkin berbayar.
- [OMG BPMN](https://www.omg.org/spec/BPMN/2.0.2/), [OpenAPI](https://spec.openapis.org/oas/), [AsyncAPI](https://www.asyncapi.com/docs/reference/specification/latest): notasi dan kontrak.
- [NIST SSDF](https://csrc.nist.gov/pubs/sp/800/218/final), [NIST AI RMF](https://www.nist.gov/itl/ai-risk-management-framework): keamanan dan risiko AI.
- [DORA](https://dora.dev/), [OWASP](https://owasp.org/), [SLSA](https://slsa.dev/): delivery, keamanan aplikasi, provenance.
- Pelajaran bagian 8: [RFC 6269](https://www.rfc-editor.org/rfc/rfc6269) (berbagi alamat IP), [RFC 6585](https://www.rfc-editor.org/rfc/rfc6585) (HTTP 429), [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110) (semantik HTTP, `Retry-After`), [OWASP API Security 2023 API4](https://api-security.owasp.org/editions/2023/en/0xa4-unrestricted-resource-consumption/), [Raghavan dkk. 2007](https://doi.org/10.1145/1282380.1282419).
- Pelajaran bagian 9: [Parnas 1972](https://doi.org/10.1145/361598.361623), [Al-Qora'n dan Al-Said Ahmad 2025](https://doi.org/10.3390/fi17110496), [verifikasi Spring Modulith](https://docs.spring.io/spring-modulith/reference/verification.html) (contoh alat).
- Pelajaran bagian 10: [Peng dkk. 2023](https://arxiv.org/abs/2302.06590), [Cui dkk.](https://doi.org/10.1287/mnsc.2025.00535), [METR 2026](https://metr.org/blog/2026-02-24-uplift-update/), [Perry dkk. 2023](https://arxiv.org/abs/2211.03622), [DORA 2025](https://dora.dev/research/2025/dora-report/), [Design Tokens 2025.10](https://www.designtokens.org/tr/2025.10/), [WCAG 2.2](https://www.w3.org/TR/WCAG22/). Judul DOI dikonfirmasi lewat Crossref pada 2026-11-29; halaman penerbit ACM, MDPI dan INFORMS menolak klien otomatis (HTTP 403).
- [UU 27/2022 tentang Pelindungan Data Pribadi](https://peraturan.bpk.go.id/Details/229798/uu-no-27-tahun-2022): pembelajaran pelindungan data; aturan per program dan institusi perlu diperiksa tersendiri.

AWSES adalah materi karangan AhliKoding/AhliWeb dengan contoh orisinal. Berlaku lisensi repository, bukan lisensi otomatis atas materi eksternal yang ditautkan. Tidak ada salinan klausul ISO, soal berhak cipta, data siswa atau instruksi operasional organisasi dalam panduan ini.
