# Lembar tambahan AWSES untuk kuliah-coding (draf)

- **Version:** v0.1.0
- **Last updated:** 2026-11-29
- **Status:** **`draf`**. Belum disetujui pemilik. Keputusan pemilik 2026-11-29 (D3, opsi A, di issue #304) hanya menetapkan **lokasi** `docs/programs/awses-lembar/<program>/` dan status `draf`; persetujuan isi tidak tercakup dan hanya dapat diberikan pemilik sendiri.
- **Changelog:**
  - v0.1.0 (2026-11-29): folder dan dua lembar pertama (issue #315).

## Tujuan

Menampung lembar tambahan orisinal yang menerapkan panduan [AWSES](../../awses.md) pada dua mata kuliah kuliah-coding yang disposisinya **adaptasi** di [pemetaan](../../awses-pemetaan.md) (baris KUL-I-204 dan KUL-I-401): kebutuhan tunggal, tes Given/When/Then, tes serentak dan idempotensi, serta catatan bukti gerbang 9 dan 15. Isinya contoh sintetis; tidak ada data nyata dan tidak ada kolom identitas.

## Hubungan dengan modul

Lembar di folder ini **tambahan**, bukan pengganti lembar kerja modul (`content/kuliah-coding/lembar/<id>.md`). Badan modul, CPMK, SKS, jam, silabus, korpus, dan kebijakan AI **tidak berubah**. Folder ini tidak ditautkan dari badan modul; tautan hanya dari dokumen program dan peta, sesuai keputusan D2. CPMK dikutip dari `data/kuliah-coding/courses.json`, tingkat AI dari `data/kuliah-coding/ai-policy.json`.

## Daftar lembar

| Lembar | Modul | Isi | Status |
| --- | --- | --- | --- |
| [kul-i-204.md](kul-i-204.md) | `KUL-I-204` Rekayasa Perangkat Lunak | Kebutuhan tunggal, tes Given/When/Then, tes serentak dan idempotensi, bukti gerbang 9 | draf v0.1.0 |
| [kul-i-401.md](kul-i-401.md) | `KUL-I-401` Proyek Perangkat Lunak Tim | Pembagian slice, bukti gerbang 9 dan 15, dari `NOT_RUN` ke hasil nyata, kaitan dengan wawancara kode dan sidang | draf v0.1.0 |

## Cara pakai mentor

1. Pastikan mahasiswa sudah membaca modul terkait; lembar ini melanjutkan, bukan mengulang, isi modul.
2. Pakai lembar sebagai latihan tambahan; durasi di tiap lembar usulan di dalam beban SKS yang ada.
3. Tanda `AI: boleh` dan `AI: tanpa AI` per latihan wajib ditaati; pedoman mentor ada di bagian akhir tiap lembar.
4. Jangan menyimpan jawaban atau catatan mahasiswa di repositori ini; bukti tim disimpan di repositori tim.
5. Status tes dalam lembar `NOT_RUN` atau `pending`; ubah hanya di repositori tim setelah tes benar-benar dijalankan.

## Pagar AI kuliah

Dua mata kuliah ini berlaku **Hijau**: AI boleh dengan pengungkapan ringkas dan log pemakaian wajib (alat dan versi, tujuan, perintah, bagian keluaran yang dipakai); mahasiswa siap wawancara kode singkat; tinjauan manusia wajib atas kode yang digabung. Penjelasan mandiri, wawancara tengah, sidang, dan ujian praktik berlaku **Merah** (tanpa AI). Tidak memasukkan data pribadi, kata sandi, atau kunci ke layanan AI. Bagian ini mengutip kebijakan yang berlaku dan tidak mengubahnya.
