# Agentic engineering loop untuk pembelajaran AI engineering: suplemen riset (DRAF)

- **Version:** v0.2.1
- **Last updated:** 2026-12-02
- **Status:** **DRAF**, bahan riset untuk issue #322. Bukan perubahan silabus yang disetujui, bukan keputusan pemilik, bukan izin implementasi, dan tidak memutuskan lolos tidaknya gerbang 9 atau 15. Semua butir desain, latihan, dan rubrik di sini adalah **usulan** (proposed). Agent tidak mengubah status ini.
- **Tracker:** [#322](https://github.com/ahliweb/cac/issues/322) (terbuka; PR draf #323)
- **Baseline baca:** `origin/main` `6e602d4acee64bf1d999c0992c69f8d84fa36944` (2026-11-29, dibaca dari klon lokal pada 2026-12-02). Ini pembacaan dokumen, bukan audit kode atau CI.
- **Otoritas:** ADR repo, `AGENTS.md`, dan standar lintas-portofolio internal didahulukan atas dokumen ini.
- **Changelog:**
  - v0.2.1 (2026-12-02): pilot dilengkapi rollback dan kriteria lulus atau gagal (penerimaan issue #322).
  - v0.2.0 (2026-12-02): rujukan eksternal dikoreksi menurut pemeriksaan ulang; klaim internal diperiksa ke repo (ADR-0007, ADR-0004, AWSES `awses.md`, pagar AI per program); SHA baseline diganti; pilot dikembalikan ke pagar jenjang dan kebijakan data; klaim penelitian dibatasi pada buktinya.
  - v0.1.0 (2026-12-02): draf awal sesi riset (dibuat sebagai PR draf).

## Posisi dokumen dan batas klaim

Dokumen ini suplemen independen (authored content, [ADR-0007](../architecture/adr/0007-authored-learning-content.md), berstatus `DRAF` sampai pemilik menyetujui) atas riset yang sudah ada:

- [`ai-rekayasa-perangkat-lunak.md`](ai-rekayasa-perangkat-lunak.md): dasar bukti kebijakan AI per program (issue #139).
- [`ai-assisted-discovery-design-specification-2026-11-28.md`](ai-assisted-discovery-design-specification-2026-11-28.md): tinjauan bukti discovery, desain, dan spesifikasi (#302, #304).
- [`docs/programs/awses.md`](../programs/awses.md) dan [`awses-pemetaan.md`](../programs/awses-pemetaan.md): panduan belajar AWSES dan pemetaan per program.

Dokumen ini **tidak** mengubah silabus, korpus `data/`, skema, CLI, kebijakan AI, atau status persetujuan modul dan lembar kerja. Ia tidak membuat glosarium, standar, atau siklus pesaing: peta 18 langkah yang dipakai adalah yang sudah ada di `awses.md` bagian 3.

Batas klaim penelitian untuk materi pembelajaran:

- Studi yang dikutip meneliti pengembang profesional pada tugas kerja. Tidak ada satu pun yang meneliti pelajar sekolah atau mahasiswa Indonesia pada program ini (riset #139 mencatat bukti dari pembelajar sekolah dan dari Indonesia tidak ditemukan).
- Ukuran hasil di studi itu adalah tugas selesai atau waktu penyelesaian, bukan hasil belajar. Meta-analisis yang dicatat riset #139 menemukan efek pada belajar tidak signifikan.
- Karena itu tidak ada angka dari studi yang boleh dijadikan janji hasil belajar, klaim efektivitas materi, atau alasan mewajibkan AI. Materi ini mengajarkan cara memeriksa pekerjaan, bukan cara menjadi lebih cepat.

## Disposisi (usulan)

- **Pakai ulang:** peta 18 langkah, dua gerbang, dan bukti (`awses.md` bagian 3 dan 6); batas AI (bagian 7); rubrik latihan (bagian 12).
- **Adaptasi:** satu rangkaian latihan "satu siklus kecil" yang menggabungkan wawancara kebutuhan, spesifikasi, uji dulu, review pihak kedua, dan retrospektif; hanya sebagai lembar tambahan di luar korpus bila pemilik menyetujui.
- **Tunda:** memasukkan materi ini ke modul atau lembar kerja yang sudah `disetujui`, mengubah silabus atau skema, dan memasang skill atau alat pihak ketiga.
- **Tolak:** menyalin teks, kode, atau skill dari sumber yang dirujuk; mewajibkan produk atau penyedia AI tertentu.

## Verifikasi klaim internal (2026-12-02)

Dibaca di repo pada baseline di atas; status issue dibaca dari GitHub pada hari yang sama.

- Terverifikasi: ADR-0007 (konten karangan, status `DRAF` sampai pemilik menyetujui; agent tidak menyetujui sendiri) dan ADR-0004 (tanpa data pribadi pelajar) ada di `docs/architecture/adr/`.
- Terverifikasi: `docs/riset/` berisi `ilmu-belajar-kognitif.md`, `ai-rekayasa-perangkat-lunak.md` (v0.3.1), `ai-assisted-discovery-design-specification-2026-11-28.md`, dan `osn-video-pembahasan-2026.md`; dokumen ini ditambahkan ke daftar itu.
- Terverifikasi: `awses.md` bagian 3 memuat peta 18 langkah dengan gerbang 9 (siap dikerjakan) dan 15 (siap dirilis); langkah 13 sampai 14 di sana adalah latihan rilis dan penerimaan pengguna. Pemetaan di bawah sesuai dengan peta itu.
- Terverifikasi: pagar AI per jenjang. TK dan SD tanpa alat AI generatif untuk murid; SMP demonstrasi guru tanpa akun murid dan asesmen tanpa AI; SMA, kuliah, dan dewasa mengikuti kebijakan AI program; `osn` tingkat merah tanpa AI (`awses.md` bagian 7 dan `awses-pemetaan.md` bagian 3).
- Terverifikasi: issue #302, #304, #311, #139 tertutup; #322 terbuka. Pekerjaan AWSES yang sudah ada tidak diduplikasi di sini.
- Tidak terverifikasi dan tidak diklaim: bahwa suatu modul atau lembar sudah memuat latihan loop ini. Pencarian isi modul tidak dilakukan; pemetaan per modul menunggu keputusan pemilik.

## Status bukti dan keputusan

Label mengikuti pemeriksaan rujukan 2026-12-02. VERIFIED berarti halaman atau metadata yang dikutip dibaca pada pemeriksaan itu. Halaman yang menolak akses otomatis (iso.org dan situs INFORMS, HTTP 403) dilaporkan sebagai "dilaporkan sumber, belum diverifikasi langsung".

- VERIFIED (isi sumber): artikel Dosen Ngoding (26 November 2026) menggambarkan satu loop dari wawancara kebutuhan (grilling) sampai retrospektif. "Langkah 0, tentukan stack dulu" dinyatakan penulisnya sebagai tambahan penulis. Satu tiket per sesi dengan sesi dibersihkan di antara tiket; tiket tanpa blocker dijalankan paralel di sub-agent; "task graph" adalah parafrasa laporan ini, bukan istilah artikel. Review di sub-agent berkonteks bersih terhadap kriteria penerimaan spec dan standar kode; review manusia berbasis risiko ("merge danger"); stacked diffs; umpan balik deterministik (lint, type check, tes, CI) lebih baik daripada menambah baris prompt.
- VERIFIED (metadata sumber): repositori skills Matt Pocock pada commit `fe3b143d813e0d9f0b22531e4e4c5f239745d643` (2026-11-30, GPG verified); LICENSE akar MIT. Halaman AI Hero memuat daftar skill alur utama; urutan rincinya ada di halaman tertaut yang tidak dibaca. Changelog v1.3 AI Hero (2026-10-05) mencatat penggantian konvensi `CONTEXT.md` menjadi `GLOSSARY.md`; commit git yang mengganti nama berkas milik repositori itu bertanggal 2026-09-17. Berkas tidak berubah pada 2026-10-05. Tidak ada kode sumber luar yang disalin atau dipasang.
- VERIFIED (metadata via DOI dan Crossref): Cui dkk., Management Science vol. 72 (2026): tiga eksperimen lapangan, 4.867 pengembang, 26,08% lebih banyak tugas selesai (galat baku 10,3%); abstrak menyatakan setiap eksperimen "noisy" dan hasil bervariasi antar eksperimen (Microsoft, Accenture, satu perusahaan Fortune 100).
- VERIFIED (abstrak): Becker dkk. (METR, 2025, arXiv 2507.09089): 16 pengembang dengan pengalaman AI moderat, 246 tugas di proyek matang, waktu penyelesaian 19% lebih lama. Hasil dan latar kedua studi berbeda; besaran efeknya tidak sebanding.
- VERIFIED (halaman dibaca): pembaruan METR 24 Februari 2026 menyatakan pengembang kini lebih terbantu, datanya hanya bukti yang sangat lemah untuk besarnya efek, dan bias seleksi kemungkinan membiaskan estimasi percepatan ke bawah.
- VERIFIED (sitasi): Liu dkk., "Lost in the Middle", TACL vol. 12 (2024): kinerja terbaik saat informasi relevan di awal atau akhir konteks, menurun di tengah. Pernyataan bahwa tidak ada ambang universal 120–150 ribu token adalah pernyataan penyusun laporan ini, bukan klaim makalah itu; issue memperlakukan 120–150 ribu hanya sebagai heuristik.
- VERIFIED (halaman dibaca): Anthropic, "Effective context engineering for AI agents" (29 September 2025) membahas compaction, catatan terstruktur, dan arsitektur sub-agent.
- VERIFIED (halaman dibaca): DORA 2025 menyatakan peran utama AI sebagai amplifier yang memperbesar kekuatan organisasi berkinerja tinggi ("magnifying the strengths of high-performing organizations").
- VERIFIED (halaman dibaca): NIST SP 800-218 SSDF v1.1, final, Februari 2022.
- PROPOSED: anggaran konteks adaptif, dimensi review independen, dan alur retrospektif menjadi pemeriksaan deterministik. Tidak ada kebijakan, hasil benchmark, atau kemampuan produksi yang diklaim.
- DEFERRED: pemasangan, kode produk, perubahan dependensi, perubahan perutean model, penerapan global, merge atau deploy otomatis, dan perubahan kebijakan, menunggu tinjauan yang berlaku dan keputusan pemilik.

## Pemetaan loop ke peta 18 langkah AWSES (usulan)

- Pilih stack dan batas: langkah 1. Artefak: keputusan stack yang sudah ada, pemilik, batas.
- Wawancara kebutuhan (grilling): langkah 1–8. Artefak: pertanyaan terbuka, kebutuhan atomik, istilah, catatan keputusan, prototipe sekali pakai.
- Spesifikasi dan tiket: langkah 9–10. Artefak: keputusan siap dikerjakan dan tugas kecil dengan dependensi.
- Implementasi: langkah 11. Artefak: potongan vertikal dengan uji lebih dulu, diff, hasil tes.
- Review: langkah 12. Artefak: review spesifikasi, standar, keamanan, dan kinerja bila relevan oleh pihak kedua.
- Rilis: langkah 13–17. Artefak: latihan rilis, penerimaan, keputusan siap dirilis, bukti pemulihan, sesuai yang berlaku.
- Retrospektif: langkah 18 dan setelah tiap sesi. Artefak: akar masalah, usulan pagar, tugas lanjutan.

Perubahan kecil memakai jalur ringkas hanya bila kriterianya terpenuhi. Tidak ada kode sebelum gerbang 9 bila gerbang itu berlaku. Tidak ada PR raksasa dan tidak ada merge otomatis yang bertentangan dengan kebijakan repo (satu issue satu PR, `AGENTS.md`). Review berbasis risiko tidak menggantikan persetujuan wajib. Feature flag dan stacked diff hanya pilihan bila tiap potongan dapat diuji sendiri; uji langsung di produksi tidak menggantikan pemeriksaan wajib. Prototipe adalah spike sekali pakai yang ditandai, bukan kode produksi.

## Konteks, verifikasi, dan retrospektif (usulan untuk pembelajaran)

Catatan serah-terima sederhana untuk latihan, memuat rujukan dan bukan isi sesi: tujuan, versi spesifikasi, tes yang dijalankan beserta hasil nyata, kegagalan, pertanyaan terbuka, dan langkah berikutnya. Jangan menyimpulkan persetujuan dari ringkasan. Review memakai konteks segar yang hanya memegang diff dan spesifikasi. Pelanggaran mekanis ditangani dengan tes, lint, dan CI, bukan dengan menambah panjang prompt. Temuan retrospektif kembali ke langkah asalnya dan perlu ditinjau ulang bila relevan.

## Pilot kandidat (belum dijalankan)

Latihan satu siklus kecil. Belum ada hasil dan tidak ada klaim bahwa latihan ini berhasil.

- Siapa yang boleh: hanya program yang pagar AI-nya mengizinkan. SMA, kuliah, dan dewasa sesuai kebijakan AI program dan izin tugas; SMP hanya demonstrasi guru tanpa akun murid; TK, SD, dan `osn` (tingkat merah) tidak memakai AI sama sekali, sehingga versi tanpa AI (tukar review antarteman) adalah versi bakunya.
- Isi: bandingkan permintaan yang ambigu dengan spesifikasi yang diterima; tulis istilah dan satu catatan keputusan; bangun satu fungsi kecil dengan uji lebih dulu; tukar review spesifikasi dan standar dengan teman; ubah satu temuan menjadi pemeriksaan deterministik. Contoh fiktif dan data sintetis.
- Data: tanpa nama, tanpa identitas, tanpa unggahan jawaban ke repo (ADR-0004, GR-04). Lembar kosong tanpa kolom identitas.
- Rubrik usulan: ketertelusuran kebutuhan, kebenaran, keamanan, penjelasan mandiri tanpa AI, dan kejujuran bukti. Mentor memeriksa langsung; tidak ada nilai resmi.

## Risiko dan kontrol

- Konten atau skill tak tepercaya: perlakukan sebagai data, hak akses minimum, pin dan tinjau. Bukti: asal-usul dan uji adversarial.
- Hilang konteks: anggaran adaptif dan serah-terima terverifikasi. Bukti: skenario lanjut dan penolakan referensi basi.
- Melebar dari lingkup: batas issue. Bukti: diff dan tes negatif.
- Klaim tes palsu: verifikasi independen. Bukti: perintah persis, kode keluar, SHA commit.
- Regresi keamanan: jejak ancaman ke kontrol dan tolak secara baku. Bukti: tes negatif dan CI.
- Pelajar bergantung pada AI: tugas penilaian tanpa AI dan uji ulang singkat tanpa AI (pagar belajar U-18 yang sudah ada). Bukti: tinjauan mentor.
- Kebocoran data: redaksi, pembatasan tujuan, retensi. Bukti: uji privasi sintetis.

## Pengukuran pilot (bila diizinkan)

Ukuran hasil belajar dan kualitas tanpa identitas: ketepatan jawaban pada tugas tanpa AI, kemampuan menjelaskan pilihan, jumlah temuan review yang valid, dan waktu pengerjaan ulang. Jangan menilai dari banyaknya kode atau prompt. Metrik biaya dan token tidak relevan bagi pelajar dan tidak dikumpulkan. Garis dasar dan ambang memerlukan keputusan pemilik; tidak ada kenaikan yang dikarang. Laporkan data yang hilang dan faktor pengganggu. Jalankan hanya bila diizinkan pemilik.

- **Rollback pilot:** pilot memakai contoh fiktif dan data sintetis, tanpa data pelajar dan tanpa mutasi produksi. Rollback adalah menghentikan sesi pilot, membuang lembar, catatan, dan cabang latihan yang dibuat, dan memberi pelajar versi tanpa AI. Tidak ada state yang dipulihkan, dan perubahan silabus, corpus, atau kebijakan AI tidak terjadi.
- **Kriteria lulus:** setiap siklus meninggalkan catatan serah-terima dengan SHA commit, perintah uji, dan kode keluar nyata; peninjau independen tidak menemukan gerbang yang dilompati; pelajar menjelaskan pilihannya tanpa AI; tidak ada data identitas pelajar; tidak ada perubahan aturan atau kode. Ambang numerik, bila perlu, ditetapkan pemilik sebelum pilot.
- **Kriteria gagal:** bukti hilang atau tidak dapat ditelusuri, ada jalan pintas gerbang, klaim tanpa sumber, atau data identitas terkumpul. Bila gagal, pilot dihentikan, rollback dijalankan, dan temuan dicatat di issue #322.

## Standar dan rujukan

Pemetaan penerapan, bukan sertifikasi dan bukan audit klausul. Tahun edisi ISO dilaporkan sumber sekunder dan **belum diverifikasi** ke iso.org (HTTP 403):

- ISO/IEC 42001:2023 (sistem manajemen AI): terbit menurut webstore IEC.
- ISO/IEC 27001:2022: tidak diverifikasi pada pemeriksaan; tahun disebut dari pengetahuan umum saja.
- ISO/IEC 27002:2022 (edisi terkini, menggantikan 2013).
- ISO/IEC 27005: edisi 2022 tercatat; apakah edisi terkini tidak dikonfirmasi.
- ISO/IEC 27017:2026, 27018:2025, 27701:2025: dilaporkan sumber sekunder.
- ISO/IEC 27034 (seri), 20000-1, ISO 22301, ISO/IEC 15408: bagian dan tahun belum diverifikasi; tidak ditulis di sini.
- ISO/IEC/IEEE 12207:2026 (siklus hidup): dilaporkan sumber sekunder, terbit 2026-04.

Kerangka lain: NIST SSDF v1.1; OWASP Top 10 for Agentic Applications dan Agent Control Standard (keduanya dirujuk di pengumuman OWASP GenAI 1 September 2026). Indonesia: UU 27/2022 PDP, PP 71/2019 PSE, dan UU 1/2024 (perubahan kedua UU 11/2008 tentang ITE). Halaman JDIH UU 27/2022 menampilkan kolom status yang tidak konsisten (metadata "Berlaku", bagian status "Belum Tersedia"). Periksa aturan sektoral dan perubahan lanjutan sebelum klaim kepatuhan apa pun.

1. Dosen Ngoding, *Kuliah AI Engineering pakai mattpocock/skills*: https://dosenngoding.com/blog/ai-engineering (dibaca 2026-12-02; tanpa byline, footer menyebut pemilik situs).
2. Video: https://www.youtube.com/watch?v=Zr6_B27mMZc (hanya metadata yang diverifikasi: judul, kanal, tanggal unggah 2026-12-01; transkrip tidak dibaca dan tidak ada klaim isi).
3. Matt Pocock, skills: https://github.com/mattpocock/skills/tree/fe3b143d813e0d9f0b22531e4e4c5f239745d643 ; https://www.aihero.dev/skills
4. Cui dkk., Management Science (2026): https://doi.org/10.1287/mnsc.2025.00535 (halaman INFORMS menolak akses otomatis; metadata via Crossref).
5. Becker dkk., METR (2025): https://arxiv.org/abs/2507.09089 ; pembaruan: https://metr.org/blog/2026-02-24-uplift-update/
6. Liu dkk., TACL (2024): https://aclanthology.org/2024.tacl-1.9/
7. Anthropic: https://www.anthropic.com/research/effective-context-engineering-for-ai-agents
8. DORA: https://dora.dev/research/publications/
9. NIST: https://csrc.nist.gov/pubs/sp/800/218/final
10. ISO (tidak dibuka langsung, HTTP 403): https://www.iso.org/standard/42001 ; https://www.iso.org/standard/27001 ; https://www.iso.org/standard/27017 ; https://www.iso.org/standard/27701 ; https://www.iso.org/standard/90219.html (ISO/IEC/IEEE 12207:2026; halaman 63712 adalah edisi 2017, bukan 2026).
11. Pengumuman resmi OWASP: https://genai.owasp.org/2026/09/01/owasp-genai-security-project-unveils-2026-top-10-for-llm-applications-new-agent-control-standard-and-sponsors-as-community-tops-30000-members/
12. JDIH BPK: https://peraturan.bpk.go.id/Details/229798/uu-no-27-tahun-2022 ; https://peraturan.bpk.go.id/Details/122030/pp-no-71-tahun-2019 ; https://peraturan.bpk.go.id/details/274494/uu-no-1-tahun-2024

## Verifikasi dan pembatalan

Hanya dokumentasi. Pemeriksaan yang dijalankan untuk revisi ini tercantum di deskripsi PR. Peninjau memeriksa tautan sumber, label klaim, kerahasiaan, metadata, dan entri indeks. Batalkan (revert) PR dokumen ini bila tidak konsisten. Kriteria penerimaan: bukti untuk setiap pilot yang diusulkan sebelum adopsi normatif. Tidak ada perubahan skema, data, CLI, migrasi, atau rilis.
