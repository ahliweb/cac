# Lembar Tambahan AWSES untuk `dewasa-coding` (DRAF)

- **Version:** v0.1.0
- **Last updated:** 2026-11-29
- **Status:** **DRAF**, belum disetujui pemilik. Keputusan pemilik 2026-11-29 (D3 opsi A, issue [#304](https://github.com/ahliweb/cac/issues/304)) hanya menetapkan **lokasi** folder ini; isi lembarnya belum ditinjau oleh manusia, dan persetujuan tidak tercakup dalam keputusan itu.
- **Penyusun:** Tim Riset AhliKoding.com — AhliWeb.com.
- **Lingkup:** tiga lembar tambahan untuk modul `DW-PRO-M9`, `DW-PRO-M11`, dan `DW-PRO-M12` (disposisi adaptasi pada [pemetaan AWSES](../../awses-pemetaan.md) bagian 5.2). Isi karangan menurut [ADR-0007](../../../architecture/adr/0007-authored-learning-content.md); tanpa data pembelajar ([ADR-0004](../../../architecture/adr/0004-no-learner-personal-data.md)).
- **Changelog:** v0.1.0 (2026-11-29): folder dan tiga lembar draf awal (issue [#316](https://github.com/ahliweb/cac/issues/316)).

## Tujuan folder

Panduan [AWSES](../../awses.md) memuat contoh peminjaman alat kelas, gerbang 9 dan 15, serta pelajaran rate limiting. Tiga modul `dewasa-coding` menyentuh bahannya tetapi belum melatih kontrak berformat dan idempotensi, gladi rilis dan pemulihan, atau rantai bukti kebutuhan ke tes. Lembar di folder ini mengisi celah itu sebagai **latihan tambahan**.

## Hubungan dengan modul

- Lembar ini **tambahan, bukan pengganti**. Badan modul di `content/dewasa-coding/modules/`, lembar kerja cetak di `content/dewasa-coding/lembar/`, silabus, jam, dan data `data/dewasa-coding/` **tidak berubah**.
- Durasi pada tiap lembar adalah usulan yang diambil dari jam modul (10 jam), bukan jam tambahan.
- Folder ini di luar korpus: tidak diindeks atau divalidasi oleh `cac validate`, dan blok kodenya tidak dipindai `check:module-code`. Sintaks kode diperiksa manual oleh penyusun; perilakunya belum ditinjau manusia.
- Tautan dari README program dan dokumen peta diatur terpisah (issue [#314](https://github.com/ahliweb/cac/issues/314)).

## Daftar lembar

| Lembar | Modul (judul dan jam menurut data) | Isi |
| --- | --- | --- |
| [dw-pro-m9.md](dw-pro-m9.md) | `DW-PRO-M9`, Layanan web dan API, 10 jam | Kontrak API, kode 201, 403, 409, idempotency key, retry aman |
| [dw-pro-m11.md](dw-pro-m11.md) | `DW-PRO-M11`, Konfigurasi, pencatatan, dan operasi dasar, 10 jam | Gladi rilis lokal, smoke test, pemulihan, gerbang 15 ringan |
| [dw-pro-m12.md](dw-pro-m12.md) | `DW-PRO-M12`, Proyek akhir dan persiapan portofolio, 10 jam | Templat bukti REQ ke TST, NOT_RUN ke hasil nyata, penjelasan mandiri |

## Cara pakai mentor

1. Pastikan peserta sudah menyelesaikan modul terkait atau sedang di dalamnya; lembar memakai kode dan istilah modul itu.
2. Beri lembar sebagai latihan lanjutan, bukan syarat lulus modul. Memilih tidak mengerjakannya sah.
3. Periksa hasil secara langsung. Jangan mengumpulkan jawaban, kode, atau identitas peserta ke repositori. Lembar tidak memuat kolom nama atau nilai.
4. Rubrik tiap lembar 0 sampai 3 per aspek untuk **umpan balik latihan itu saja**, bukan nilai resmi dan bukan ambang kelulusan.
5. Status tes pada lembar adalah `NOT_RUN` sampai peserta menjalankannya sendiri; jangan mengubahnya menjadi `PASS` atas dasar ucapan.

## Pagar AI dewasa

Mengikuti [silabus dewasa](../../dewasa-coding/silabus.md) bagian 9.1: peserta boleh memakai asisten AI **hanya pada latihan yang menyebutnya** (`DW-PKJ-M6`, `DW-PRO-M13`, `DW-BIS-M7`). Semua latihan di folder ini diberi tanda **(AI: tanpa AI)**. Pemakaian AI untuk menulis kode baru diajarkan setelah `DW-PRO-M5` dan dipraktikkan di `DW-PRO-M13`. Data hanya sintetis; kata sandi, kunci, dan token tidak ditempel ke alat apa pun; jangan menjalankan latihan terhadap sistem nyata.
