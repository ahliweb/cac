# Lembar Tambahan DW-PRO-M11: Latihan Rilis Lokal (DRAF)

- **Version:** v0.1.0
- **Last updated:** 2026-11-29
- **Status:** **DRAF**, belum ditinjau atau disetujui pemilik. Lembar tambahan; badan modul tidak berubah. Tidak ada klaim hasil tes atau hasil rilis: semua status di lembar ini `NOT_RUN` atau `pending` sampai Anda menjalankannya sendiri.
- **Changelog:** v0.1.0 (2026-11-29): lembar awal (issue [#316](https://github.com/ahliweb/cac/issues/316)).

## Modul terkait

- **`DW-PRO-M11`: Konfigurasi, pencatatan, dan operasi dasar** (jalur `PRO`, 10 jam). Hasil belajar menurut data: "lingkungan pengembangan dan produksi; log dan pemberitahuan masalah; pembaruan".
- **Prasyarat modul:** `DW-PRO-M10`. Lembar ini memakai `operasi.py` dari modul itu (`MIGRASI`, `cadangkan`, `migrasi`, `versi`, `siapkan_log`), jadi kerjakan sesudah contoh terselesaikan modul. Modul sudah mengajarkan cadangan, migrasi berurutan, dan "rencana mundur"; lembar ini **tidak mengulangnya**, melainkan merangkainya menjadi satu latihan rilis dengan gladi, smoke test, pemulihan, dan catatan bukti.
- **Dasar:** langkah 13, 16, dan 17 peta proses [AWSES](../../awses.md) bagian 3 (latihan rilis aman, pemasangan atau demo, smoke test) dan gerbang 15 pada bagian 6. Lihat juga [pemetaan](../../awses-pemetaan.md) baris `DW-PRO-M11`.

## Tujuan

Setelah lembar ini Anda dapat (a) menggladi pembaruan pada **salinan** sebelum menyentuh basis data kerja; (b) menjalankan smoke test setelah rilis dan memutuskan lanjut atau pulih berdasarkan hasilnya; (c) memulihkan dari cadangan dan membuktikan bahwa isinya kembali; (d) mengisi catatan bukti rilis dan daftar periksa gerbang 15 ringan dengan hasil yang benar-benar didapat.

## Batas keselamatan

Ini **demo lokal, bukan layanan publik**. Semua dilakukan di folder sementara komputer Anda sendiri pada basis data SQLite sintetis (`B01`, `B02`, barang contoh). Jangan mengarahkan skrip ke basis data nyata, server orang lain, atau sistem tempat kerja. Skrip tidak membaca token atau konfigurasi produksi.

## Durasi usulan

Sekitar 2 sampai 3 jam dari 10 jam modul, bukan jam tambahan.

## Kebijakan AI

Semua latihan **(AI: tanpa AI)**, mengikuti silabus dewasa bagian 9.1: AI hanya pada latihan yang menyebutnya, dan tidak satu pun latihan di sini menyebutnya. Konfigurasi, log, dan token adalah tempat rahasia bocor; jangan menempel isi berkas `.env` atau log nyata ke alat apa pun.

## Langkah kerja

### 1. Susun rangkaian rilis

Urutan yang dilatih: **gladi pada salinan, cadangan, terapkan, smoke test, lalu pulihkan bila gagal.** Gladi pada salinan tidak menjamin produksi berperilaku sama; ia menangkap kesalahan yang tidak bergantung pada lingkungan, seperti migrasi yang tidak valid.

### 2. Kode rilis lokal

`rilis_lokal.py` di folder yang sama dengan `operasi.py` dari modul. `sidik` merangkum isi basis data (skema dan baris) supaya "kembali seperti semula" dapat dibuktikan, bukan diduga. `pulihkan` di sini menyalin berkas cadangan; bandingkan dengan pendekatan API `backup` pada latihan 2 modul.

```python
import hashlib
import shutil
import sqlite3
from pathlib import Path

import operasi


def buat_demo(path):
    conn = sqlite3.connect(path)
    conn.execute(
        "CREATE TABLE barang (kode TEXT PRIMARY KEY, nama TEXT NOT NULL,"
        " stok INTEGER NOT NULL CHECK (stok >= 0))"
    )
    conn.executemany(
        "INSERT INTO barang VALUES (?, ?, ?)",
        [("B01", "Kabel contoh", 5), ("B02", "Baterai contoh", 3)],
    )
    conn.commit()
    conn.close()


def sidik(path):
    """Ringkasan isi basis data (skema dan baris), bukan byte berkasnya."""
    conn = sqlite3.connect(path)
    try:
        return hashlib.sha256("\n".join(conn.iterdump()).encode("utf-8")).hexdigest()
    finally:
        conn.close()


def smoke(path, versi_harapan, jumlah_barang):
    """Daftar (nama pemeriksaan, lulus) setelah rilis."""
    conn = sqlite3.connect(path)
    try:
        return [
            ("versi skema", operasi.versi(conn) == versi_harapan),
            ("integritas", conn.execute("PRAGMA integrity_check").fetchone()[0] == "ok"),
            ("jumlah barang", conn.execute("SELECT COUNT(*) FROM barang").fetchone()[0] == jumlah_barang),
        ]
    finally:
        conn.close()


def pulihkan(path_cadangan, path_kerja):
    shutil.copyfile(path_cadangan, path_kerja)


def rilis(path_kerja, folder, log, gladi=True):
    """Kembalikan 'SELESAI', 'BATAL', atau 'DIPULIHKAN'. Hanya untuk basis data demo."""
    target = len(operasi.MIGRASI)
    if gladi:
        salinan = str(Path(folder) / "gladi.db")
        shutil.copyfile(path_kerja, salinan)
        conn = sqlite3.connect(salinan)
        try:
            operasi.migrasi(conn, log)
        except sqlite3.Error:
            log.error("gladi gagal; rilis dibatalkan")
            return "BATAL"
        finally:
            conn.close()
        if not all(lulus for _, lulus in smoke(salinan, target, 2)):
            log.error("smoke test gladi gagal; rilis dibatalkan")
            return "BATAL"
    cadangan = str(Path(folder) / "cadangan.db")
    conn = sqlite3.connect(path_kerja)
    try:
        operasi.cadangkan(conn, cadangan)
        try:
            operasi.migrasi(conn, log)
        except sqlite3.Error:
            conn.close()
            pulihkan(cadangan, path_kerja)
            log.error("rilis gagal; dipulihkan dari cadangan")
            return "DIPULIHKAN"
    finally:
        conn.close()
    if all(lulus for _, lulus in smoke(path_kerja, target, 2)):
        return "SELESAI"
    pulihkan(cadangan, path_kerja)
    log.error("smoke test gagal; dipulihkan dari cadangan")
    return "DIPULIHKAN"
```

### 3. Skrip gladi

`jalankan_gladi.py` membuat folder sementara, lalu menjalankan rilis dengan satu migrasi ketiga yang sengaja rusak (tabel `tidak_ada` tidak ada). `mock.patch.object` hanya mengganti `operasi.MIGRASI` selama blok `with`; berkas modul tidak diubah:

```python
import io
import tempfile
from pathlib import Path
from unittest import mock

import operasi
from rilis_lokal import buat_demo, rilis, sidik

with tempfile.TemporaryDirectory() as tmp:
    kerja = str(Path(tmp) / "demo.db")
    buat_demo(kerja)
    awal = sidik(kerja)
    aliran = io.StringIO()
    log = operasi.siapkan_log("INFO", aliran)
    rusak = operasi.MIGRASI + ["ALTER TABLE tidak_ada ADD COLUMN x INTEGER"]
    with mock.patch.object(operasi, "MIGRASI", rusak):
        print("dengan gladi:", rilis(kerja, tmp, log))
        print("isi tidak berubah:", sidik(kerja) == awal)
        print("tanpa gladi:", rilis(kerja, tmp, log, gladi=False))
        print("isi kembali seperti awal:", sidik(kerja) == awal)
    print("rilis sehat:", rilis(kerja, tmp, log))
    print("isi berubah:", sidik(kerja) != awal)
    print(aliran.getvalue())
```

Jalankan dengan `python3 jalankan_gladi.py` (bukan `-I`, supaya `operasi.py` terimpor dari folder kerja). Tulis dulu prediksi Anda di latihan 1.

### 4. Catatan bukti rilis dan gerbang 15 ringan

Catatan bukti ilustratif (format bebas; bukan format alat tertentu). Semua nilai awal `NOT_RUN` atau `pending`; ubah **hanya** menurut hasil yang Anda dapat dari menjalankan skrip, dan simpan keluarannya sendiri (jangan menaruh keluaran peserta di repositori):

```text
rilis: demo-lokal-gudang
versi_skema_sebelum:
versi_skema_sesudah:
lingkungan: folder sementara, komputer sendiri, data sintetis
tanggal:
gladi: NOT_RUN
smoke: NOT_RUN
pemulihan: NOT_RUN
gerbang15: pending
catatan:
```

Gerbang 15 (siap dirilis atau didemokan) versi ringan untuk demo lokal, dari [AWSES](../../awses.md) bagian 6. Isi tiap baris dengan Ya, Tidak, atau N/A beralasan, beserta bukti berupa perintah dan hasil nyata:

| Butir | Ya, Tidak, N/A | Bukti |
| --- | --- | --- |
| Pemeriksaan yang diperlukan (gladi, smoke test) benar-benar dijalankan | | |
| Kasus gagal diverifikasi (migrasi rusak dibatalkan atau dipulihkan) | | |
| Prosedur pemulihan dilatih pada artefak yang sama dan isi terbukti kembali | | |
| Tidak ada rahasia atau data nyata di berkas, log, atau catatan | | |
| Versi, hasil, keputusan Anda, dan masalah tersisa tercatat | | |

## Latihan

1. **Prediksi.** Tanpa menjalankan `jalankan_gladi.py`, tulis keenam keluaran `print` dan jumlah baris `ERROR` di log. Setelah itu jalankan dan catat selisihnya. ______ (AI: tanpa AI)
2. **Lengkapi.** Isi lubang pada fungsi pemeriksa tabel untuk smoke test, lalu pakai sebagai pemeriksaan keempat ("tabel `mutasi` ada") pada `smoke`:
   ```python setengah-jadi
   def ada_tabel(conn, nama):
       baris = conn.execute(
           "SELECT COUNT(*) FROM sqlite_master WHERE type = 'table' AND name = ?", (___,)
       ).fetchone()
       return baris[0] ___ 1
   ```
   ______ (AI: tanpa AI)
3. **Ubah.** Jalankan rilis sehat pada basis data demo baru **sebelum** menambah pemeriksaan keempat, lalu sesudahnya. Lalu rusakkan migrasi pertama (nama tabel salah) dan amati hasil dengan dan tanpa gladi. Catat apa yang menyelamatkan isi pada tiap kasus. ______ (AI: tanpa AI)
4. **Buat.** Isi catatan bukti rilis dan tabel gerbang 15 dari hasil nyata latihan 3. Butir yang tidak Anda jalankan tetap `NOT_RUN`, bukan `PASS`. ______ (AI: tanpa AI)
5. **Jelaskan.** (a) Mengapa gladi pada salinan tidak menjamin rilis ke lingkungan lain berhasil? (b) Apa yang tidak dicakup tiga pemeriksaan smoke test, dan mengapa smoke test bukan pengganti uji? (c) Mengapa pemulihan dilatih sebelum dibutuhkan, dan apa yang membuktikan pemulihan berhasil selain pesan "dipulihkan"? ______ (AI: tanpa AI)

## Rubrik singkat

Nilai 0 (tidak ada), 1 (sebagian), 2 (benar dengan kekurangan kecil), 3 (benar dengan bukti dan mampu menjelaskan). Total 12, hanya untuk umpan balik lembar ini.

| Aspek | Bukti untuk skor 3 |
| --- | --- |
| Keselamatan | Hanya folder sementara dan data sintetis; tidak menyentuh sistem nyata |
| Rangkaian rilis | Gladi, cadangan, terapkan, smoke test, dan pulihkan berurutan dengan alasan tiap langkah |
| Bukti | Pemulihan dibuktikan dengan perbandingan isi; catatan hanya memuat hasil yang dijalankan |
| Batas | Menyebut apa yang tidak dicakup gladi dan smoke test |

## Pedoman mentor

- Pastikan setiap peserta bekerja di folder sementara. Jangan membiarkan skrip diarahkan ke basis data nyata, apa pun alasannya.
- Minta peserta menyebut prediksi **sebelum** menjalankan skrip (latihan 1); selisihnya bahan diskusi.
- Jawaban latihan 5 yang baik menyebut perbedaan lingkungan (versi, data, beban) dan bahwa pemeriksaan yang lulus hanya membuktikan hal yang diperiksa.
- Catatan bukti yang rapi tetapi berisi `PASS` untuk butir yang tidak dijalankan lebih buruk daripada catatan berisi `NOT_RUN`; beri umpan balik pada hal itu.
- Latihan ini tidak menggantikan rapat atau keputusan rilis manusia sungguhan; ia hanya latihan di data sintetis.
