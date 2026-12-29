# Tinjauan playlist algoritma dan struktur data (Programmer Zaman Now)

**Status:** DRAF (bahan riset, bukan keputusan pemilik dan bukan materi kurikulum). Issue #350.
**Version:** 0.1.0 | **Tanggal tinjauan:** 2026-12-29
**Changelog:** 0.1.0 (2026-12-29): versi awal.

Dokumen ini tidak mengubah silabus, corpus, modul, atau status persetujuan apa pun. Materi video milik penerbitnya; di sini hanya ada tautan dan ringkasan dengan kata-kata sendiri.

## 1. Metode dan batas bukti

- Sumber: [playlist "Belajar Algoritma dan Struktur Data"](https://www.youtube.com/playlist?list=PLUiZOOoTSsrs), keenam videonya.
- Yang dibaca: teks subtitle otomatis berbahasa Indonesia dan deskripsi video. Transkrip tidak disimpan di repositori.
- Video tidak ditonton. Kode di layar tidak terlihat, jadi contoh kode Python di video **belum diperiksa**.
- Subtitle otomatis bisa salah dengar. Waktu di bawah adalah perkiraan per menit.

## 2. Katalog

| No | Video | Pokok isi |
| --- | --- | --- |
| 1 | [Pengenalan algoritma](https://www.youtube.com/watch?v=GlVP1tqc240) | Algoritma sebagai langkah jelas, terbatas, dengan masukan dan keluaran; resep nasi goreng sebagai contoh yang masih ambigu. Tanpa kode. |
| 2 | [Big O](https://www.youtube.com/watch?v=Sk-R6PDwP-0) | O(1), O(n), O(n²), O(log n); langkah dihitung dengan penghitung yang dicetak; pencarian linear dibandingkan binary search. |
| 3 | [Array tetap dan dinamis](https://www.youtube.com/watch?v=0D-7lhELlbw) | Akses indeks O(1), sisip di depan O(n) karena pergeseran, pertumbuhan kapasitas dan biaya diamortisasi. |
| 4 | [Linked list](https://www.youtube.com/watch?v=J6VU3zD_4BE) | Node, pointer, head; sisip di depan O(1); penunjuk ekor (tail) membuat tambah di belakang O(1). |
| 5 | [Stack](https://www.youtube.com/watch?v=crT6X14Gueg) | LIFO, push, pop, peek; dibuat dengan linked list; undo dan tombol back. |
| 6 | [Queue](https://www.youtube.com/watch?v=_D0sL8G8_gY) | FIFO, deque; dibuat dengan head dan tail; antrean permintaan saat lonjakan trafik. |

Prasyarat yang disebut video: dasar Python dan sedikit pemrograman berorientasi objek.

## 3. Peta ke modul yang ada

| Topik | Modul yang sudah membahas | Celah yang terlihat |
| --- | --- | --- |
| Big O | `content/osn/modules/search-sort.md`; `content/kuliah-coding/modules/kul-i-102.md` bagian 5 | Tidak ada aktivitas menghitung langkah dengan penghitung untuk membandingkan pencarian linear dan biner. |
| Array dinamis | `content/osn/modules/struktur-data.md`; `kul-i-102.md` | Kedua modul menyebut "amortized"/"diamortisasi" tanpa menjelaskan penggandaan kapasitas atau penyalinan. |
| Linked list | `kul-i-102.md` bagian 1 | Penunjuk ekor hanya disinggung di soal latihan. |
| Stack dan queue | `struktur-data.md`; `kul-i-102.md` | Queue dari linked list dengan head dan tail belum dicontohkan. |
| Pengertian algoritma | `content/osn/modules/dasar-pemrograman.md` | Tidak dinilai: hanya judul bagiannya yang diperiksa. |

Peta ini berdasar pencarian kata kunci dan pembacaan bagian terkait, bukan audit semua modul. Modul `sd-coding`, `smp-coding`, dan `sma-coding` yang memakai kata tumpukan atau antrean tidak diperiksa satu per satu. Linked list tidak muncul di corpus `osn`, jadi dokumen ini tidak mengusulkan menambahkannya ke sana.

## 4. Yang layak diadopsi

1. **Cetak penghitung langkah**, lalu ubah ukuran data dan bandingkan angkanya (video 2).
2. **Tunjukkan pergeseran satu per satu** saat menyisip di depan array, dari elemen paling belakang (video 3).
3. **Bangun stack dan queue dari linked list** setelah linked list dikuasai (video 5 dan 6).
4. **Bedah instruksi ambigu** ("iris bawang", "panaskan minyak") sebelum menulis kode (video 1).

Ini pertimbangan peninjau, bukan temuan yang sudah diuji pada siswa.

## 5. Catatan akurasi sebelum dipakai

| Video, waktu | Isi video | Catatan |
| --- | --- | --- |
| 2, sekitar 21:00 | Pertumbuhan O(n²) disebut "eksponensial". | Keliru: pertumbuhannya kuadratik. |
| 3, sekitar 4:00 | List Python dicontohkan sebagai array dinamis yang kapasitasnya biasanya digandakan. | CPython tidak menggandakan; tambahan kapasitasnya sekitar 1/8 ([`listobject.c`, `list_resize`](https://github.com/python/cpython/blob/main/Objects/listobject.c)). |
| 2, sekitar 27:00 sampai 28:00 | Narasi binary search menyebut perulangan `min` kurang dari `max` dan batas digeser ke tengah. | Bila ditulis persis begitu, elemen bisa terlewat atau perulangan tidak berhenti. Kode di layar belum diperiksa. Pakai versi di `search-sort.md`. |
| 4, sekitar 20:00 sampai 24:00 | Linimasa media sosial dan struk kasir sebagai contoh linked list. | Perlakukan sebagai ilustrasi, bukan bukti bahwa aplikasi nyata memakai linked list. |

## 6. Tindak lanjut

Perubahan modul berstatus `disetujui` memerlukan keputusan pemilik. Bila dikerjakan, contoh ditulis ulang sendiri dalam bahasa program modulnya (C++), bukan disalin dari video.
