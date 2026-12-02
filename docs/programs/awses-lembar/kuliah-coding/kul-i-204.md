# Lembar tambahan KUL-I-204: kebutuhan tunggal, tes Given/When/Then, tes serentak, dan bukti gerbang 9

- **Version:** v0.1.0
- **Last updated:** 2026-11-29
- **Status:** **`draf`**. Lembar tambahan, belum disetujui pemilik. Tidak ada klaim review manusia, hasil tes, atau akreditasi.
- **Changelog:**
  - v0.1.0 (2026-11-29): versi pertama (issue #315, tindak lanjut keputusan pemilik 2026-11-29 di #304).
- **Changeset:** `.changeset/awses-lembar-kuliah-315.md` (patch).
- **Sumber:** panduan [AWSES](../../awses.md) v0.2.1 bagian 5, 6, 7, dan 12; pemetaan [awses-pemetaan.md](../../awses-pemetaan.md) baris KUL-I-204 (disposisi adaptasi).

Lembar ini **menambah** modul `kul-i-204` dan lembar kerjanya; ia tidak menggantikannya dan tidak mengubah badan modul, silabus, SKS, jam, atau kebijakan AI. Kunci dan petunjuk modul tetap di bagian "Kunci dan petunjuk" modul. Semua contoh **sintetis**: alat kelas `ALAT-001` dan anggota `ANGGOTA-DEMO-1`, `ANGGOTA-DEMO-2`. Jangan memakai nama, nomor identitas, foto, atau data nyata, dan jangan menyimpan jawaban mahasiswa di repositori ini.

## 1. Modul terkait dan CPMK

Modul: `KUL-I-204` Rekayasa Perangkat Lunak (3 SKS, S4, prasyarat `KUL-I-102`, area SE). CPMK dikutip apa adanya dari `data/kuliah-coding/courses.json` (silabus kuliah-coding v1.2.1, bagian 3.1); lembar ini tidak menambah atau mengubah CPMK.

| CPMK | Bunyi (kutipan) | Dilatih di lembar ini |
| --- | --- | --- |
| KUL-I-204-C1 | mengelola kebutuhan dan rancangan | Latihan 1 dan 2 |
| KUL-I-204-C2 | menerapkan proses iteratif, pengujian, tinjau kode | Latihan 2, 3, dan 4 |
| KUL-I-204-C3 | memakai kendali versi dan CI dalam tim | Latihan 5 (bukti gerbang 9 yang ditelusuri ke versi dan CI) |
| KUL-I-204-C4 | menerapkan rekayasa perangkat lunak berbantuan AI: menulis spesifikasi dan uji lebih dulu, meninjau dan memverifikasi kode hasil AI, dan mencatat pemakaian AI | Latihan 4 dan 6 |

Tingkat AI mata kuliah: **Hijau** (`data/kuliah-coding/ai-policy.json`): AI boleh dengan pengungkapan ringkas dan log pemakaian wajib (alat dan versi, tujuan, perintah, bagian keluaran yang dipakai); mahasiswa siap wawancara kode singkat. Ujian praktik berlaku Merah (tanpa AI), sesuai modul.

## 2. Prasyarat, tujuan, dan durasi

**Prasyarat:** bagian 1 sampai 4 modul `kul-i-204` sudah dibaca; kriteria penerimaan, uji batas, dan log AI pernah dilatih di modul; Bun dan Git terpasang (alat yang sama dengan modul).

**Tujuan.** Setelah mengerjakan lembar ini mahasiswa dapat:

1. menulis **satu kebutuhan tunggal** yang dapat diuji dan menunjuk bukti ujinya (C1);
2. menulis tes **Given/When/Then** untuk jalur normal, ditolak, dan gagal (C2);
3. menunjukkan mengapa pemeriksaan lalu penulisan harus **atomik**, dan menguji **permintaan serentak** serta **pengulangan permintaan (idempotensi)** (C2);
4. mengisi **catatan bukti gerbang 9** dengan status yang jujur, `NOT_RUN` sampai benar-benar dijalankan (C1, C3);
5. memverifikasi usulan kode dari AI sebelum dipakai dan mencatatnya di log (C4).

**Durasi usulan:** dua sesi praktikum sekitar 100 menit, di dalam beban 3 SKS (135 jam per semester) yang sudah ada. Ini usulan, bukan perubahan jam silabus; dosen menyesuaikan.

## 3. Kasus sintetis: peminjaman alat kelas

Petugas meminjamkan alat praktik. Pencatatan kertas kadang mencatat satu alat kepada dua peminjam.

**Kebutuhan tunggal REQ-001:** *Sistem mencegah dua pinjaman aktif untuk alat yang sama.*

Satu kalimat, satu hasil yang dapat diperiksa. Periksa dengan daftar ini (jawab ya atau tidak untuk setiap butir):

| Uji kebutuhan | Pertanyaan |
| --- | --- |
| Tunggal | Apakah kalimat hanya memuat satu hasil, tanpa "dan" yang menyembunyikan dua kebutuhan? |
| Dapat diuji | Dapatkah dua orang berbeda sepakat lulus atau gagalnya dari satu kejadian? |
| Relevan | Apakah ia menjawab masalah (satu alat dua peminjam)? |
| Tidak menetapkan solusi | Apakah ia tidak menyebut tabel, kunci, atau pustaka tertentu? |

Kebutuhan lain di kasus yang sama, ditulis terpisah: REQ-002 (pengguna tanpa izin ditolak) dan REQ-003 (pesan penolakan tidak membuka data peminjam lain). Memecahnya membuat setiap tes menunjuk tepat satu kebutuhan.

## 4. Langkah kerja

1. **Tulis kebutuhan dulu.** Salin REQ-001 ke catatanmu, ujilah dengan tabel bagian 3, perbaiki bila ada jawaban "tidak".
2. **Rancang tes sebelum kode** (urutan "spesifikasi dan uji lebih dulu", modul bagian 4). Isi tabel di bawah, satu tes per baris, lalu baru buka editor.
3. **Tulis kode paling sederhana** yang melulusi jalur normal, lalu tambahkan jalur ditolak.
4. **Tulis tes serentak.** Jalankan versi naif, perhatikan kegagalannya, lalu perbaiki.
5. **Tulis tes pengulangan.** Permintaan yang sama dikirim dua kali tidak boleh membuat pinjaman kedua.
6. **Isi catatan bukti gerbang 9** (bagian 6) dan serahkan ke penelaah manusia lain.

### Rencana tes (Given/When/Then)

| Tes | Given | When | Then | REQ | Status |
| --- | --- | --- | --- | --- | --- |
| TST-001 | Alat tersedia, petugas berizin | Pinjam | Satu pinjaman aktif | REQ-001 | NOT_RUN |
| TST-002 | Dua petugas memilih satu alat | Dua permintaan serentak | Tepat satu berhasil, satu ditolak karena tidak tersedia | REQ-001 | NOT_RUN |
| TST-003 | Permintaan sudah tercatat | Ulang dengan kunci dan muatan sama | Hasil sama, tidak ada pinjaman tambahan | REQ-001 | NOT_RUN |
| TST-003b | Kunci sudah dipakai | Ulang dengan kunci sama, muatan berbeda | Ditolak, data tidak berubah | REQ-001 | NOT_RUN |
| TST-004 | Pengunjung tanpa izin | Panggil operasi pinjam | Ditolak, data tidak berubah | REQ-002 | NOT_RUN |
| TST-005 | Alat sudah dipinjam | Anggota lain meminta | Penolakan tanpa identitas peminjam lain | REQ-003 | NOT_RUN |

Tabel ini rencana uji, **bukan laporan hasil**. Status berubah hanya setelah tes dijalankan dan hasilnya dicatat.

### Kode acuan (TypeScript, Bun)

Kontrak ilustratif: 201 bila tercatat, 403 bila tidak berizin, 409 bila alat tidak tersedia, 422 bila kunci dipakai ulang dengan muatan berbeda. Ini bukan spesifikasi endpoint produksi; penyimpanan di sini hanya `Map` di memori agar dapat dijalankan di kelas. Simpan sebagai `pinjam.ts`.

```ts
export type Hasil =
  | { status: 201; pinjamanId: string }
  | { status: 403 }
  | { status: 409; alasan: string }
  | { status: 422; alasan: string };

export type Permintaan = {
  kunci: string;
  alatId: string;
  anggotaId: string;
  peran: "petugas" | "pengunjung";
};

export class Penyimpanan {
  private aktif = new Map<string, string>();
  private urutan = 0;

  async ada(alatId: string): Promise<boolean> {
    await Promise.resolve();
    return this.aktif.has(alatId);
  }

  async tulis(alatId: string): Promise<string> {
    await Promise.resolve();
    const id = `PINJ-${++this.urutan}`;
    this.aktif.set(alatId, id);
    return id;
  }

  // Satu langkah tanpa jeda: periksa dan tulis tidak dapat disela.
  tambahJikaBelumAda(alatId: string): string | null {
    if (this.aktif.has(alatId)) return null;
    const id = `PINJ-${++this.urutan}`;
    this.aktif.set(alatId, id);
    return id;
  }

  jumlahAktif(): number {
    return this.aktif.size;
  }
}

// Versi naif: ada jeda (await) di antara memeriksa dan menulis.
export async function pinjamNaif(db: Penyimpanan, r: Permintaan): Promise<Hasil> {
  if (r.peran !== "petugas") return { status: 403 };
  if (await db.ada(r.alatId)) return { status: 409, alasan: "alat tidak tersedia" };
  return { status: 201, pinjamanId: await db.tulis(r.alatId) };
}

// Versi yang dijaga: periksa dan tulis satu langkah, ditambah kunci idempotensi.
export function pinjam(
  db: Penyimpanan,
  catatan: Map<string, { muatan: string; hasil: Hasil }>,
  r: Permintaan,
): Hasil {
  if (r.peran !== "petugas") return { status: 403 };
  const muatan = `${r.alatId}|${r.anggotaId}`;
  const lama = catatan.get(r.kunci);
  if (lama) {
    return lama.muatan === muatan
      ? lama.hasil
      : { status: 422, alasan: "kunci dipakai untuk muatan berbeda" };
  }
  const id = db.tambahJikaBelumAda(r.alatId);
  const hasil: Hasil = id
    ? { status: 201, pinjamanId: id }
    : { status: 409, alasan: "alat tidak tersedia" };
  catatan.set(r.kunci, { muatan, hasil });
  return hasil;
}
```

Perhatikan perbedaannya: `pinjamNaif` memberi jeda (`await`) di antara memeriksa dan menulis, sehingga dua permintaan serentak sama-sama melihat "alat bebas". Versi `pinjam` memeriksa dan menulis dalam satu langkah (`tambahJikaBelumAda`). Pada basis data sungguhan, padanannya constraint unik bersyarat atau transaksi yang dirancang sesuai penyimpanan; `Map` di memori satu proses **tidak** membuktikan keamanan serentak pada sistem berbasis banyak proses.

Simpan tes berikut sebagai `pinjam.test.ts`, lalu jalankan `bun test`. **Prediksi dulu**, sebelum menjalankan: tes mana yang menurutmu gagal, dan mengapa? Tes `TST-002 ... versi naif` ditulis untuk membuktikan bahwa kode naif melanggar REQ-001; kegagalannya adalah bukti yang ingin kamu lihat, bukan galat yang disembunyikan.

```ts
import { expect, test } from "bun:test";
import { type Permintaan, Penyimpanan, pinjam, pinjamNaif } from "./pinjam";

const dasar: Permintaan = {
  kunci: "K-1",
  alatId: "ALAT-001",
  anggotaId: "ANGGOTA-DEMO-1",
  peran: "petugas",
};

test("TST-001 pinjam normal", () => {
  const db = new Penyimpanan();
  const h = pinjam(db, new Map(), dasar);
  expect(h.status).toBe(201);
  expect(db.jumlahAktif()).toBe(1);
});

test("TST-002 serentak, versi naif melanggar REQ-001", async () => {
  const db = new Penyimpanan();
  const hasil = await Promise.all([
    pinjamNaif(db, { ...dasar, kunci: "K-1" }),
    pinjamNaif(db, { ...dasar, kunci: "K-2", anggotaId: "ANGGOTA-DEMO-2" }),
  ]);
  expect(hasil.filter((h) => h.status === 201).length).toBe(1);
});

test("TST-002 serentak, versi yang dijaga", async () => {
  const db = new Penyimpanan();
  const catatan = new Map();
  const hasil = await Promise.all([
    Promise.resolve(pinjam(db, catatan, { ...dasar, kunci: "K-1" })),
    Promise.resolve(pinjam(db, catatan, { ...dasar, kunci: "K-2", anggotaId: "ANGGOTA-DEMO-2" })),
  ]);
  expect(hasil.filter((h) => h.status === 201).length).toBe(1);
  expect(hasil.filter((h) => h.status === 409).length).toBe(1);
});

test("TST-003 retry dengan kunci dan muatan sama", () => {
  const db = new Penyimpanan();
  const catatan = new Map();
  const pertama = pinjam(db, catatan, dasar);
  const ulang = pinjam(db, catatan, dasar);
  expect(ulang).toEqual(pertama);
  expect(db.jumlahAktif()).toBe(1);
});

test("TST-003b kunci sama, muatan berbeda ditolak", () => {
  const db = new Penyimpanan();
  const catatan = new Map();
  pinjam(db, catatan, dasar);
  const h = pinjam(db, catatan, { ...dasar, alatId: "ALAT-002" });
  expect(h.status).toBe(422);
  expect(db.jumlahAktif()).toBe(1);
});

test("TST-004 pengunjung ditolak, data tidak berubah", () => {
  const db = new Penyimpanan();
  const h = pinjam(db, new Map(), { ...dasar, peran: "pengunjung" });
  expect(h.status).toBe(403);
  expect(db.jumlahAktif()).toBe(0);
});

test("TST-005 pesan penolakan tidak membuka peminjam lain", () => {
  const db = new Penyimpanan();
  const catatan = new Map();
  pinjam(db, catatan, dasar);
  const h = pinjam(db, catatan, { ...dasar, kunci: "K-2", anggotaId: "ANGGOTA-DEMO-2" });
  expect(h.status).toBe(409);
  expect(JSON.stringify(h)).not.toContain("ANGGOTA-DEMO-1");
});
```

## 5. Latihan

Tanda kebijakan AI per latihan mengikuti tingkat Hijau. `AI: boleh` berarti AI boleh dipakai dengan pengungkapan ringkas dan **log wajib** (alat dan versi, tujuan, perintah, bagian keluaran yang dipakai), dan kamu siap wawancara kode. `AI: tanpa AI` berarti latihan dikerjakan tanpa asisten AI.

| No | Latihan | CPMK | AI |
| --- | --- | --- | --- |
| 1 | Tulis REQ-002 dan REQ-003 sebagai kebutuhan tunggal; uji keduanya dengan tabel bagian 3 dan perbaiki satu kalimat yang gagal. | C1 | AI: tanpa AI |
| 2 | Untuk REQ-001, isi tabel keterlacakan dari kebutuhan ke tes (REQ, tes, hasil yang diharapkan). Tambahkan satu tes yang belum ada (misalnya alat dikembalikan lalu dipinjam lagi) dalam bentuk Given/When/Then. | C1, C2 | AI: boleh |
| 3 | Jalankan `bun test`. Jelaskan dengan kata sendiri, tanpa melihat kode, mengapa tes naif gagal dan tes `pinjam` lulus, lalu sebut satu keterbatasan tes serentak berbasis `Map`. | C2 | AI: tanpa AI |
| 4 | Minta asisten AI membuat tes serentak untuk alat lain (`ALAT-002`). Periksa: apakah tes bisa gagal bila kode salah? Apakah ada kasus batas yang terlewat? Catat kesalahan atau kelemahan yang kamu temukan. | C2, C4 | AI: boleh |
| 5 | Isi catatan bukti gerbang 9 (bagian 6) untuk REQ-001 dan tukar dengan teman sebagai penelaah; tulis dua komentar tinjau kode atas catatannya. | C1, C3 | AI: boleh |
| 6 | Tulis entri log pemakaian AI untuk latihan 4 dengan enam bidang dari modul (tanggal, alat, versi, tujuan, perintah, bagian keluaran yang dipakai). Mengapa yang dicatat perintah **dan** bagian keluaran yang dipakai, bukan hanya salah satu? | C4 | AI: tanpa AI |

Latihan 3 dan 6 sengaja tanpa AI: keduanya menguji penjelasan mandiri, yang menjadi dasar wawancara kode.

## 6. Catatan bukti gerbang 9 (siap dikerjakan)

Gerbang 9 dalam panduan AWSES bagian 6 memeriksa: kebutuhan tunggal, dapat diuji dan relevan; kecocokan UX, proses, data, akses, aturan, dan kontrak; risiko, privasi, dan kebutuhan pemulihan dibahas; tes penerimaan dirancang (atau N/A dengan alasan); reviewer memeriksa dan mengembalikan blocker ke sumbernya. Berikut bentuk catatan untuk mahasiswa; isinya milik timmu dan disimpan di repositorimu, bukan di sini.

| Butir gerbang 9 | Bukti yang dilampirkan | Penelaah (peran) | Status |
| --- | --- | --- | --- |
| Kebutuhan tunggal, dapat diuji, relevan | Teks REQ-001 dan hasil tabel bagian 3 | Rekan sebaya | pending |
| Proses, data, akses, aturan, dan kontrak cocok | Tabel peran, kontrak 201/403/409/422 | Rekan sebaya | pending |
| Risiko dan pemulihan dibahas | Catatan singkat: apa yang terjadi bila dua pinjaman aktif lolos, dan cara memulihkan | Rekan sebaya | pending |
| Tes penerimaan dirancang | Tabel TST-001 sampai TST-005 | Rekan sebaya | pending |
| Blocker dikembalikan ke sumber | Daftar komentar tinjau dan tindak lanjutnya | Penelaah | pending |

Contoh catatan mesin-baca **ilustratif** (bentuk, bukan hasil):

```yaml
slice: CAP-PINJAM
requirement: REQ-001
tests:
  - id: TST-002
    status: NOT_RUN
    evidence: null
gate9: pending
```

Aturan bukti: jangan mengubah `NOT_RUN` menjadi `PASS` karena AI atau teman berkata kodenya benar; ubahlah setelah kamu menjalankan tes dan menyalin hasil yang sebenarnya (versi kode, lingkungan, expected dan actual). Bila kebutuhan berubah, ulangi pemeriksaan yang terdampak.

## 7. Rubrik singkat (formatif)

Skala 0 sampai 3 per aspek (0 tidak ada, 1 sebagian, 2 benar dengan kekurangan kecil, 3 benar dengan bukti dan mampu menjelaskan), mengikuti rubrik AWSES bagian 12. Ini rubrik latihan, **bukan nilai resmi**; bobot dan bentuk asesmen mata kuliah ditetapkan prodi.

| Aspek | CPMK | Bukti untuk skor 3 |
| --- | --- | --- |
| Kebutuhan tunggal | C1 | Setiap kebutuhan lulus keempat uji bagian 3; setiap tes menunjuk satu REQ |
| Kualitas tes | C2 | Ada jalur normal, ditolak, serentak, dan pengulangan; ada tes yang gagal bila kode salah |
| Bukti dan versi | C3 | Catatan gerbang 9 menunjuk versi kode; status jujur; komentar tinjau ditindaklanjuti |
| Verifikasi AI dan log | C4 | Kelemahan keluaran AI ditemukan sendiri; log enam bidang lengkap; tidak ada data nyata di perintah |
| Penjelasan mandiri | C2, C4 | Menjelaskan latihan 3 tanpa AI dan tanpa melihat kode |

## 8. Pedoman mentor

Bukan kunci tunggal; jawaban setara diterima bila alasannya benar.

- **Latihan 1:** REQ-002 contoh: "Pengunjung tanpa izin tidak dapat mencatat pinjaman." REQ-003 contoh: "Penolakan karena alat tidak tersedia tidak memuat identitas peminjam lain." Kalimat gagal tipikal: memuat dua hasil dengan "dan", atau menyebut teknologi.
- **Latihan 2:** tes tambahan yang layak, misalnya alat dikembalikan lalu dipinjam lagi menghasilkan pinjaman baru yang aktif; versi sekarang belum punya operasi kembali, jadi mahasiswa boleh menulisnya sebagai tes `NOT_RUN` untuk fitur berikut.
- **Latihan 3:** tes naif diprediksi **gagal** karena kedua permintaan melihat alat bebas sebelum salah satunya menulis; `pinjam` lulus karena periksa dan tulis tidak dapat disela. Keterbatasan: `Map` satu proses; uji serentak sungguhan perlu penyimpanan nyata dan constraint di sana.
- **Latihan 4:** kelemahan yang sering muncul pada tes buatan AI: tes tidak pernah gagal (tidak ada pernyataan atas jumlah pinjaman aktif), hanya satu jalur, atau tes memeriksa implementasi bukan perilaku. Minta mahasiswa menyebut kelemahan sendiri.
- **Latihan 5:** penelaah menanyakan empat hal modul: benar, teruji, terbaca, aman.
- **Latihan 6:** perintah yang sama dapat memberi keluaran berbeda, sehingga yang diuji dan disimpan adalah kode; perintah dicatat untuk penelusuran dan bagian keluaran menunjukkan apa yang sungguh dipakai.
- **Pagar:** tidak ada data identitas di lembar atau log; ujian praktik dan penilaian penjelasan mandiri tanpa AI; jangan menjalankan percobaan keamanan pada sistem nyata.

## 9. Batas klaim

Lembar ini draf pengayaan: bukan bukti tinjauan manusia, bukan hasil uji, dan bukan akreditasi. Kontrak dan kode adalah ilustrasi pembelajaran. Status seluruh tes dalam lembar ini `NOT_RUN` sampai mahasiswa menjalankannya sendiri.
