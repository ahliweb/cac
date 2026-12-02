# Lembar Tambahan DW-PRO-M9: Kontrak API dan Idempotensi (DRAF)

- **Version:** v0.1.0
- **Last updated:** 2026-11-29
- **Status:** **DRAF**, belum ditinjau atau disetujui pemilik. Lembar tambahan; badan modul tidak berubah. Tidak ada klaim hasil tes (semua tes berstatus `NOT_RUN` sampai Anda menjalankannya).
- **Changelog:** v0.1.0 (2026-11-29): lembar awal (issue [#316](https://github.com/ahliweb/cac/issues/316)).

## Modul terkait

- **`DW-PRO-M9`: Layanan web dan API** (jalur `PRO`, 10 jam). Hasil belajar menurut data: "membuat dan memanggil API sederhana; berkas konfigurasi".
- **Prasyarat modul:** `DW-PRO-M8`. Lembar ini dikerjakan sesudah latihan modul, karena memakai kode status 400, 404, dan 409 yang sudah dikenal di sana.
- **Dasar:** contoh peminjaman alat dan kontrak ilustratif `POST /loans` pada [AWSES](../../awses.md) bagian 5, serta pembatasan laju pada bagian 8. Lihat juga [pemetaan](../../awses-pemetaan.md) baris `DW-PRO-M9`.

## Tujuan

Setelah lembar ini Anda dapat (a) menulis kontrak satu operasi API sebelum kode: masukan, kode status, dan apa yang tidak boleh bocor; (b) menjelaskan mengapa permintaan yang diulang tidak boleh membuat efek ganda dan memakai *idempotency key* untuk mencegahnya; (c) menulis tes untuk kasus normal, ditolak, bentrok, serentak, dan diulang.

## Durasi usulan

Sekitar 2 sampai 3 jam dari 10 jam modul, bukan jam tambahan. Satu sesi untuk kontrak dan tes, satu sesi untuk latihan.

## Kebijakan AI

Semua latihan **(AI: tanpa AI)**, mengikuti silabus dewasa bagian 9.1: AI hanya pada latihan yang menyebutnya, dan tidak satu pun latihan di sini menyebutnya. Data sintetis saja (`ALAT-001`, `ANGGOTA-DEMO`).

## Langkah kerja

### 1. Tulis kontrak lebih dulu

Layanan memakai Python bawaan dan seluruh keadaan di memori (tanpa jaringan), supaya kontrak dapat diuji tanpa server. Operasi: `POST /loans`, dipanggil petugas atau pengunjung demo.

| Masukan | Aturan |
| --- | --- |
| Peran pemanggil | `petugas` boleh; yang lain ditolak |
| Header `Idempotency-Key` | wajib, nilai bebas yang unik per niat meminjam |
| Badan `toolId` | berbentuk `ALAT-` dan tiga angka |
| Badan `memberId` | berbentuk `ANGGOTA-` dan empat huruf besar (kode demo, bukan nama) |

| Kode | Arti | Isi jawaban |
| --- | --- | --- |
| 201 | pinjaman tercatat (juga untuk ulangan sah dengan kunci dan isian sama) | `loanId`, `toolId`, `status` |
| 400 | isian atau kunci tidak valid | pesan umum |
| 403 | pemanggil tidak berizin | pesan umum |
| 409 | alat tidak tersedia | pesan umum, **tanpa** identitas peminjam |
| 422 | kunci sudah dipakai untuk isian lain | pesan umum |

Pilihan di tabel ini adalah keputusan rancangan, bukan aturan HTTP: bentrok dengan keadaan alat memakai 409 (seperti stok kurang di modul), sedangkan kunci yang dipakai ulang untuk isian berbeda diberi kode lain agar klien dapat membedakannya. Hanya hasil **201** yang disimpan untuk diulang, karena 409 bergantung pada keadaan sekarang dan dapat berubah.

Tes yang direncanakan (dari kebutuhan REQ-001 sampai REQ-003 di AWSES bagian 5). Seluruhnya `NOT_RUN`:

| Tes | Given | When | Then | Status |
| --- | --- | --- | --- | --- |
| TST-001 | alat tersedia, petugas | pinjam | 201, satu pinjaman aktif | NOT_RUN |
| TST-002 | satu alat, banyak permintaan serentak | semua dikirim | tepat satu 201, sisanya 409 | NOT_RUN |
| TST-003 | pinjaman sudah tercatat | kirim ulang dengan kunci dan isian sama | jawaban sama, tidak ada pinjaman tambahan | NOT_RUN |
| TST-004 | pengunjung | pinjam | 403, tidak ada perubahan | NOT_RUN |
| TST-005 | alat sudah dipinjam | peminjam lain meminta | 409 tanpa identitas siapa pun | NOT_RUN |

### 2. Layanan acuan

`pinjam.py`. Pemeriksaan izin dan isian terjadi **sebelum** efek apa pun. Pencarian kunci, pemeriksaan ketersediaan, dan pencatatan dilakukan di bawah satu *lock* supaya tidak dapat disela permintaan lain:

```python
import json
import re
import threading

POLA_ALAT = re.compile(r"^ALAT-[0-9]{3}$")
POLA_ANGGOTA = re.compile(r"^ANGGOTA-[A-Z]{4}$")


class LayananPinjam:
    """Layanan peminjaman sintetis. Seluruh keadaan ada di memori."""

    def __init__(self, daftar_alat):
        self._kunci = threading.Lock()
        self._alat = set(daftar_alat)
        self._aktif = {}      # kode alat -> kode anggota demo
        self._tercatat = {}   # idempotency key -> (sidik badan, isi pinjaman)
        self._urut = 0

    def pinjam(self, peran, kunci_idem, badan):
        """Mengembalikan pasangan (status, isi) untuk POST /loans."""
        if peran != "petugas":
            return 403, {"galat": "tidak berizin"}
        if not kunci_idem or not isinstance(badan, dict):
            return 400, {"galat": "isian tidak valid"}
        alat, anggota = badan.get("toolId"), badan.get("memberId")
        if not (isinstance(alat, str) and POLA_ALAT.match(alat)
                and isinstance(anggota, str) and POLA_ANGGOTA.match(anggota)):
            return 400, {"galat": "isian tidak valid"}
        sidik = json.dumps(badan, sort_keys=True)
        with self._kunci:
            ada = self._tercatat.get(kunci_idem)
            if ada is not None:
                if ada[0] != sidik:
                    return 422, {"galat": "kunci sudah dipakai untuk isian lain"}
                return 201, ada[1]
            if alat not in self._alat or alat in self._aktif:
                return 409, {"galat": "alat tidak tersedia"}
            self._urut += 1
            isi = {"loanId": f"PJM-{self._urut:03d}", "toolId": alat, "status": "AKTIF"}
            self._aktif[alat] = anggota
            self._tercatat[kunci_idem] = (sidik, isi)
            return 201, isi

    def jumlah_aktif(self, alat):
        with self._kunci:
            return 1 if alat in self._aktif else 0
```

### 3. Retry aman dan pembatasan laju

Klien yang mengulang permintaan setelah gangguan hanya aman bila operasinya idempoten: tanpa kunci, ulangan `POST /loans` setelah *timeout* dapat membuat pinjaman ganda. Bila layanan menolak dengan **429** dan `Retry-After` (AWSES bagian 8), penolakan itu harus terjadi sebelum efek samping, dan klien menunggu sesuai header. Layanan di atas **belum** membatasi laju; fungsi klien berikut hanya mengulang pada 429 dan memakai kunci yang sama pada semua percobaan:

```python
def kirim_ulang(panggil, maks_coba=3, tidur=lambda detik: None):
    """Ulangi panggilan bila 429; panggil() mengembalikan (status, isi, header)."""
    for ke in range(1, maks_coba + 1):
        status, isi, header = panggil()
        if status != 429 or ke == maks_coba:
            return status, isi
        tidur(int(header.get("Retry-After", 2 ** ke)))
```

### 4. Tes

`uji_pinjam.py`, dijalankan dengan `python3 -m unittest uji_pinjam` (bukan `-I`, supaya `pinjam.py` terimpor dari folder kerja). Blok ini memuat TST-001, TST-002, TST-004, uji kunci yang dipakai untuk isian lain, dan uji klien. TST-003 Anda tulis di latihan 2 dan TST-005 di latihan 4.

```python
import threading
import unittest

from pinjam import LayananPinjam, kirim_ulang

BADAN = {"toolId": "ALAT-001", "memberId": "ANGGOTA-DEMO"}


class UjiPinjam(unittest.TestCase):
    def setUp(self):
        self.layanan = LayananPinjam(["ALAT-001", "ALAT-002"])

    def test_tst001_normal(self):
        status, isi = self.layanan.pinjam("petugas", "k-1", BADAN)
        self.assertEqual(status, 201)
        self.assertEqual(isi["status"], "AKTIF")
        self.assertEqual(self.layanan.jumlah_aktif("ALAT-001"), 1)

    def test_tst002_serentak(self):
        hasil = []

        def kerja(nomor):
            hasil.append(self.layanan.pinjam("petugas", f"k-{nomor}", BADAN)[0])

        utas = [threading.Thread(target=kerja, args=(n,)) for n in range(8)]
        for u in utas:
            u.start()
        for u in utas:
            u.join()
        self.assertEqual(sorted(hasil), [201] + [409] * 7)

    def test_tst004_ditolak(self):
        status, _ = self.layanan.pinjam("pengunjung", "k-1", BADAN)
        self.assertEqual(status, 403)
        self.assertEqual(self.layanan.jumlah_aktif("ALAT-001"), 0)

    def test_kunci_dipakai_untuk_isian_lain(self):
        self.layanan.pinjam("petugas", "k-1", BADAN)
        status, _ = self.layanan.pinjam(
            "petugas", "k-1", {"toolId": "ALAT-002", "memberId": "ANGGOTA-DEMO"}
        )
        self.assertEqual(status, 422)
        self.assertEqual(self.layanan.jumlah_aktif("ALAT-002"), 0)

    def test_kirim_ulang_menunggu_retry_after(self):
        jawaban = iter([(429, {}, {"Retry-After": "5"}), (201, {"ok": True}, {})])
        tunggu = []
        status, _ = kirim_ulang(lambda: next(jawaban), tidur=tunggu.append)
        self.assertEqual((status, tunggu), (201, [5]))


if __name__ == "__main__":
    unittest.main()
```

Tes serentak tidak membuktikan ketiadaan *race*: ia hanya satu percobaan. Ubah kode (latihan 5) untuk memahami apa yang dijaga oleh *lock*.

## Latihan

1. **Prediksi.** `ALAT-001` tersedia. Tanpa menjalankan, tulis pasangan (kode status, `status` atau `galat`) untuk enam permintaan berurutan: (a) petugas, kunci `k-1`, `ALAT-001` untuk `ANGGOTA-DEMO`; (b) ulangan persis (a); (c) petugas, kunci `k-2`, `ALAT-001` untuk `ANGGOTA-LAIN`; (d) petugas, kunci `k-1`, `ALAT-002` untuk `ANGGOTA-DEMO`; (e) pengunjung, kunci `k-3`, `ALAT-002`; (f) petugas tanpa kunci. ______ (AI: tanpa AI)
2. **Lengkapi.** Tulis tes TST-003 (ulang dengan kunci dan isian sama): `pertama = ______`, `kedua = ______`, `self.assertEqual(______, ______)`, lalu periksa bahwa `jumlah_aktif("ALAT-001")` tetap 1. ______ (AI: tanpa AI)
3. **Ubah.** Tim Anda memilih 409 untuk kunci yang dipakai ulang dengan isian berbeda. Ubah tesnya lebih dulu, lihat gagal, baru ubah kode, lalu tulis dua kalimat tentang akibatnya bagi klien yang harus membedakan "alat tidak tersedia" dari "kunci salah pakai". ______ (AI: tanpa AI)
4. **Buat.** Tulis TST-005 sebagai tes: setelah `ANGGOTA-DEMO` meminjam `ALAT-001`, peminjam lain mendapat 409 yang isinya tidak memuat kode anggota mana pun. Lalu ubah pesan 409 sementara agar memuat `memberId` peminjam pertama dan pastikan tesnya gagal. ______ (AI: tanpa AI)
5. **Jelaskan.** (a) Mengapa ulangan tanpa kunci dapat membuat pinjaman ganda dan apa yang dijamin kunci? (b) Mengapa hasil 409 tidak disimpan di `_tercatat`? (c) Pindahkan pemeriksaan ketersediaan ke luar `with self._kunci:` dan jelaskan dengan tabel dua langkah apa yang dapat terjadi pada dua permintaan serentak. (d) Mengapa penolakan 429 harus sebelum efek samping? ______ (AI: tanpa AI)

## Rubrik singkat

Nilai 0 (tidak ada), 1 (sebagian), 2 (benar dengan kekurangan kecil), 3 (benar dengan bukti dan mampu menjelaskan). Total 12, hanya untuk umpan balik lembar ini.

| Aspek | Bukti untuk skor 3 |
| --- | --- |
| Kontrak | Kode status dan isian tertulis sebelum kode, dengan alasan tiap pilihan |
| Idempotensi | Ulangan sah memberi hasil sama tanpa efek ganda; pemakaian ulang kunci untuk isian lain ditolak |
| Keamanan dan privasi | Izin diperiksa di layanan; pesan galat tidak membuka data pihak lain |
| Bukti | Tes dijalankan sendiri dan hasilnya dicatat apa adanya; tes yang belum dijalankan tetap `NOT_RUN` |

## Pedoman mentor

- Ukuran keberhasilan: peserta menjelaskan **mengapa** kode status dan kunci idempotensi dipilih, bukan sekadar membuat tes lulus.
- Latihan 3 dan 5 menanyakan trade-off; terima jawaban lain yang beralasan, karena kode 409 atau 422 untuk kunci salah pakai adalah pilihan rancangan.
- Tes serentak (TST-002) bukan bukti bebas *race*; arahkan peserta ke latihan 5(c) agar memahami batasnya.
- Pertahankan data sintetis. Hentikan latihan bila peserta mengganti kode demo dengan nama atau identitas nyata.
- Jangan menjalankan layanan latihan di luar komputer peserta sendiri.
