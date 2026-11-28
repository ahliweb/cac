# Pemetaan Integrasi AWSES ke Program Coding yang Ada

- **Version:** v0.1.0
- **Last updated:** 2026-11-29
- **Status:** **DRAF**, hasil pemetaan untuk issue [#304](https://github.com/ahliweb/cac/issues/304). Ini usulan pemetaan, bukan keputusan pemilik, bukan persetujuan modul atau lembar kerja, dan bukan izin mengubah silabus atau korpus. Tidak ada modul yang ditautkan atau diubah oleh dokumen ini.
- **Penyusun:** Tim Riset AhliKoding.com — AhliWeb.com.
- **Lingkup:** menilai di modul program mana panduan pengayaan [AWSES](awses.md) cocok dipakai ulang, diadaptasi, atau ditunda. Konten karangan menurut [ADR-0007](../architecture/adr/0007-authored-learning-content.md); tidak ada data pembelajar ([ADR-0004](../architecture/adr/0004-no-learner-personal-data.md)).
- **Changelog:** v0.1.0 (2026-11-29): pemetaan awal 45 unit pada tujuh program, enam keterkaitan pelajaran tambahan, rencana PR atomik, dan opsi keputusan pemilik (issue #304).

## 1. Tujuan dan batas

Panduan [AWSES](awses.md) (v0.2.0, issue [#302](https://github.com/ahliweb/cac/issues/302) dan [#311](https://github.com/ahliweb/cac/issues/311)) adalah materi pengayaan karangan berstatus DRAF. Issue #304 meminta pemetaan ke program yang sudah disetujui sebelum ada integrasi formal. Dokumen ini menjawab tiga hal: di unit mana AWSES cocok, apa yang sudah ada di modul, dan apa yang harus diputuskan pemilik.

Yang dipertahankan dan tidak disentuh oleh dokumen ini:

- silabus, korpus `data/<id>/`, SKS, jam, kode unit, CPMK, dan keputusan AI per program;
- status `disetujui` modul dan lembar kerja (keputusan pemilik 2026-11-20; agen tidak mengklaim tinjauan per modul);
- aturan lembar kerja ([ADR-0011](../architecture/adr/0011-lembar-kerja-program-modul-pelajar.md), [panduan lembar kerja](panduan-lembar-kerja.md)): lembar tidak memuat materi baru dan tidak memuat kolom identitas.

Tidak ada klaim akreditasi, hasil tes, atau tinjauan manusia di sini. Semua kolom "disposisi" adalah usulan.

## 2. Sumber dan cara pemeriksaan

Setiap ID dalam tabel diperiksa terhadap korpus nyata pada `origin/main` (commit `c02f6d2`, 2026-11-29) memakai skrip sekali pakai di luar repositori yang membaca `data/<program>/*.json` dan `content/<program>/`. Judul, hasil belajar, dan prasyarat pada tabel diambil dari data, bukan ditulis ulang.

| Pemeriksaan | Jumlah | Hasil |
| --- | ---: | --- |
| Kode mata kuliah `kuliah-coding` ada di `courses.json` | 9 | semua ada |
| Kode CPMK yang dikutip ada di `courses.json` | 19 | semua ada |
| Kode modul `dewasa-coding` ada di `module-plan.json` atau `shared.json` | 11 | semua ada |
| Kode minggu `sma-coding`, `smp-coding`, `tk-coding`, `sd-coding` ada di berkas minggu | 14, 9, 3, 3 | semua ada |
| Id modul dan minggu `osn` ada | 2 modul, 2 minggu | semua ada |
| Entri indeks modul ada di `data/<program>/modules.json` | 51 | semua ada |
| Berkas isi modul (`contentPath`) dan lembar (`learnerSheetPath`) ada | 51 dan 51 | semua ada |
| Prasyarat pada indeks modul menunjuk id modul atau kode minggu yang ada | 59 | semua ada |
| ID yang disebut `awses.md` bagian 11 tercakup dalam pemetaan ini | 21 | semua tercakup |
| **Total pemeriksaan referensial** | **303** | **303 berhasil, tidak ada ID yang tidak ditemukan** |

Status pada data untuk unit yang dipetakan: seluruh modul `disetujui`; lembar kerja `disetujui` untuk lima program yang modulnya dibaca pelajar (`osn`, `smp-coding`, `sma-coding`, `kuliah-coding`, `dewasa-coding`), sedangkan lembar `tk-coding` dan `sd-coding` tidak punya status sendiri dan mengikuti status modul (ADR-0011). Persetujuan itu keputusan pemilik pada 2026-11-20 lewat dialog pilihan baku, bukan hasil tinjauan isi per modul.

**Batas pemeriksaan.** Pemeriksaan di atas hanya referensial: ID, judul, hasil belajar, prasyarat, dan keberadaan berkas. Pernyataan "modul belum memuat X" pada kolom alasan berasal dari pencarian kata kunci sederhana pada isi modul (mis. keterlacakan, Given/When/Then, idempotensi, kontrak) dan adalah **celah kandidat**, bukan temuan tinjauan isi; peninjau manusia perlu membacanya sebelum menulis lembar tambahan. Kebenaran teknis, kecocokan usia, dan mutu pedagogi tidak diperiksa.

## 3. Pagar AI dan aturan yang tetap berlaku

AWSES mengikuti pagar tiap program; pemetaan ini tidak mengubahnya.

| Program | Aturan yang berlaku | Sumber |
| --- | --- | --- |
| `tk-coding`, `sd-coding` | Tanpa alat AI generatif untuk murid; tanpa akun anak; tanpa data anak | Tabel program di [`README.md`](README.md), silabus TK bagian 7.1 dan SD |
| `smp-coding` | Demonstrasi guru tanpa akun murid; asesmen tanpa AI | Silabus SMP bagian 7.1 |
| `sma-coding` | Murid boleh memakai AI dengan etika, log, dan izin sekolah serta orang tua; tanpa akun wajib; pagar belajar anjuran (U-18) | Silabus SMA bagian 7.4 |
| `kuliah-coding` | Tiga tingkat: hijau (KUL-U-202, KUL-I-204, KUL-I-401), kuning (dasar pemrograman), merah (ujian praktik, kontes jalur K, seleksi, tugas penilaian kemampuan dasar) | `data/kuliah-coding/ai-policy.json` |
| `dewasa-coding` | AI hanya pada latihan yang menyebutnya (DW-PKJ-M6, DW-PRO-M13, DW-BIS-M7); AI untuk menulis kode diajarkan setelah DW-PRO-M5; pagar belajar PRO anjuran | Silabus dewasa bagian 9.1 |
| `osn` | Kerja soal latihan, uji ulang, simulasi kontes, dan checkpoint tanpa AI (tingkat merah) | [`kebijakan-ai-osn.md`](../operations/kebijakan-ai-osn.md) |

Dasar bukti kebijakan itu ada di [riset AI dalam rekayasa perangkat lunak](../riset/ai-rekayasa-perangkat-lunak.md). Riset tambahan [AI-assisted discovery, desain, dan spesifikasi](../riset/ai-assisted-discovery-design-specification-2026-11-28.md) adalah usulan DRAF dan sebagian rujukannya ditandai belum terverifikasi; hasil studi industri di sana tidak boleh dibaca sebagai prediksi hasil peserta.

## 4. Arti disposisi

| Disposisi | Arti | Menyentuh modul yang disetujui? |
| --- | --- | --- |
| **pakai ulang** | Isi AWSES yang sudah ada dipakai apa adanya sebagai bacaan atau latihan pendamping; modul sudah memuat kemampuan setara. Tidak ada materi baru yang ditulis. | Hanya bila pemilik memilih menautkannya dari modul |
| **adaptasi** | Modul punya celah kandidat; perlu lembar atau contoh tambahan orisinal yang disesuaikan jenjang dan pagar AI. | Tidak, bila lembar tambahan diletakkan di luar korpus (lihat bagian 8) |
| **tunda** | Tidak dikerjakan pada putaran pertama (di luar prioritas, bergantung pada pekerjaan lain, atau berisiko menyentuh item yang sudah disetujui). | Tidak |

## 5. Tabel pemetaan

Kolom "Latihan AWSES" merujuk bagian pada `awses.md` v0.2.0 (bagian 5 contoh berjalan, bagian 6 gerbang, bagian 7 AI, bagian 8 sampai 10 pelajaran lanjutan dari issue #311, bagian 12 latihan 1 sampai 5). Issue [#311](https://github.com/ahliweb/cac/issues/311) dapat menambah bagian atau menggeser nomor pada `awses.md`, jadi rujukan bagian diperiksa ulang sebelum integrasi.

### 5.1 `kuliah-coding` (prioritas: KUL-I-204 dan KUL-I-401)

Program berbasis SKS dan CPMK; tidak ada rencana minggu per mata kuliah pada data, jadi unitnya adalah kode mata kuliah dan CPMK.

| ID unit | Judul (dari data) | Hasil belajar terkait (dari data) | Prasyarat (dari data) | Latihan AWSES yang cocok | Asesmen (termasuk tanpa AI) | Disposisi | Alasan |
| --- | --- | --- | --- | --- | --- | --- | --- |
| KUL-I-204 (3 SKS, S4) | Rekayasa Perangkat Lunak | C1 mengelola kebutuhan dan rancangan; C2 menerapkan proses iteratif, pengujian, tinjau kode; C3 memakai kendali versi dan CI dalam tim; C4 menerapkan rekayasa perangkat lunak berbantuan AI: menulis spesifikasi dan uji lebih dulu, meninjau dan memverifikasi kode hasil AI, dan mencatat pemakaian AI | KUL-I-102 | Contoh sintetis bagian 5; latihan 2 (SOP, prototipe, kebutuhan tunggal, tes Given/When/Then) dan 3 (ERD, akses, kontrak mock, tes serentak dan idempotensi); gerbang 9 | Silabus: proyek tim kecil dengan log pemakaian AI dan tinjau kode oleh manusia. Usulan tambahan: penjelasan mandiri tanpa AI memakai rubrik awses bagian 12 (formatif, bukan nilai resmi). Tingkat AI: AI hijau (log pemakaian, wawancara kode) | **adaptasi** | CPMK C1 sampai C4 sudah mencakup kebutuhan, uji, tinjau kode, CI, dan AI, dan badan modul punya bagian 1 sampai 4. Pencarian kata kunci tidak menemukan keterlacakan kebutuhan ke tes, format Given/When/Then, atau uji serentak; ini celah kandidat, bukan temuan tinjauan. Perlu contoh dan lembar tambahan, bukan CPMK baru |
| KUL-I-401 (4 SKS, S7) | Proyek Perangkat Lunak Tim | C1 mengerjakan produk perangkat lunak dalam tim; C2 mengelola proyek; C3 menyajikan dan mempertanggungjawabkan hasil; C4 menetapkan dan menjalankan kebijakan AI tim | KUL-I-204 | Gerbang 9 dan 15 (bagian 6) sebagai daftar periksa tim; catatan bukti NOT_RUN ke hasil nyata; latihan 3 dan 5 pada kapstone | Silabus: proyek, demo, sidang dengan tanya jawab tentang kode sendiri. Usulan: tabel bukti gerbang dilampirkan di portofolio. Tingkat AI: AI hijau (log pemakaian, wawancara kode) | **adaptasi** | Modul memuat kapstone, tiga iterasi, dan wawancara kode; AWSES menambah bentuk catatan bukti dan pembagian slice. Prasyarat KUL-I-204 menjadikan urutan integrasi 204 lalu 401 |
| KUL-I-301 (3 SKS, S5) | Jaringan Komputer dan Keamanan | C3 menerapkan praktik keamanan dasar; C4 mengenali risiko rantai pasok perangkat lunak, termasuk paket fiktif yang disarankan kode hasil AI | KUL-I-203 | Latihan 4 (keamanan; hanya simulasi lokal yang diizinkan, tidak menguji sistem nyata); langkah 3 (keamanan dan privasi awal) | Silabus: laboratorium, ujian. Ujian praktik berada di tingkat AI merah (tanpa AI). Latihan 4 tidak dinilai resmi | **pakai ulang** | Modul punya bagian 4 "Ancaman umum dan praktik dasar" dan CPMK rantai pasok; latihan 4 hanya menjadi bacaan dan latihan opsional dengan pagar etika yang sama, tanpa perubahan isi modul |
| KUL-U-202 (2 SKS, S4) | Literasi, Etika, dan Keamanan AI | C1 menjelaskan cara kerja sistem AI generatif secara konseptual dan keterbatasannya; C2 menilai keluaran AI (verifikasi, bias, halusinasi); C3 memakai asisten AI secara bertanggung jawab dan mengungkapkan pemakaiannya; C5 memverifikasi keluaran AI dengan uji dan mencatat alat, versi, dan perintah yang dipakai | tidak ada | Bagian 7: AI untuk membangun software dan AI sebagai fitur; contoh catatan bukti; aturan tidak mengubah NOT_RUN menjadi PASS karena AI | Silabus: studi kasus evaluasi keluaran AI, refleksi berkas pemakaian AI (log), ujian tertulis. Ujian tertulis dapat menjadi titik asesmen tanpa AI; ketentuan tanpa-AI-nya perlu dikonfirmasi pemilik. Tingkat AI: AI hijau (log pemakaian, wawancara kode) | **pakai ulang** | Hasil belajar C2, C3, dan C5 sejalan dengan bagian 7 AWSES; cukup rujukan bacaan pendamping. Prasyarat tidak ada, sehingga cocok sebagai pintu masuk bagi semua prodi |
| KUL-I-303 (3 SKS, S5) | Kecerdasan Buatan dan Pembelajaran Mesin | C2 mengevaluasi model; C3 membahas etika dan bias | KUL-I-201 | Bagian 7 kolom "AI sebagai fitur": tujuan pemakaian, data, evaluasi, fallback, persetujuan manusia | Silabus: proyek, ujian | **tunda** | Fokus mata kuliah adalah pembelajaran mesin; kaitan dengan AWSES hanya sisi AI sebagai fitur dan nilainya lebih kecil daripada KUL-U-202. Prasyarat KUL-I-201 dan statistik membuat audiens lebih sempit. Dapat dibuka pada putaran berikutnya |
| KUL-I-305 (2 SKS, S6) | Profesi, Etika, dan Masyarakat | C1 menalar kasus etika profesi; C2 menjelaskan hak cipta, lisensi, dan pelindungan data pribadi; C3 menjelaskan tata kelola pemakaian AI, termasuk hak cipta dan lisensi keluaran AI (status hukum masih berkembang) | tidak ada | Bagian 7 dan 10: privasi, pelindungan data pribadi, tata kelola AI; batas klaim dan lisensi bacaan | Silabus: studi kasus, esai. Tugas penilaian kemampuan dasar berada di tingkat AI merah | **pakai ulang** | CPMK C2 dan C3 mencakup hak cipta, lisensi, data pribadi, dan tata kelola AI; AWSES hanya contoh sintetis tambahan. Prasyarat tidak ada |

### 5.2 `dewasa-coding` (prioritas: DW-PRO-M9 sampai M13 dan DW-FND-M1)

Program berbasis modul dan jam. Prasyarat diambil dari indeks modul.

| ID unit | Judul (dari data) | Hasil belajar terkait (dari data) | Prasyarat (dari data) | Latihan AWSES yang cocok | Asesmen (termasuk tanpa AI) | Disposisi | Alasan |
| --- | --- | --- | --- | --- | --- | --- | --- |
| DW-FND-M1 (8 jam) | Keamanan, privasi, dan etika kerja dengan kode dan AI | Peserta dapat (a) memisahkan data nyata dari data sintetis dan menolak memasukkan data pelanggan, rekan, atau diri sendiri ke latihan; (b) tidak menaruh kata sandi, kunci, atau token di berkas kode atau di dalam perintah ke asisten AI; (c) memakai manajer ... | tidak ada | Contoh sintetis bagian 5 (kode ALAT-001 dan ANGGOTA-DEMO, tanpa identitas nyata); bagian 7 tentang batas AI | Cek mandiri di modul. Silabus 9.1: AI hanya pada latihan yang menyebutnya (DW-PKJ-M6, DW-PRO-M13, DW-BIS-M7), sehingga latihan modul ini berjalan tanpa AI | **pakai ulang** | Modul tetap wajib bagi tiga profil masuk dari kuliah (silabus dewasa 6.2) dan hasil (a) sampai (g) sudah mencakup data sintetis, kredensial, verifikasi, dan log AI; AWSES selaras dan tidak perlu ubahan |
| DW-PRO-M8 (10 jam) | Antarmuka web: HTML, CSS, JavaScript/TypeScript | halaman responsif; interaksi sisi peramban | DW-PRO-M7 | Langkah 4 (prototipe dan evaluasi UX), latihan 2 (prototipe dua layar dan perbaiki label); contoh peran petugas dan pengunjung | Cek mandiri di modul; latihan tanpa AI menurut silabus 9.1 | **tunda** | Disebut awses.md bagian 11 (M8 sampai M13) tetapi di luar daftar prioritas issue #304 (M9 sampai M13). Judul cocok dengan langkah 4 AWSES; dinyatakan tunda ke putaran kedua agar scope pertama tetap terbatas, dan dapat digeser ke adaptasi atas keputusan pemilik |
| DW-PRO-M9 (10 jam) | Layanan web dan API | membuat dan memanggil API sederhana; berkas konfigurasi | DW-PRO-M8 | Kontrak ilustratif POST /loans (201, 403, 409, idempotency key); latihan 3 (kontrak mock, tes idempotensi); langkah 8 | Cek mandiri di modul; tanpa AI menurut silabus 9.1. Usulan: tes kontrak dengan mock, hasil dilaporkan apa adanya | **adaptasi** | Modul mengajarkan membuat dan memanggil API sederhana; pencarian kata kunci tidak menemukan kontrak berformat, idempotensi, atau kode 403 dan 409 sebagai topik. Lembar tambahan mengisi celah kandidat itu tanpa mengubah jam |
| DW-PRO-M10 (10 jam) | Kolaborasi: tinjau kode dan pengujian lanjut | tinjau kode sejawat; uji integrasi; analisis kode statis | DW-PRO-M9 | Latihan 5 versi tanpa AI (tukar review dengan teman); tabel tes Given/When/Then; langkah 12 (review dan integrasi) | Cek mandiri di modul; tinjau sejawat sebagai bukti, tanpa AI | **pakai ulang** | Hasil modul (tinjau kode sejawat, uji integrasi, analisis statis) sudah menjadi kegiatan inti; AWSES hanya contoh tabel uji sebagai bacaan opsional |
| DW-PRO-M11 (10 jam) | Konfigurasi, pencatatan, dan operasi dasar | lingkungan pengembangan dan produksi; log dan pemberitahuan masalah; pembaruan | DW-PRO-M10 | Langkah 13 sampai 18: latihan rilis lokal (demo, bukan layanan publik), rollback, smoke test, pemantauan; gerbang 15 | Cek mandiri di modul; latihan rilis pada data sintetis, tanpa AI menurut silabus 9.1 | **adaptasi** | Modul membahas lingkungan, log, dan pembaruan; konsep rollback, latihan pemulihan, dan catatan bukti rilis perlu lembar tambahan yang eksplisit memakai artefak sintetis dan melarang uji pada sistem nyata |
| DW-PRO-M12 (10 jam) | Proyek akhir dan persiapan portofolio | membaca spesifikasi, membangun aplikasi kecil, uji penerimaan pengguna sintetis, petunjuk teknis | DW-PRO-M11 | Rantai REQ ke TST (bagian 5), gerbang 9 dan 15 ringan sebagai bagian portofolio; rubrik 5 aspek bagian 12 | Portofolio dan uji penerimaan pengguna sintetis (hasil modul). Usulan: penjelasan mandiri tanpa AI atas satu keputusan rancangan. Modul tetap wajib menurut silabus 6.2 | **adaptasi** | Proyek akhir adalah titik yang paling alami untuk bukti AWSES (keterlacakan, NOT_RUN ke hasil nyata). Perlu templat bukti tambahan, bukan perubahan jam atau keluaran portofolio |
| DW-PRO-M13 (8 jam) | Rekayasa perangkat lunak berbantuan AI | menulis spesifikasi dan uji sebelum meminta kode dari asisten AI; meninjau kode hasil AI (kebenaran, keamanan, kebergantungan) dan menolak yang tidak dipahami; memeriksa keberadaan dan reputasi paket sebelum dipasang (paket fiktif); dst. | DW-PRO-M5 | Bagian 7 (AI untuk membangun software); spesifikasi dan tes lebih dulu; aturan NOT_RUN tidak menjadi PASS karena AI; catatan penggunaan minimal | Cek mandiri di modul; AI diizinkan pada latihan modul ini (silabus 9.1) dengan log alat, versi, dan perintah. Usulan: satu uji ulang singkat tanpa AI sesuai pagar belajar PRO (anjuran) | **pakai ulang** | Modul sudah memuat spesifikasi dan uji lebih dulu, tinjau draf AI, gerbang statis, dan catatan asal. Prasyarat di data adalah DW-PRO-M5, bukan M12, jadi urutan penyajian tidak boleh diasumsikan M13 sesudah M12 |
| DW-PKJ-M6 (5 jam) | AI untuk produktivitas kerja | menulis permintaan jelas; meminta draf rumus atau skrip; memeriksa dan menguji keluaran; dst. | DW-PKJ-M5 | Versi ringan bagi pekerja: bagian 7, verifikasi keluaran dengan data sintetis | Latihan memakai AI diizinkan (silabus 9.1); log pemakaian; verifikasi mandiri | **tunda** | awses.md bagian 11 menyebut versi ringan bagi pekerja dan UMKM tanpa menyebut modul; DW-PKJ-M6 kandidat berdasarkan judul dan hasil. Bukan prioritas #304; modul sudah berfokus pada verifikasi dan data sintetis |
| DW-BIS-M7 (6 jam) | AI untuk usaha | draf teks promosi, ringkasan ulasan sintetis, balasan pelanggan contoh; verifikasi, hak cipta, dan privasi | DW-BIS-M6 | Versi ringan bagi UMKM: bagian 7, batas data pelanggan | Latihan memakai AI diizinkan (silabus 9.1); verifikasi hak cipta dan privasi | **tunda** | Kandidat versi ringan UMKM berdasarkan judul dan hasil (AI untuk usaha). Bukan prioritas #304; sudah mencakup verifikasi, hak cipta, dan privasi |

**Disposisi DW-PRO-M8.** `awses.md` bagian 11 menulis "DW-PRO-M8–M13 (UI, API, review/tes, operasi, capstone, AI)", sedangkan issue #304 menyebut DW-PRO-M9 sampai M13. Pemeriksaan: DW-PRO-M8 ada pada data (`Antarmuka web: HTML, CSS, JavaScript/TypeScript`, 10 jam, prasyarat DW-PRO-M7) dan judulnya memang cocok dengan langkah 4 AWSES (prototipe dan evaluasi UX). Disposisinya **tunda**: di luar scope prioritas #304, dapat digeser menjadi `adaptasi` bila pemilik memilih memasukkannya (lihat keputusan D1). Rantai prasyarat data adalah M7, M8, M9, M10, M11, M12 berurutan; DW-PRO-M13 berprasyarat DW-PRO-M5.

### 5.3 `sma-coding` (B-XII2-M1 sampai M8 dan modul keamanan serta etika pendukung)

Unit adalah kode minggu. Hasil belajar diambil dari `weeks.json` (tujuan minggu).

| ID unit | Judul (dari data) | Hasil belajar terkait (dari data) | Prasyarat (dari data) | Latihan AWSES yang cocok | Asesmen (termasuk tanpa AI) | Disposisi | Alasan |
| --- | --- | --- | --- | --- | --- | --- | --- |
| B-XII2-M1 (`b-xii2-m1`) | Kebutuhan pengguna | merancang kebutuhan sistem sesuai pengguna fiktif | b-xii1-m13 | Langkah 1 dan 2; kebutuhan tunggal REQ-001 sampai REQ-003 (bagian 5); latihan 2 | Cek mandiri di modul; penjelasan mandiri kebutuhan tanpa AI, ditandai guru (silabus 3.0: tugas baca-dan-prediksi ditandai guru "tanpa AI") | **adaptasi** | Pengguna fiktif dan dokumen kebutuhan sudah ada; AWSES menambah kalimat kebutuhan tunggal yang dapat diuji dan contoh sintetis alat kelas |
| B-XII2-M2 (`b-xii2-m2`) | Rancangan | merancang halaman, konten, dan struktur | b-xii2-m1 | Langkah 4; prototipe dua layar dan uji teman; sketsa dan peta situs tetap keluaran modul | Cek mandiri di modul; evaluasi sejawat; tanpa AI pada penjelasan rancangan | **adaptasi** | Rancangan halaman sudah menjadi keluaran; AWSES menambah catatan evaluasi kegunaan sederhana |
| B-XII2-M3 (`b-xii2-m3`) | Sprint 1: konten | menulis dan memasukkan konten | b-xii2-m2 | Langkah 10 dan 11: pecah tugas kecil dan uji per bagian | Cek mandiri di modul | **pakai ulang** | Modul sudah berbentuk rencana sprint kecil; cukup tautan bacaan tentang slice kecil |
| B-XII2-M4 (`b-xii2-m4`) | Sprint 1: tampilan | menerapkan merek dan tema | b-xii2-m3 | Langkah 4 dan 11: tema dan tampilan; design token sederhana bila relevan (bahan riset desain berbantuan AI, usulan) | Cek mandiri di modul | **pakai ulang** | Penerapan merek dan tema sudah dikerjakan; pelajaran desain berbantuan AI (issue #311) dapat menjadi bacaan lanjutan setelah ditulis |
| B-XII2-M5 (`b-xii2-m5`) | Sprint 2: fitur | menambah fitur sesuai profil `landing` | b-xii2-m4 | REQ-002 dan REQ-003: validasi dan penolakan aman pada formulir kontak, tanpa menyimpan data pribadi nyata | Cek mandiri di modul; tes penolakan dengan masukan sintetis | **adaptasi** | Minggu ini memuat formulir kontak sebagai fitur; kebutuhan negatif dan pesan penolakan aman belum menjadi tujuan minggu menurut data |
| B-XII2-M6 (`b-xii2-m6`) | Sprint 2: pengujian | menguji dan memperbaiki | b-xii2-m5 | Latihan 2: tiga tes Given/When/Then; bagian 6 bukti NOT_RUN ke hasil nyata | Cek mandiri di modul; laporan uji dengan hasil nyata; tanpa AI saat menjelaskan tes | **adaptasi** | Pengujian manual sudah menjadi keluaran; lembar tambahan memperkenalkan format Given/When/Then dan status NOT_RUN |
| B-XII2-M7 (`b-xii2-m7`) | Sprint 3: penyempurnaan | memperbaiki kualitas dan aksesibilitas | b-xii2-m6 | Gerbang 15 ringan (daftar periksa kualitas dan aksesibilitas) | Cek mandiri di modul | **pakai ulang** | Modul punya bagian "Daftar periksa"; AWSES hanya rujukan bacaan |
| B-XII2-M8 (`b-xii2-m8`) | Sprint 3: dokumentasi | menulis dokumentasi pengguna | b-xii2-m7 | Bukti dan dokumentasi: tabel REQ ke tes (bagian 5) sebagai lampiran | Cek mandiri di modul; keluaran modul: dokumen pengguna | **pakai ulang** | Dokumentasi pengguna adalah keluaran; AWSES hanya contoh tabel keterlacakan opsional |
| B-XII2-M9 (`b-xii2-m9`) | Ulasan keamanan | memeriksa rahasia, dependensi, dan masukan | b-xii2-m8, b-xi2-m10, b-xii1-m10 | Latihan 4 (keamanan) dalam simulasi lokal; langkah 3 | Cek mandiri di modul; tanpa AI saat menjelaskan temuan | **adaptasi** | Ulasan keamanan memeriksa rahasia, dependensi, dan masukan; lembar simulasi lokal dengan batas etika perlu ditulis dan ditinjau terpisah |
| B-XII2-M10 (`b-xii2-m10`) | Privasi dan hukum | memeriksa pokok UU ITE (beserta perubahannya), ketentuan pidana siber dalam KUHP (UU 1/2023), dan UU PDP terkait proyek | b-xii2-m9, b-xi2-m10, FND-X1-M6 | Bagian 10 (UU PDP sebagai bacaan); privasi pada contoh sintetis | Cek mandiri di modul | **pakai ulang** | Modul sudah memeriksa UU PDP terkait proyek; AWSES hanya rujukan bacaan dan contoh sintetis |
| B-XII2-M11 (`b-xii2-m11`) | Ulasan sejawat (kelas XII semester 2) | menilai proyek tim lain | b-xii2-m10, b-xii1-m12 | Latihan 5 versi tanpa AI: tukar review dengan teman | Ulasan sejawat sebagai bukti; tanpa AI saat menilai karya teman | **pakai ulang** | Ulasan sejawat sudah menjadi kegiatan inti minggu ini |
| B-XII1-M10 (`b-xii1-m10`) | Rahasia dan konfigurasi | memakai `.env`, tidak meng-commit rahasia; tidak menempelkan rahasia ke asisten AI | b-xii1-m9, FND-X1-M6, b-xi2-m10 | Bagian 7: jangan memasukkan rahasia atau data nyata ke asisten AI | Cek mandiri di modul | **pakai ulang** | Hasil belajar sudah memuat larangan menempelkan rahasia ke asisten AI; selaras dengan AWSES |
| FND-X1-M6 (`fondasi-keamanan-dasar`) | Keamanan Dasar dan Etika Digital | menyusun kata sandi yang kuat dan memakai manajer kata sandi; menerapkan autentikasi dua langkah secara sederhana; menerapkan konfigurasi privasi dan keamanan pada akun uji; menjelaskan langkah keamanan ... | fondasi-jaringan-dan-internet | Bagian 7 dan privasi pada akun uji; etika digital | Cek mandiri di modul; kebijakan AI kelas berlaku bagi semua murid (silabus 3.0) | **pakai ulang** | Keamanan dasar dan etika digital sudah dilatih bagi semua murid; AWSES hanya perluasan bacaan |

### 5.4 `smp-coding` (pseudocode dan tes)

| ID unit | Judul (dari data) | Hasil belajar terkait (dari data) | Prasyarat (dari data) | Latihan AWSES yang cocok | Asesmen (termasuk tanpa AI) | Disposisi | Alasan |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SMP7-1-M2 | Algoritma: urutan langkah, urutan yang salah | Keluaran: Permainan robot-dan-pemberi-instruksi, catatan temuan; CP D-BK-a, D-BK-e | smp7-1-m1 | Kartu kegiatan antrean alat: urutkan, coba kartu yang salah, perbaiki (latihan 1) | Asesmen tanpa AI (silabus 7.1); tanpa akun murid | **pakai ulang** | Minggu ini sudah membahas urutan langkah dan urutan yang salah, tanpa layar; kartu AWSES adalah variasi sintetis |
| SMP7-1-M11 | Debugging: mencari dan memperbaiki kesalahan | Keluaran: Tiga program bermasalah diperbaiki, catatan penyebab; CP D-BK-a, DK-BK-b | smp7-1-m10 | Cari dan perbaiki kesalahan; catat apa yang diharapkan dan yang terjadi (bukti nyata, bukan klaim lulus) | Asesmen tanpa AI (silabus 7.1) | **pakai ulang** | Debugging adalah topik minggu ini; tidak perlu materi tambahan |
| SMP7-2-M11 | Uji produk oleh teman | Keluaran: Lembar umpan balik; perbaikan; CP DK-BK-b | smp7-1-m11, smp7-2-m7 | Uji produk oleh teman: satu contoh normal dan satu pengecualian pada kartu status alat | Asesmen tanpa AI (silabus 7.1); lembar uji tanpa kolom identitas | **adaptasi** | Uji oleh teman sudah ada; lembar sederhana tentang contoh normal dan pengecualian perlu ditulis sesuai usia dan ditinjau |
| SMP8-1-M1 | Dari soal ke algoritma: pseudocode dengan kosakata terbatas | Keluaran: Tiga soal cerita ditulis sebagai pseudocode; CP D-BK-a, D-BK-e | smp7-1-m2 | Pseudocode kosakata terbatas untuk aturan peminjaman alat; flowchart keputusan (bagian 5); latihan 1 dan 2 | Asesmen tanpa AI (silabus 7.1); keluaran: tiga soal cerita sebagai pseudocode | **adaptasi** | Pseudocode adalah inti minggu ini; kasus peminjaman alat kelas adalah soal cerita sintetis tambahan yang cocok dengan keluaran minggu |
| SMP8-2-M11 | Kata sandi, akun, dan keamanan diri; data pribadi dan kata sandi tidak ditempel ke layanan AI | Keluaran: Kartu praktik aman; simulasi sandi kuat; CP D-LD-m, D-LD-p | smp7-1-m12 | Bagian 7: data pribadi dan kata sandi tidak ditempel ke layanan AI | Asesmen tanpa AI (silabus 7.1); kartu praktik aman | **pakai ulang** | Judul modul sudah menyatakan aturan yang sama dengan AWSES |
| SMP9-2-M1 | Mengidentifikasi persoalan masyarakat sekitar | Keluaran: Daftar persoalan dan pilihan tim; CP DK-BK-b | smp9-1-m12 | Latihan 2: satu kebutuhan tunggal dari persoalan masyarakat sekitar (fiktif atau umum) | Asesmen tanpa AI (silabus 7.1); lembar tanpa kolom identitas | **adaptasi** | Mengidentifikasi persoalan sudah ada; format kebutuhan yang dapat diuji adalah tambahan kecil |
| SMP9-2-M2 | Merancang solusi | Keluaran: Rancangan: tujuan, masukan, proses, keluaran; CP DK-BK-b, D-BK-a | smp9-2-m1 | Latihan 2: SOP dan prototipe sederhana | Asesmen tanpa AI (silabus 7.1) | **pakai ulang** | Merancang solusi sudah menjadi topik; tautan bacaan guru |
| SMP9-2-M5 | Pengujian dengan pengguna | Keluaran: Catatan uji dan daftar perbaikan; CP DK-BK-b | smp9-2-m4 | Pengujian dengan pengguna; tiga tes Given/When/Then versi sederhana | Asesmen tanpa AI (silabus 7.1) | **adaptasi** | Pengujian dengan pengguna sudah ada; format tes penerimaan perlu disederhanakan sesuai usia |
| SMP9-2-M10 | Etika AI: keliru, bias, halusinasi, tiruan palsu (deep fake), ketergantungan, mengalihkan pekerjaan berpikir ke AI | Keluaran: Debat terarah; aturan pakai AI kelas (bagian 7.1); CP DK-EA-e, DK-EA-f, DK-EA-g | smp9-2-m9, smp9-1-m11, smp8-2-m11 | Bagian 7: AI sebagai alat dan batasnya; demonstrasi guru saja | Asesmen tanpa AI (silabus 7.1); murid tidak memakai layanan AI langsung | **pakai ulang** | Etika AI, halusinasi, dan mengalihkan pekerjaan berpikir sudah dibahas; selaras dengan pagar SMP |

### 5.5 `tk-coding` dan `sd-coding` (tanpa layar)

Seluruhnya **tunda** pada putaran pertama. Lembar anak kedua program ini mengikuti status modul (ADR-0011), sehingga menambah atau mengubahnya menyentuh item yang sudah disetujui. Guru dapat memakai ide kartu kegiatan atau kartu "alat tersedia atau dipinjam" sebagai variasi tanpa mengubah korpus.

| ID unit | Judul (dari data) | Hasil belajar terkait (dari data) | Prasyarat (dari data) | Latihan AWSES yang cocok | Asesmen (termasuk tanpa AI) | Disposisi | Alasan |
| --- | --- | --- | --- | --- | --- | --- | --- |
| TK-A1-M1 | Kegiatan sehari-hariku | Tujuan: menyebut dua kegiatan yang terjadi berurutan dalam sehari (pagi ke siang) | tidak ada | Kartu gambar urutan kegiatan (analog latihan 1), tanpa layar dan tanpa akun | Pengamatan guru; tanpa alat AI generatif untuk murid | **tunda** | Lembar anak mengikuti status modul (ADR-0011); mengubahnya menyentuh item yang sudah disetujui. Guru dapat memakai ide kartu tanpa perubahan korpus |
| TK-A1-M2 | Cerita tiga gambar | Tujuan: menceritakan tiga gambar dalam urutan awal-tengah-akhir | TK-A1-M1 | Cerita tiga gambar: urutkan kartu | Pengamatan guru; tanpa alat AI generatif untuk murid | **tunda** | Alasan sama dengan TK-A1-M1 |
| TK-B2-M4 | Cari kesalahan program teman | Tujuan: menemukan kesalahan pada program teman dan membetulkan dengan sopan | TK-B2-M2, TK-B1-M3 | Cek langkah dan perbaiki kesalahan bersama guru | Pengamatan guru; tanpa alat AI generatif untuk murid | **tunda** | Kegiatan sudah ada; tidak ada isi AWSES yang perlu ditambahkan pada jenjang ini |

| ID unit | Judul (dari data) | Hasil belajar terkait (dari data) | Prasyarat (dari data) | Latihan AWSES yang cocok | Asesmen (termasuk tanpa AI) | Disposisi | Alasan |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SD5-1-M6 | Menuliskan Urutan Instruksi secara Logis | Kegiatan: Menulis instruksi untuk teman yang berperan sebagai "mesin" dengan kosakata terbatas. | SD5-1-M2, SD4-1-M10 | Kartu alat tersedia atau dipinjam; aturan sederhana | Pengamatan guru; tanpa alat AI generatif untuk murid | **tunda** | Lembar anak mengikuti status modul (ADR-0011); kelas 5 sampai 6 adalah inti SD dan perubahan menyentuh item yang sudah disetujui |
| SD6-1-M3 | Eksperimen dengan Instruksi Logis | Kegiatan: Menguji variasi instruksi dan mencatat hasil. | SD6-1-M2 | Uji satu contoh dan satu pengecualian pada kartu aturan | Pengamatan guru; tanpa alat AI generatif untuk murid | **tunda** | Alasan sama dengan SD5-1-M6 |
| SD6-1-M4 | Penguatan: Menguji dan memperbaiki instruksi | Kegiatan: Menukar instruksi antar kelompok, mencatat dan memperbaiki kesalahan. | SD6-1-M3 | Tukar instruksi antar kelompok, catat dan perbaiki kesalahan (kaitan langsung ke latihan 1) | Pengamatan guru; tanpa alat AI generatif untuk murid | **tunda** | Modul sudah memuat kegiatan setara; tidak perlu perubahan pada putaran pertama |

### 5.6 `osn` (kebiasaan belajar saja)

Tidak ada perubahan silabus kompetisi, rumpun, minggu, atau modul. Bila pemilik memilih, kebiasaan membaca soal, dry-run, dan tes mandiri disampaikan lewat dokumen pengayaan, bukan lewat modul OSN.

| ID unit | Judul (dari data) | Hasil belajar terkait (dari data) | Prasyarat (dari data) | Latihan AWSES yang cocok | Asesmen (termasuk tanpa AI) | Disposisi | Alasan |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `dasar-pemrograman` (minggu 1, 2) | Dasar Pemrograman dengan C++ | Minggu 1: Menulis program dasar, dry-run, membedakan int/long long. | tidak ada | Hanya kebiasaan belajar: membaca soal, dry-run, tes mandiri (bukan materi wajib OSN) | Sesuai kebijakan AI OSN: kerja soal latihan dan simulasi kontes tanpa AI (tingkat merah) | **tunda** | Silabus kompetisi tidak diubah; modul ditranskripsi setia. Kebiasaan belajar disampaikan lewat dokumen pengayaan saja bila pemilik memilih |
| `strategi-problem-solving` (minggu 3, 6, 7, 8, 13, 14, 15, 16, 26, 27, 28) | Strategi Problem Solving | Minggu 3: Menolak solusi yang tidak feasible sebelum coding. | tidak ada | Hanya kebiasaan belajar: invariant, tes mandiri, aturan kontes | Sesuai kebijakan AI OSN: kerja soal dan simulasi kontes tanpa AI (tingkat merah) | **tunda** | Sama dengan dasar-pemrograman: tidak ada perubahan silabus atau modul kompetisi |

## 6. Temuan pemeriksaan

1. **DW-PRO-M8** ada dan cocok dengan langkah 4 AWSES; disposisi tunda (bagian 5.2).
2. **DW-PRO-M13 berprasyarat DW-PRO-M5**, bukan M12. Urutan penyajian AWSES (M8 sampai M13) tidak boleh dibaca sebagai urutan prasyarat.
3. **Minggu SMA yang dipakai dua modul.** Kode minggu `B-XII2-M9` dan `B-XII2-M10` tercantum pada modul `b-xii2-m9` dan `b-xii2-m10` sekaligus pada modul seri cloud (`cloud-keamanan-dan-privasi`; `B-XII2-M9` juga pada `cloud-deploy-sederhana`). Tabel memakai modul bernomor minggu; bila lembar tambahan ditulis, pemilik perlu memastikan modul yang dimaksud.
4. **Lembar TK dan SD tanpa status sendiri.** Lembar kedua program mengikuti status modul, tidak seperti lima program lain.
5. **Lembar tambahan tidak boleh masuk `content/<program>/lembar/`.** Aturan panduan lembar kerja ("tidak ada materi baru") dan ADR-0011 (satu lembar per modul, diambil dari modul) bertentangan dengan lembar AWSES yang memuat materi baru. Lokasi usulan ada di bagian 8.
6. **`check:module-code` hanya memindai `content/`.** Blok kode pada lembar tambahan di `docs/` tidak diperiksa otomatis; lembar tambahan sebaiknya tanpa blok kode atau diperiksa manual.
7. **Celah kandidat per kata kunci** (keterlacakan kebutuhan ke tes, Given/When/Then, idempotensi, kontrak berformat) tidak ditemukan pada badan KUL-I-204, DW-PRO-M9, dan sebagian modul SMA; ini bahan peninjau, bukan simpulan.

## 7. Kaitan dengan addendum #302 dan riset desain berbantuan AI

Komentar addendum 2026-11-28 pada #302 meminta dua pelajaran tambahan untuk panduan publik (rate limiting sadar identitas; modular monolith) dan badan #302 serta #304 memuat addendum riset desain berbantuan AI. Ketiganya sudah ditambahkan ke `awses.md` v0.2.0 lewat issue [#311](https://github.com/ahliweb/cac/issues/311): bagian 8 (rate limiting), bagian 9 (modular monolith), dan bagian 10 (desain dan spesifikasi berbantuan AI), semuanya DRAF. Dokumen ini memetakan di modul mana ketiganya cocok. Semuanya konsep tanpa bukti implementasi atau persetujuan baru.

### 7.1 Unit yang cocok

| ID unit | Judul (dari data) | Pelajaran yang cocok | Pagar AI dan asesmen | Disposisi | Alasan |
| --- | --- | --- | --- | --- | --- |
| KUL-I-205 (3 SKS, S4) | Pengembangan Web | Rate limiting sadar identitas (kode 429, Retry-After, retry aman) | Latihan menghitung kuota dan menelusuri token tanpa AI; AI hijau hanya dengan log | **adaptasi** | Modul sudah menyebut 429 sebagai pembatasan laju; pelajaran tambahan mengisi sisi NAT bersama dan jendela tetap versus token bucket |
| KUL-I-302 (3 SKS, S6) | Komputasi Paralel, Terdistribusi, dan Cloud | Konkurensi pada penghitung paralel; modular monolith: kapan sebuah layanan dipisah | Simulasi race pada data sintetis; justifikasi pemisahan tanpa AI | **adaptasi** | Topik terdistribusi dan cloud paling dekat dengan kegagalan lokal versus jaringan dan batas modul |
| KUL-I-304 (2 SKS, S5) | Interaksi Manusia-Komputer | Desain berbantuan AI: PRD ke prototipe ke design token | Uji kegunaan sederhana dengan data sintetis; penjelasan rancangan tanpa AI | **tunda** | Kaitan jelas tetapi bergantung pada pelajaran `awses.md` bagian 10 (DRAF, issue #311) dan prasyarat KUL-I-205 |
| DW-PRO-M9 (10 jam) | Layanan web dan API | Rate limiting sadar identitas pada API (429, Retry-After, kuota per akun, retry aman) | Cek mandiri di modul; latihan tanpa AI menurut silabus 9.1; data sintetis | **adaptasi** | Layanan web dan API adalah tempat alami pembatasan laju; digabung dengan lembar kontrak pada baris DW-PRO-M9 di tabel utama |
| DW-PRO-M4 (10 jam) | Fungsi, modul, dan kode yang rapi | Modular monolith: batas modul dan satu pemilik data | Cek mandiri di modul; tanpa AI menurut silabus 9.1 | **tunda** | Cocok sebagai sisi dasar kode rapi; pelajaran `awses.md` bagian 9 (DRAF, issue #311) belum ditinjau |
| B-XI2-M11 (`b-xi2-m11`) | Jaringan: HTTP dan pemecahan masalah | Rate limiting: kode 429 dan pesan aman | Latihan server lokal; modul sudah memuat jalur 429 pada server latihan | **tunda** | Kelas XI di luar prioritas B-XII2; modul sudah memuat latihan 429 |

Catatan: modul `b-xi2-m11` dan `kul-i-205` sudah menyebut kode 429 (pembatasan laju); pelajaran tambahan memperluas, bukan menggantikan. Pencarian kata kunci tidak menemukan "monolit", "modular monolith", atau "outbox" pada badan modul mana pun di `content/`.

### 7.2 Desain berbantuan AI (usulan riset)

Riset mengusulkan alur PRD, prototipe, design token, kontrak atau mock, review, lalu tes, dengan uji pemahaman tanpa AI dan kebijakan AI per program. Pemetaan usulan ke unit nyata:

| Jenjang | Latihan usulan riset | Unit yang cocok | Disposisi |
| --- | --- | --- | --- |
| TK dan SD | Kartu alur tugas sehari-hari, tanpa akun AI anak | TK-A1-M1, SD6-1-M4 | tunda |
| SMP | Storyboard dan tes penerimaan aplikasi jadwal dengan data fiktif | SMP9-2-M2, SMP9-2-M5 | pakai ulang dan adaptasi (lihat tabel 5.4) |
| SMA | PRD, prototipe, token, API mock, dan tes fitur | B-XII2-M1, M2, M4, M6 | adaptasi dan pakai ulang (lihat tabel 5.3) |
| Kuliah | Threat model, akses, keterlacakan, contract test, review PR | KUL-I-204, KUL-I-301, KUL-I-401 | adaptasi dan pakai ulang (lihat tabel 5.1) |
| Dewasa | Pilot perubahan pada basis kode yang matang, audit drift, biaya dan rework | DW-PRO-M10, DW-PRO-M12 | pakai ulang dan adaptasi (lihat tabel 5.2) |

Rubrik riset (penjelasan logika tanpa AI, ketepatan kebutuhan, mutu tes, keamanan, aksesibilitas, sumber dan lisensi) sejalan dengan rubrik lima aspek `awses.md` bagian 12 dan rubrik bagian 10 yang ditambahkan lewat #311. Tidak ada penilaian berdasarkan jumlah kode atau prompt.

## 8. Rencana PR atomik bila disetujui

**Tidak ada modul yang ditautkan atau diubah, dan tidak ada lembar yang ditulis, sebelum pemilik memutuskan (bagian 9).** Setiap baris di bawah adalah satu issue, satu cabang, satu PR, dan hanya dibuka setelah keputusan pemilik tercatat. Status persetujuan modul (ADR-0007) dan lembar kerja (ADR-0011) tidak berubah oleh PR mana pun; lembar tambahan baru berstatus `draf` sampai pemilik menyetujuinya sendiri lewat dialog pilihan, dan agen tidak pernah mencatat persetujuan itu.

**Prasyarat bersama:** issue #311 selesai (`awses.md` v0.2.0, sudah di-merge) dan tautan balik dari `awses.md` ke dokumen ini (ditambahkan dalam PR yang sama dengan dokumen ini). Lokasi usulan lembar tambahan adalah `docs/programs/awses-lembar/<program>/` (di luar korpus dan di luar `content/`), bukan `content/<program>/lembar/`.

Pemeriksaan wajib per PR mengikuti `AGENTS.md` dan CI repositori. Untuk perubahan dokumen saja: `format:check`, `lint`, `privacy-check`, `validate`. `check:fidelity` wajib hanya bila silabus atau `data/<id>/` berubah (tidak dalam rencana ini kecuali PR-8). `check:module-code` wajib bila badan modul atau lembar di `content/` berubah. `check:learner-assets` wajib bila lembar atau gambar di `content/` berubah.

| PR | Isi | Berkas terdampak | Pemeriksaan wajib | Issue curriculum-change? |
| --- | --- | --- | --- | --- |
| PR-1 | Rujukan AWSES dari README program kuliah dan dewasa (tanpa menyentuh modul) | `docs/programs/kuliah-coding/README.md`, `docs/programs/dewasa-coding/README.md`, changeset | format, lint, privacy-check, validate | Tidak |
| PR-2 | Lembar tambahan kuliah untuk KUL-I-204 dan KUL-I-401 (adaptasi): kebutuhan tunggal, tes Given/When/Then, tes serentak, catatan bukti gerbang | `docs/programs/awses-lembar/kuliah-coding/*.md`, changeset | format, lint, privacy-check, validate; tinjau manual blok kode bila ada | Tidak |
| PR-3 | Lembar tambahan dewasa untuk DW-PRO-M9, M11, M12 (adaptasi): kontrak dan idempotensi, latihan rilis lokal, templat bukti portofolio | `docs/programs/awses-lembar/dewasa-coding/*.md`, changeset | sama dengan PR-2 | Tidak |
| PR-4 | Tautan bacaan dari badan modul kuliah (KUL-I-204, KUL-I-401, KUL-U-202, KUL-I-301, KUL-I-305), hanya bila pemilik memilih tautan dari modul (D2) | `content/kuliah-coding/modules/*.md` (5 berkas), changeset | format, lint, check:module-code, check:learner-assets, privacy-check, validate; `check:fidelity` dijalankan sebagai bukti korpus tidak berubah | Tidak, selama CPMK, SKS, jam, dan kebijakan AI tidak berubah |
| PR-5 | Tautan bacaan dari badan modul dewasa (DW-FND-M1, DW-PRO-M10, M13, dan M9, M11, M12 bila lembar ada), hanya bila D2 memilih tautan dari modul | `content/dewasa-coding/modules/*.md`, changeset | sama dengan PR-4 | Tidak, dengan syarat yang sama |
| PR-6 | SMA: lembar tambahan B-XII2-M1, M2, M5, M6, M9 dan tautan bacaan bagi unit pakai ulang, hanya bila ruang lingkup mencakup SMA (D1) | `docs/programs/awses-lembar/sma-coding/*.md`, opsional `content/sma-coding/modules/*.md`, changeset | sama dengan PR-2 atau PR-4 | Tidak, dengan syarat yang sama |
| PR-7 | SMP: lembar tambahan SMP7-2-M11, SMP8-1-M1, SMP9-2-M1, SMP9-2-M5, hanya bila ruang lingkup seluruh jenjang (D1) | `docs/programs/awses-lembar/smp-coding/*.md`, changeset | sama dengan PR-2 | Tidak |
| PR-8 | Revisi silabus, hanya bila pemilik ingin mengubah CPMK, tujuan minggu, jam, atau kebijakan AI | `docs/programs/<id>/silabus.md`, `data/<id>/*.json`, `data/programs.json`, `docs/programs/README.md`, changeset | semua pemeriksaan di atas ditambah `check:fidelity` | **Ya**: issue `curriculum-change` terpisah (versi silabus, changelog, tinjauan sumber, fidelity, keputusan pemilik); di luar #304 |

TK, SD, dan OSN tidak punya PR pada rencana ini (tunda). Bila pemilik memilih seluruh jenjang, TK dan SD memerlukan keputusan tersendiri karena lembar anak mengikuti status modul.

## 9. Keputusan yang dibutuhkan dari pemilik

Bagian ini **bukan rekaman keputusan**. Opsi disusun agar dapat disajikan lewat dialog pilihan baku; opsi yang disarankan penyusun ada di urutan pertama. Tidak ada keputusan yang dianggap diambil sampai pemilik memilihnya sendiri dan keputusan itu dicatat pada issue.

**D1. Ruang lingkup putaran pertama.**

| Opsi | Isi | Konsekuensi |
| --- | --- | --- |
| A (Disarankan) Kuliah dan dewasa dahulu | KUL-I-204, KUL-I-401, KUL-U-202, KUL-I-301, KUL-I-305; DW-FND-M1, DW-PRO-M9 sampai M13 (PR-1 sampai PR-5) | Pagar AI hijau dan dewasa paling longgar dan peserta dewasa; tidak menyentuh lembar anak; beban tinjauan terkecil. SMA, SMP, TK, SD, dan OSN tetap seperti sekarang |
| B Tambah SMA | Opsi A ditambah B-XII2-M1 sampai M11, B-XII1-M10, dan FND-X1-M6 (PR-6) | Murid usia sekolah menengah; pagar U-18 (anjuran) dan izin sekolah serta orang tua berlaku; menambah 13 unit untuk ditinjau |
| C Seluruh jenjang | Opsi B ditambah SMP (PR-7), TK dan SD, dan OSN (hanya kebiasaan belajar) | Menyentuh lembar anak yang mengikuti status modul dan program kompetisi yang ditranskripsi setia; beban tinjauan dan risiko fidelity terbesar |
| D Tanpa integrasi | AWSES tetap pengayaan mandiri | Tidak ada risiko ke item yang disetujui; manfaat AWSES bagi program tidak terwujud |

**D2. Bentuk tautan.**

| Opsi | Isi | Konsekuensi |
| --- | --- | --- |
| A (Disarankan) Tautan dari README program dan dokumen peta saja | Tanpa menyentuh badan modul | Status `disetujui` modul tidak tersentuh; pelajar menemukan AWSES lebih tidak langsung |
| B Tautan "bacaan lanjutan" di badan modul yang dipilih | PR-4 dan PR-5 | Lebih mudah ditemukan; mengubah badan modul yang sudah disetujui, sehingga pemilik perlu memutuskan apakah status modul tetap `disetujui` (keputusan tercatat) atau diturunkan untuk ditinjau ulang |

**D3. Lokasi dan status lembar tambahan.**

| Opsi | Isi | Konsekuensi |
| --- | --- | --- |
| A (Disarankan) Lembar tambahan terpisah di `docs/programs/awses-lembar/<program>/`, status `draf` | Di luar korpus dan di luar `content/` | Tidak melanggar aturan "tanpa materi baru" pada lembar modul; tidak diindeks atau divalidasi oleh `cac validate`; blok kode tidak diperiksa otomatis |
| B Ubah ADR-0011 dan panduan lembar agar mengizinkan lembar tambahan per modul | Lembar di `content/<program>/lembar/` dengan indeks | Terintegrasi dengan validasi dan render, tetapi mengubah keputusan arsitektur dan menambah skema; perlu ADR tersendiri |

**D4. Perubahan silabus.** (A, Disarankan) tidak mengubah silabus pada putaran ini; (B) membuka issue `curriculum-change` terpisah bila pemilik ingin menambah CPMK atau tujuan minggu (PR-8), dengan konsekuensi versi silabus naik, fidelity, dan sinkron korpus.

## 10. Batas dan hal yang belum pasti

- Pemetaan ini tidak diuji pada kelas dan tidak ditinjau manusia; semua kecocokan adalah penilaian penyusun.
- Celah kandidat berasal dari pencarian kata kunci; isi modul tidak dibaca utuh.
- Rujukan bagian `awses.md` mengikuti v0.2.0; perubahan penomoran berikutnya harus memperbarui dokumen ini.
- Dokumen ini tidak memuat data peserta, kredensial, rujukan privat, atau instruksi operasional organisasi. Rujukan eksternal dibatasi pada dokumen publik di repositori ini dan issue publik.
- Pagar hukum (hak cipta, pelindungan data pribadi) dan syarat usia layanan AI per program mengikuti silabus masing-masing dan sebagian masih bertanda belum terverifikasi di sana.

## Changelog

| Versi | Tanggal | Perubahan |
| --- | --- | --- |
| v0.1.0 | 2026-11-29 | Pemetaan awal AWSES ke tujuh program, keterkaitan addendum #302, rencana PR atomik, dan opsi keputusan pemilik (#304). |
