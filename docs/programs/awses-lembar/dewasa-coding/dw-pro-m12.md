# Lembar Tambahan DW-PRO-M12: Templat Bukti Portofolio (DRAF)

- **Version:** v0.1.0
- **Last updated:** 2026-11-29
- **Status:** **DRAF**, belum ditinjau atau disetujui pemilik. Lembar tambahan; badan modul, keluaran portofolio, dan jam tidak berubah. Tidak ada klaim hasil tes: templat dan contoh di sini berstatus `NOT_RUN` atau berisi kekurangan yang disengaja.
- **Changelog:** v0.1.0 (2026-11-29): lembar awal (issue [#316](https://github.com/ahliweb/cac/issues/316)).

## Modul terkait

- **`DW-PRO-M12`: Proyek akhir dan persiapan portofolio** (jalur `PRO`, 10 jam). Hasil belajar menurut data: "membaca spesifikasi, membangun aplikasi kecil, uji penerimaan pengguna sintetis, petunjuk teknis".
- **Prasyarat modul:** `DW-PRO-M11`. Modul sudah memuat kriteria penerimaan K1 sampai K6, skenario UAT, README empat bagian, dan pemeriksa portofolio. Lembar ini menambah satu hal yang belum ada: **rantai bukti** dari kebutuhan ke tes ke hasil nyata, dan penjelasan mandiri atas satu keputusan rancangan.
- **Dasar:** gerbang 9 dan 15 dan aturan `NOT_RUN` pada [AWSES](../../awses.md) bagian 5 dan 6, serta rubrik bagian 12. Lihat juga [pemetaan](../../awses-pemetaan.md) baris `DW-PRO-M12`.

## Tujuan

Setelah lembar ini Anda dapat (a) menghubungkan tiap kebutuhan proyek ke tes dan ke bukti yang dapat ditelusuri; (b) membedakan `NOT_RUN`, `PASS`, `FAIL`, dan `N/A` dan hanya memberi `PASS` bila ada hasil nyata; (c) menjelaskan satu keputusan rancangan proyek Anda tanpa bantuan AI, termasuk apa yang tidak Anda uji.

## Durasi usulan

Sekitar 2 sampai 3 jam dari 10 jam modul, bukan jam tambahan, dikerjakan pada sesi uji penerimaan dan portofolio.

## Kebijakan AI

Semua latihan **(AI: tanpa AI)**, mengikuti silabus dewasa bagian 9.1: AI hanya pada latihan yang menyebutnya, dan tidak satu pun latihan di sini menyebutnya. Penjelasan mandiri (latihan 5) khusus dilakukan tanpa AI, sejalan dengan anjuran pagar belajar jalur `PRO` ("bisa menjelaskan kode ini tanpa AI?"). Bila proyek Anda sendiri memakai AI, catatan asalnya mengikuti kebijakan modul; lembar ini tidak mengubahnya. Data hanya sintetis dan tanpa identitas.

## Langkah kerja

### 1. Templat keterlacakan

Pakai kode K1 sampai K6 pada kriteria penerimaan modul sebagai kebutuhan (`req`). Satu baris menghubungkan satu kebutuhan dengan satu tes. Berkas `keterlacakan.csv` di repositori proyek Anda (bukan di repositori kurikulum):

| Kolom | Isi |
| --- | --- |
| `req` | kode kebutuhan, misalnya K2 |
| `tes` | kode tes unik, misalnya TST-02 |
| `status` | `NOT_RUN`, `PASS`, `FAIL`, atau `N/A` (beralasan di `bukti`) |
| `bukti` | kosong bila `NOT_RUN`; bila `PASS` atau `FAIL`: tanggal, versi (hash commit), perintah, hasil yang diharapkan dan yang didapat, tanpa data pribadi |

Aturan: semua tes mulai dari `NOT_RUN`. Status berubah menjadi `PASS` hanya setelah Anda menjalankan tes dan mencatat hasilnya. Pernyataan "kodenya benar" dari siapa pun, termasuk alat AI, bukan bukti. Bila kebutuhan berubah, ulangi tes yang terdampak dan kembalikan statusnya ke `NOT_RUN` sampai dijalankan lagi.

### 2. Pemeriksa keterlacakan

Pemeriksa kecil seperti pemeriksa portofolio di modul, tetapi untuk rantai bukti. `CONTOH` berisi kekurangan yang disengaja (data sintetis; hash `abc1234` hanya contoh):

```python
import csv
import io

STATUS = {"NOT_RUN", "PASS", "FAIL", "N/A"}


def periksa(teks_csv, daftar_req):
    """Kembalikan daftar temuan; kosong berarti rantai REQ ke TST lengkap."""
    baris = list(csv.DictReader(io.StringIO(teks_csv)))
    temuan = []
    punya_tes = {b["req"] for b in baris}
    for req in daftar_req:
        if req not in punya_tes:
            temuan.append(f"{req}: tidak punya tes")
    terlihat = set()
    for b in baris:
        if b["tes"] in terlihat:
            temuan.append(f"{b['tes']}: kode tes ganda")
        terlihat.add(b["tes"])
        if b["status"] not in STATUS:
            temuan.append(f"{b['tes']}: status '{b['status']}' tidak dikenal")
        elif b["status"] in ("PASS", "FAIL") and not b["bukti"].strip():
            temuan.append(f"{b['tes']}: {b['status']} tanpa bukti")
        elif b["status"] == "NOT_RUN" and b["bukti"].strip():
            temuan.append(f"{b['tes']}: NOT_RUN tetapi ada bukti")
    return temuan


CONTOH = """req,tes,status,bukti
K1,TST-01,PASS,2026-01-05 commit abc1234 uji_integrasi lulus
K2,TST-02,PASS,
K2,TST-03,NOT_RUN,
K3,TST-03,LULUS,catatan lisan
K5,TST-05,NOT_RUN,
"""

if __name__ == "__main__":
    for t in periksa(CONTOH, ["K1", "K2", "K3", "K4", "K5", "K6"]):
        print(t)
```

Simpan sebagai `periksa_keterlacakan.py`; jalankan dengan `python3 periksa_keterlacakan.py`. Pemeriksa hanya memeriksa **bentuk** rantai. Ia tidak tahu apakah tes bermutu atau apakah bukti benar.

### 3. Kartu keputusan rancangan

Pilih satu keputusan dari rancangan proyek Anda (misalnya SQLite dan `http.server` untuk belajar, satu lapisan akses data, atau lokasi validasi isian) dan tulis kartu satu halaman:

| Bagian | Pertanyaan |
| --- | --- |
| Keputusan | Apa yang dipilih? |
| Alternatif | Satu atau dua pilihan lain yang dipertimbangkan |
| Alasan | Mengapa pilihan ini untuk proyek ini |
| Risiko | Apa yang bisa salah, dan apa yang diganti untuk pemakaian sungguhan |
| Bukti | Tes atau pemeriksaan mana (kode `TST`) yang menunjang |
| Tidak diuji | Apa yang belum Anda uji dan mengapa |

### 4. Gerbang 9 dan 15 ringan untuk portofolio

Isi dengan Ya, Tidak, atau N/A beralasan serta bukti. Ini daftar periksa pribadi, bukan penilaian.

| Gerbang | Butir | Ya, Tidak, N/A | Bukti |
| --- | --- | --- | --- |
| 9 (siap dikerjakan) | Tiap kebutuhan tunggal, dapat diuji, dan punya kode | | |
| 9 | Tiap kebutuhan punya rencana tes dan statusnya `NOT_RUN` | | |
| 9 | Risiko dan data yang perlu dilindungi sudah dibahas | | |
| 15 (siap didemokan) | Tes yang diperlukan dijalankan dan statusnya sesuai hasil | | |
| 15 | Kasus gagal dan penolakan diuji | | |
| 15 | Pengguna sintetis (UAT) memeriksa hasil, kebingungan dicatat tanpa identitas | | |
| 15 | Versi, hasil, masalah tersisa, dan keputusan Anda tercatat | | |

## Latihan

1. **Prediksi.** Tanpa menjalankan, tulis jumlah temuan dan bunyi setiap temuan yang akan dicetak untuk `CONTOH` dengan daftar `K1` sampai `K6`. Lalu jalankan dan cocokkan. ______ (AI: tanpa AI)
2. **Ubah.** Perbaiki `CONTOH` supaya pemeriksa tidak mencetak apa pun, tanpa mengarang bukti: tes yang tidak pernah dijalankan dikembalikan ke `NOT_RUN`, kebutuhan tanpa tes diberi tes `NOT_RUN`, dan kode ganda atau status salah dibetulkan. Jelaskan mengapa Anda tidak menulis `PASS`. ______ (AI: tanpa AI)
3. **Buat.** Tambahkan aturan: tes yang menunjuk kebutuhan di luar `daftar_req` ditandai "yatim". Tulis uji untuk aturan itu lebih dulu (misalnya dengan `unittest`), lihat gagal, baru ubah `periksa`. ______ (AI: tanpa AI)
4. **Buat.** Isi `keterlacakan.csv` proyek Anda dari K1 sampai K6 (semua `NOT_RUN`), jalankan tes proyek, perbarui status menurut hasil nyata, lalu jalankan pemeriksa. Sertakan satu tes yang `FAIL` bila ada dan jangan dihapus. ______ (AI: tanpa AI)
5. **Jelaskan.** Siapkan kartu keputusan (langkah 3) untuk satu keputusan rancangan, lalu jelaskan secara lisan atau tertulis selama sekitar lima menit **tanpa AI** dan tanpa menyalin teks dari alat mana pun. Boleh melihat repositori Anda sendiri. Mentor mengajukan tiga pertanyaan lanjutan: "Apa yang terjadi bila X berubah?", "Bagaimana Anda tahu ini benar?", "Apa yang tidak Anda uji?". ______ (AI: tanpa AI)

## Rubrik singkat

Nilai 0 (tidak ada), 1 (sebagian), 2 (benar dengan kekurangan kecil), 3 (benar dengan bukti dan mampu menjelaskan). Total 15, hanya untuk umpan balik lembar ini, bukan nilai resmi dan bukan ambang kelulusan. Aspek mengikuti rubrik pengayaan AWSES bagian 12.

| Aspek | Bukti untuk skor 3 |
| --- | --- |
| Pemahaman masalah | Kebutuhan jelas, tunggal, dan dapat diuji |
| Rancangan | Keputusan rancangan punya alternatif dan alasan yang sesuai konteks |
| Keamanan dan integritas | Tidak ada data nyata atau rahasia; kasus penolakan dicakup |
| Pengujian | Status mengikuti hasil nyata, termasuk tes negatif; tidak ada tes fiktif atau `PASS` tanpa bukti |
| Penjelasan mandiri dan refleksi | Menjelaskan keputusan tanpa AI, menyebut yang tidak diuji, dan rencana perbaikan |

## Pedoman mentor

- Tujuan lembar ini kejujuran bukti, bukan banyaknya tes. Catatan berisi `NOT_RUN` yang jujur lebih baik daripada catatan penuh `PASS` tanpa bukti.
- Latihan 5 dilakukan langsung di depan Anda. Peserta tidak mengunggah jawaban, kartu, atau berkas bukti ke repositori kurikulum.
- Bila proyek peserta memakai AI (diatur modul), cek apakah penjelasan lisannya tetap lancar tanpa alat; kesenjangan itu bahan umpan balik, bukan hukuman.
- Jangan menilai dari banyaknya kode atau perintah. Tidak ada ambang produksi yang ditetapkan dari latihan ini.
- Persetujuan lembar ini adalah hak pemilik; mentor tidak menyatakannya "disetujui" atas nama pemilik.
