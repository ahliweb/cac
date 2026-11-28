# Lembar tambahan KUL-I-401: bukti gerbang 9 dan 15 untuk proyek tim

- **Version:** v0.1.0
- **Last updated:** 2026-11-29
- **Status:** **`draf`**. Lembar tambahan, belum disetujui pemilik. Tidak ada klaim review manusia, hasil tes, atau akreditasi.
- **Changelog:**
  - v0.1.0 (2026-11-29): versi pertama (issue #315, tindak lanjut keputusan pemilik 2026-11-29 di #304).
- **Changeset:** `.changeset/awses-lembar-kuliah-315.md` (patch).
- **Sumber:** panduan [AWSES](../../awses.md) v0.2.1 bagian 5, 6, 7, dan 12; pemetaan [awses-pemetaan.md](../../awses-pemetaan.md) baris KUL-I-401 (disposisi adaptasi).

Lembar ini **menambah** modul `kul-i-401` dan lembar kerjanya; ia tidak menggantikannya dan tidak mengubah badan modul, silabus, SKS, jam, atau kebijakan AI. Modul sudah memuat kapstone, tiga iterasi, kebijakan AI tim, dan sidang; lembar ini hanya menambah **bentuk catatan bukti** dan **pembagian slice**. Semua contoh **sintetis** (kasus fiktif "Perpustakaan Contoh", peran tim, bukan nama). Jangan memakai data nyata dan jangan menyimpan jawaban mahasiswa di repositori ini.

## 1. Modul terkait dan CPMK

Modul: `KUL-I-401` Proyek Perangkat Lunak Tim (4 SKS, S7, prasyarat `KUL-I-204`, area SE dan SEP). CPMK dikutip apa adanya dari `data/kuliah-coding/courses.json` (silabus kuliah-coding v1.2.1, bagian 3.1); lembar ini tidak menambah atau mengubah CPMK.

| CPMK | Bunyi (kutipan) | Dilatih di lembar ini |
| --- | --- | --- |
| KUL-I-401-C1 | mengerjakan produk perangkat lunak dalam tim | Latihan 1 dan 2 (slice dan gerbang 9) |
| KUL-I-401-C2 | mengelola proyek | Latihan 1 dan 3 (pembagian slice, bukti per iterasi) |
| KUL-I-401-C3 | menyajikan dan mempertanggungjawabkan hasil | Latihan 3 dan 4 (gerbang 15, wawancara kode dan sidang) |
| KUL-I-401-C4 | menetapkan dan menjalankan kebijakan AI tim | Latihan 5 |

Penilaian menurut silabus: proyek, demo, sidang dengan tanya jawab tentang kode sendiri. Tingkat AI: **Hijau** (`data/kuliah-coding/ai-policy.json`): pengungkapan ringkas dan log pemakaian wajib; tinjauan manusia wajib atas kode yang digabung; mahasiswa siap wawancara kode. Wawancara tengah dan sidang berlaku Merah (tanpa AI), sesuai modul.

## 2. Prasyarat, tujuan, dan durasi

**Prasyarat:** `KUL-I-204` selesai (kebutuhan tunggal, tes Given/When/Then, log AI; lihat [lembar tambahan KUL-I-204](kul-i-204.md)); bagian 1 sampai 4 modul `kul-i-401` dibaca; tim 4 sampai 5 orang sudah terbentuk dengan peran bergilir.

**Tujuan.** Setelah mengerjakan lembar ini tim dapat:

1. membagi proyek menjadi **slice vertikal** yang dapat diserahkan dan diuji sendiri (C1, C2);
2. memakai **gerbang 9** (siap dikerjakan) dan **gerbang 15** (siap didemokan atau dirilis) sebagai daftar periksa tim dengan bukti yang jujur (C1, C3);
3. mengubah catatan `NOT_RUN` menjadi hasil nyata tanpa mengarang (C3);
4. menautkan bukti ke **wawancara kode dan sidang** perorangan (C3);
5. menetapkan siapa yang memverifikasi kode hasil AI dan mencatatnya di log tim (C4).

**Durasi usulan:** satu sesi perencanaan (sekitar 90 menit) di awal iterasi 1, satu sesi pemeriksaan gerbang (sekitar 60 menit) di akhir tiap iterasi, dan satu sesi persiapan sidang (sekitar 60 menit), di dalam beban 4 SKS yang sudah ada (180 jam per semester). Ini usulan, bukan perubahan jam silabus; dosen menyesuaikan.

## 3. Pembagian slice

Slice adalah potongan kemampuan yang menembus lapisan (antarmuka, aturan, data, tes) dan dapat dicoba pemangku kepentingan, bukan "bagian depan" atau "bagian belakang". Kasus sintetis: Perpustakaan Contoh ingin mencatat peminjaman buku untuk anggota demo.

| Slice | Kemampuan (satu kebutuhan tunggal) | Iterasi | Bergantung pada | Peran penanggung jawab |
| --- | --- | --- | --- | --- |
| CAP-PINJAM | Sistem mencegah dua pinjaman aktif untuk buku yang sama (REQ-001) | 1 | tidak ada | Penjamin mutu |
| CAP-KEMBALI | Pengembalian membuat buku tersedia lagi tanpa membuka pinjaman lama (REQ-002) | 2 | CAP-PINJAM | Koordinator |
| CAP-LAPORAN | Laporan bulanan memuat jumlah pinjaman tanpa identitas anggota (REQ-003) | 3 | CAP-PINJAM, CAP-KEMBALI | Penulis dokumentasi |

Aturan pembagian: setiap slice punya satu kebutuhan tunggal, tes Given/When/Then, satu penanggung jawab (peran, bukan nama; bergilir antar iterasi), dan urutan ketergantungan yang eksplisit. Dua slice yang mengubah berkas yang sama tidak dikerjakan serentak tanpa kesepakatan. Tinjauan kode tetap dilakukan manusia lain dan bukan penulis.

## 4. Gerbang 9 dan 15 untuk proyek tim

Isi ini dari panduan AWSES bagian 6. Tim menyalinnya ke repositori tim sendiri; lembar ini tidak diisi hasil nyata.

**Gerbang 9, siap dikerjakan (sebelum slice dimulai):**

| Butir | Bukti yang dilampirkan | Penelaah (peran) | Status |
| --- | --- | --- | --- |
| Kebutuhan tunggal, dapat diuji, relevan | Teks REQ dan kriteria penerimaan | Penelaah lain, bukan penulis | pending |
| UX, proses, data, akses, aturan, dan kontrak cocok | Sketsa atau kontrak, tabel peran | Penelaah lain | pending |
| Risiko, privasi, dan pemulihan dibahas | Catatan risiko; tidak ada data nyata pemangku kepentingan | Penelaah lain | pending |
| Tes penerimaan dirancang atau N/A beralasan | Tabel tes Given/When/Then | Penjamin mutu | pending |
| Blocker dikembalikan ke sumbernya | Komentar tinjau dan tindak lanjutnya | Penelaah | pending |

**Gerbang 15, siap didemokan atau dirilis (sebelum akhir iterasi):**

| Butir | Bukti yang dilampirkan | Penelaah (peran) | Status |
| --- | --- | --- | --- |
| Tes yang diperlukan benar-benar dijalankan | Hasil tes dengan versi kode, lingkungan, expected, dan actual | Penjamin mutu | pending |
| Kasus gagal, izin, dan keamanan diverifikasi | Tes negatif dan tolak yang dijalankan | Penjamin mutu | pending |
| Pemangku kepentingan menerima hasil sesuai konteks | Catatan demo dengan data sintetis | Koordinator | pending |
| Rollback atau pemulihan dilatih | Catatan latihan pemulihan pada salinan sintetis | Penjaga rilis | pending |
| Versi, laporan, keputusan manusia, dan masalah tersisa tercatat | Catatan perubahan, nomor versi, daftar masalah terbuka | Penjaga rilis | pending |

Gerbang bukan formalitas: butir tanpa bukti tetap `pending`, dan slice yang gagal di gerbang 15 dilaporkan apa adanya pada demo.

## 5. Catatan bukti: dari NOT_RUN ke hasil nyata

Bentuk catatan mesin-baca **ilustratif** untuk satu slice (bentuk, bukan hasil). Awal iterasi, semua tes `NOT_RUN`:

```yaml
slice: CAP-PINJAM
requirement: REQ-001
tests:
  - id: TST-001
    status: NOT_RUN
    evidence: null
  - id: TST-002
    status: NOT_RUN
    evidence: null
gate9: pending
gate15: pending
```

Setelah tim menjalankan tes, tim sendiri menyalin hasil yang sebenarnya. Nilai di bawah adalah penanda isian, bukan hasil:

```yaml
slice: CAP-PINJAM
requirement: REQ-001
tests:
  - id: TST-002
    status: "<PASS, FAIL, atau BLOCKED setelah dijalankan>"
    evidence:
      kode: "<versi atau commit yang diuji>"
      lingkungan: "<perintah dan lingkungan uji>"
      expected: "<hasil yang diharapkan>"
      actual: "<hasil yang didapat>"
      penelaah: "<peran penelaah>"
gate9: "<pending atau lulus setelah diperiksa penelaah>"
gate15: pending
```

Aturan: status hanya berubah setelah tes dijalankan; jangan mengubah `NOT_RUN` menjadi `PASS` karena AI mengatakan kodenya benar; `FAIL` dan `BLOCKED` dicatat sama jujurnya dengan `PASS`; bila kebutuhan atau kode berubah, ulangi pemeriksaan yang terdampak. Bidang catatan tidak memuat nama atau identitas, dan lembar ini tidak memuat kolom nama, kelas, atau nilai.

## 6. Dari bukti ke wawancara kode dan sidang

Bukti repositori adalah bahan wawancara, bukan pengganti. Menurut modul, penilaian rekan dan jumlah commit bukan satu-satunya dasar nilai perorangan; nilai perorangan menimbang riwayat repositori, wawancara kode, dan penilaian rekan bersama.

Persiapan: setiap anggota memilih dua baris catatan bukti yang ia tulis atau tinjau. Pertanyaan latihan wawancara (dijawab tanpa AI, tanpa melihat kode):

1. Jelaskan apa yang diperiksa tes ini dan apa yang terjadi bila kode salah.
2. Jika kebutuhan berubah, tes mana yang harus dijalankan ulang, dan mengapa?
3. Mengapa expected dan actual dicatat bersama versi kode?
4. Ubah satu baris kodemu agar satu tes gagal, lalu jelaskan.
5. Bila AI membantu menulis bagian ini, apa yang kamu periksa sebelum menggabungkan, dan di mana log-nya?

## 7. Latihan

Tanda kebijakan AI per latihan mengikuti tingkat Hijau. `AI: boleh` berarti AI boleh dengan pengungkapan ringkas dan **log wajib** (alat dan versi, tujuan, perintah, bagian keluaran yang dipakai), dan tinjauan manusia atas kode yang digabung tetap wajib. `AI: tanpa AI` berarti dikerjakan tanpa asisten AI.

| No | Latihan | CPMK | AI |
| --- | --- | --- | --- |
| 1 | Bagi kapstone timmu menjadi tiga slice dengan tabel bagian 3 (kebutuhan tunggal, iterasi, ketergantungan, peran). Tunjukkan satu slice yang ternyata dua kebutuhan dan pecahkan. | C1, C2 | AI: boleh |
| 2 | Isi gerbang 9 untuk slice iterasi 1 dan minta tim lain menelaahnya; catat satu blocker dan ke mana dikembalikan. | C1 | AI: boleh |
| 3 | Di akhir iterasi, ubah catatan bukti dua tes dari `NOT_RUN` ke hasil nyata yang benar-benar dijalankan; satu tes yang belum jalan tetap `NOT_RUN` dengan alasan. Isi gerbang 15 dengan jujur. | C2, C3 | AI: boleh |
| 4 | Latihan wawancara bagian 6 berpasangan: satu bertanya, satu menjawab dua baris buktinya tanpa melihat kode; tukar peran. | C3 | AI: tanpa AI |
| 5 | Tambahkan satu aturan bukti ke kebijakan AI tim (misalnya: status tes yang dibantu AI hanya berubah setelah dijalankan manusia) dan siapa yang memeriksanya. Tulis bagaimana pelanggaran dicatat. | C4 | AI: tanpa AI |

Latihan 4 dan 5 sengaja tanpa AI: keduanya menguji pemahaman perorangan dan keputusan tim.

## 8. Rubrik singkat (formatif)

Skala 0 sampai 3 per aspek (0 tidak ada, 1 sebagian, 2 benar dengan kekurangan kecil, 3 benar dengan bukti dan mampu menjelaskan), mengikuti rubrik AWSES bagian 12. Ini rubrik latihan, **bukan nilai resmi**; bobot dan bentuk asesmen mata kuliah ditetapkan prodi.

| Aspek | CPMK | Bukti untuk skor 3 |
| --- | --- | --- |
| Pembagian slice | C1, C2 | Slice vertikal, satu kebutuhan tunggal, ketergantungan benar |
| Gerbang dan bukti | C1, C3 | Butir tanpa bukti tetap `pending`; status sesuai hasil nyata; blocker ditindaklanjuti |
| Kejujuran catatan | C3 | Tidak ada `PASS` tanpa menjalankan; `FAIL` dan `BLOCKED` dicatat |
| Penjelasan perorangan | C3 | Menjawab pertanyaan bagian 6 tanpa AI dan tanpa melihat kode |
| Kebijakan dan log AI | C4 | Aturan bukti masuk kebijakan; log enam bidang lengkap; tinjauan manusia atas kode digabung |

## 9. Pedoman mentor

Bukan kunci tunggal; jawaban setara diterima bila alasannya benar.

- **Latihan 1:** tanda slice buruk: dibagi per lapisan (misalnya "basis data" sebagai slice sendiri), atau kalimat kebutuhan memuat "dan" dengan dua hasil. Slice yang baik dapat didemokan sendiri.
- **Latihan 2:** blocker tipikal: kebutuhan tak dapat diuji, tes penerimaan belum ada, risiko privasi belum dibahas. Blocker dikembalikan ke penulis kebutuhan, bukan diperbaiki diam-diam oleh penelaah.
- **Latihan 3:** tolak bukti yang tidak menyebut versi kode, lingkungan, dan expected serta actual. Tim yang jujur mencatat `FAIL` sebagai informasi, bukan menyembunyikannya.
- **Latihan 4:** perhatikan anggota yang hanya hafal kata, bukan perilaku kode; arahkan ke pertanyaan 4 (mengubah satu baris).
- **Latihan 5:** aturan yang kuat menyebut tindakan yang dapat diperiksa, bukan niat baik; ingat penyaring otomatis tidak dapat memastikan penelaah benar-benar membaca.
- **Pagar:** tidak ada data nyata pemangku kepentingan di repositori atau layanan AI; wawancara tengah, sidang, dan penilaian penjelasan mandiri tanpa AI; pelanggaran kebijakan dicatat dan dibahas, bukan disembunyikan.

## 10. Batas klaim

Lembar ini draf pengayaan: bukan bukti tinjauan manusia, bukan hasil uji, dan bukan akreditasi. Contoh slice dan catatan bukti adalah ilustrasi pembelajaran. Status seluruh tes dalam lembar ini `NOT_RUN` atau `pending` sampai tim menjalankannya sendiri.
