# Riset integrasi pembelajaran AhliWeb dan CAC

- Tanggal pemeriksaan: 2026-12-13.
- Status: **DRAF** — rancangan untuk review, bukan persetujuan silabus atau lisensi.
- Sumber internal: AWPDF-001, Pengembangan Diri AhliWeb.com v1.2.0 edisi visual, 9 Desember 2026 (62 halaman, disediakan pemilik untuk riset); README, AGENTS.md, data/programs.json, src/schema/program.ts, src/cli/program-registry.ts dan docs/panduan/README.md CAC diperiksa melalui GitHub. PDF sumber tidak dipublikasikan oleh perubahan ini.
- Issue: #331. Ruang lingkup: strategi, navigasi pembaca dan desain implementasi; bukan perubahan registry atau CLI.

## 1. Keputusan arah dan batas

CAC menjadi pusat kurikulum untuk masyarakat umum, pemula teknologi, praktisi dan profesi nonteknologi. Curriculum as Code menjelaskan pengelolaan kurikulum oleh pengembang, bukan syarat peserta harus belajar coding. Pertahankan nama repo, canonical CLI cac, alias osn, identitas historis AhliKoding Curriculum, tujuh ID program, kontrak API dan status kurikulum. Usulan nama payung publik: AhliWeb Curriculum; perubahan identitas formal membutuhkan ADR/persetujuan terpisah.

AWPDF adalah fondasi pengembangan diri (Guidance, Resources, Management) berlandaskan Islam; AWLF adalah kerangka penyelenggaraan belajar; AWLC adalah siklus belajar; CAC adalah sumber materi terstruktur. AWHCDS menangani pengembangan SDM. AWSES adalah panduan rekayasa software tambahan. Jangan menjadikan keyakinan atau kesehatan pribadi sebagai skor kerja, syarat akses materi umum atau data publik. Materi keislaman diberi konteks dan ditelaah ahli agama; kesehatan oleh tenaga kompeten; hukum/keuangan oleh ahli relevan.

## 2. Bukti tambahan dan penerapan

Sumber diperiksa 2026-12-13 (halaman resmi, bukan audit teks lengkap semua penelitian).
| Sumber | Prinsip | Implementasi dan batas |
| --- | --- | --- |
| [UNESCO OER 2019](https://www.unesco.org/en/legal-affairs/recommendation-open-educational-resources-oer) | Materi terbuka perlu hak adaptasi/redistribusi yang jelas | Pisahkan lisensi software dan konten; jangan menyatakan PDF AWPDF berlisensi terbuka tanpa keputusan pemegang hak. |
| [UNESCO Adult Learning 2015](https://www.unesco.org/en/legal-affairs/recommendation-adult-learning-and-education) | Literasi dan belajar sepanjang hayat | Jalur berdasarkan kebutuhan peserta dewasa, pengakuan kemampuan awal; bukan kewajiban sertifikasi formal. |
| [CAST UDL 3.0](https://udlguidelines.cast.org/more/about-guidelines-3-0/) | Variasi keterlibatan, representasi dan ekspresi hasil | Teks sederhana, contoh visual, transkrip, pilihan latihan lisan/tertulis/praktik; bukan klaim satu metode pasti efektif. |
| [DigComp 3.0, JRC 2025](https://publications.jrc.ec.europa.eu/repository/handle/JRC144121) | Kompetensi digital warga termasuk AI | Fondasi literasi informasi, komunikasi, penciptaan konten, keselamatan, pemecahan masalah; lakukan pemetaan detail sebelum klaim kesetaraan. |
| [WCAG 2.2, W3C](https://www.w3.org/TR/WCAG22/) | Aksesibilitas konten web | Target AA untuk portal, navigasi keyboard, kontras, alternatif teks, caption, pengujian manual dan otomatis; bukan klaim sudah sesuai. |
| [Riset kognitif CAC](ilmu-belajar-kognitif.md) | Retrieval, spacing, scaffolding dan umpan balik | Pertahankan status draf; gunakan latihan mengingat, praktik nyata, petunjuk bertingkat dan uji transfer. |

Rujukan awal tambahan: Dunlosky et al. (2013), https://doi.org/10.1177/1529100612453266 ; Freeman et al. (2014), https://doi.org/10.1073/pnas.1407304111 ; Chi & Wylie (2014), https://doi.org/10.1080/00461520.2014.965823 . Literatur ini dicantumkan sebagai dasar tinjauan lanjutan; jangan menyamaratakan hasil STEM ke seluruh peserta.

## 3. Pemetaan AWPDF ke calon program personal-development

Sumber: AWPDF-001 v1.2.0 hlm. 41–42 (24 inti + 6 pengayaan); ringkasan halaman 4–6; evaluasi 39–40; IDP/jurnal 54–56. ID berikut hanya usulan, bukan registry aktif. Materi sumber dijelaskan melalui ringkasan, bukan penyalinan PDF atau asetnya.

| ID | Pilar | Topik ringkas |
| --- | --- | --- |
| PD-01 | Guidance | Tujuan penciptaan |
| PD-02 | Guidance | Tauhid dan akidah |
| PD-03 | Guidance | Metodologi ilmu agama |
| PD-04 | Guidance | Fikih ibadah |
| PD-05 | Guidance | Fikih muamalah |
| PD-06 | Guidance | Niat, motivasi, tawakal |
| PD-07 | Guidance | Adab, akhlak, integritas |
| PD-08 | Guidance | Keluarga, budaya, negara, kewargaan |
| PD-09 | Resources | Keamanan publik/pribadi, risiko |
| PD-10 | Resources | Kesehatan fisik |
| PD-11 | Resources | Kesehatan mental |
| PD-12 | Resources | Waktu dan perhatian |
| PD-13 | Resources | Literasi keuangan |
| PD-14 | Resources | Belajar efektif |
| PD-15 | Resources | Berpikir kritis/konstruktif |
| PD-16 | Resources | Keterampilan dan teknologi |
| PD-17 | Management | Tujuan, visi, misi |
| PD-18 | Management | Perencanaan dan prioritas |
| PD-19 | Management | Pelaksanaan |
| PD-20 | Management | Monitoring dan indikator |
| PD-21 | Management | Evaluasi dan muhasabah |
| PD-22 | Management | Problem solving dan PDCA |
| PD-23 | Management | Konsistensi dan istiqamah |
| PD-24 | Management | Kepemimpinan dan regenerasi |
| PD-E1 | Pengayaan 1–8 | Wahyu, akal, sains |
| PD-E2 | Pengayaan 1–8 | Ateisme, agnostisisme, moralitas, makna |
| PD-E3 | Pengayaan 1–8 | Disiplin berpikir dan dialog |
| PD-E4 | Pengayaan 8–9 | Kepemimpinan dan ketaatan dalam makruf |
| PD-E5 | Pengayaan 8–9 | Keamanan publik dan fungsi negara |
| PD-E6 | Pengayaan 8–9 | Kewargaan, hukum, pengaduan |

Tiga pilar berjalan bersama. Pengayaan tidak menghambat penanganan risiko mendesak. Instrumen G/R/M pada hlm.40 merupakan refleksi sukarela, belum tervalidasi psikometrik; jangan menggabungkan skor atau memeringkat manusia. Model kematangan AWPDF hlm.39 (Awareness, Understanding, Implementation, Independence, Optimization, Empowerment) digunakan sebagai dasar rubrik perkembangan, bukan tingkatan iman. IDP dan jurnal pribadi disimpan peserta sendiri.

## 4. Katalog target dan persona

- Fondasi: personal-development, learning-to-learn (bagian atau jembatan PD-14, tidak menduplikasi), digital-foundation (nol pengalaman komputer), critical-thinking (jembatan PD-15).
- Teknologi umum: digital-productivity, digital-safety, ai-literacy, data-literacy; tersedia bagi awam dan profesional.
- Teknologi spesialis: tujuh program existing; software engineering (AWSES), UI/UX, data, AI, keamanan, DevSecOps, IoT sebagai usulan bertahap.
- Nonteknologi: business-foundation, finance-literacy, marketing-sales, communication, customer-service, project-management, leadership, research, entrepreneurship, family-life dan health-literacy. Materi kesehatan/keuangan hanya edukasi, tidak memberi diagnosis/nasihat individual.
- Persona: awam tanpa laptop, pemula dengan laptop, pekerja, UMKM, profesional, orang tua, pelajar (kebijakan usia/AI existing tetap berlaku), mentor. Tidak memaksa satu jalur yang sama; asesmen awal dan rujukan prasyarat.
- Semua ID baru di atas adalah kandidat. Jangan membuat data/<id> atau mendaftarkan program draf.

## 5. Arsitektur dan migrasi

Registry sekarang strict: id, name, sourceDocument, syllabusVersion, syllabusDate, corpusDir. CLI memerlukan adapter ProgramModule (dataFiles, audit, parseModulesIndex, moduleFindings, fidelity opsional). Penambahan baris registry saja tidak cukup. ADR-0006/0007/0008/0010/0011 tetap berlaku. Usulkan ADR baru untuk katalog lintas bidang dan schema generik bagi program baru (kompetensi, prasyarat, profil, modul, asesmen, sumber, review, lisensi, aksesibilitas). Pertahankan adapter khusus existing; metadata tambahan opsional/default atau katalog terpisah tervalidasi, jangan ubah ID/kontrak tanpa migrasi.

Urutan: ADR + requirement/traceability → silabus draf dan review → schema Zod → corpus dan registry setelah persetujuan → domain audit/prasyarat DAG dan fidelity → module index dan lembar kerja → CLI/render → unit/integration tests → docs/changeset → CI → rilis. Data versi silabus independen dari SemVer software. Katalog usulan berbentuk Markdown dahulu; jangan menjanjikan CLI sebelum tersedia.

Modul minimum: tujuan terukur, prasyarat, estimasi fleksibel, bahasa sederhana, teori, contoh, video opsional + transkrip, latihan terpandu, latihan mandiri, retrieval, refleksi, rubrik, rujukan, status dan review; sumber/izin aset terpisah. Contoh noncoding memakai bukti praktik bukan tes coding.

## 6. Penyelenggaraan

Remote-first, bukan remote-only. Peserta boleh membaca langsung dari browser, mencetak, atau belajar bersama mentor; tidak perlu akun GitHub, terminal, Git atau Bun untuk membaca repo publik. Portal aksesibel dan mobile-friendly dari CAC adalah fase berikutnya; integrasi LMS terpisah, tidak membuat CAC menjadi LMS/judge. Data individu, akun, nilai, jurnal dan sertifikat tidak di repo. Data contoh sintetis. AI opsional, petunjuk sebelum jawaban, verifikasi hasil, jangan kirim rahasia atau data sensitif. Mentor memberi contoh, peserta mencoba, mentor menilai dan mengurangi bantuan. Jika offline, sediakan materi cetak/unduhan setelah izin distribusi.

Siklus AWLC (usulan): tujuan → baca/lihat → pahami → praktik → eksplorasi → karya → evaluasi → perbaiki → bagikan jika aman. Satu sesi 30–60 menit, disesuaikan. Asesmen autentik: demonstrasi tugas, variasi baru, penjelasan alasan; nilai keterampilan bukan jam tonton. Usulan pilot 5–10 orang, baseline, post-test, retest 30 hari, pantau kebutuhan bantuan dan hambatan akses; tidak mengklaim kausalitas dari pilot kecil.

## 7. Tata kelola

ISO 21001, ISO 10015, ISO 29993 dan ISO 9001 sebagai referensi mutu; WCAG 2.2 untuk portal; ISO/IEC 27001/27002/27005/27701/27017/27018/27034, ISO 22301, ISO/IEC 20000-1, 15408 dan 42001 sebagai peta risiko sesuai ruang lingkup. UU 20/2003, UU 27/2022, UU 28/2014, PP 31/2006, Perpres 8/2012 serta SKKNI terkait perlu verifikasi hukum dan perizinan sebelum layanan formal/berbayar. Tidak ada klaim sertifikasi, kepatuhan penuh, atau penyetaraan KKNI. Lisensi MIT tooling saat ini tidak otomatis membuktikan hak redistribusi PDF sumber atau media pihak ketiga. Catat pemegang hak, lisensi per aset, atribusi, izin dan versi; usulkan lisensi konten terbuka seperti CC BY 4.0 hanya untuk materi yang haknya jelas setelah keputusan pemegang hak.

## 8. Gate penerimaan lanjutan

P0: halaman mulai tanpa CLI, katalog, contoh awal, review AWPDF dan izin.
P1: ADR/kontrak schema lintas bidang dan pilot digital-foundation/personal-development; setelah silabus disetujui, daftarkan satu per satu.
P2: program nonteknologi prioritas komunikasi, bisnis, keuangan dan manajemen; jalur teknologi umum.
P3: portal HTML aksesibel, ekspor offline, integrasi LMS terpisah bila dibutuhkan.

Setiap tahap harus punya issue atomik, review ahli, bukti validasi, regresi tujuh program, privacy-check, CI/DevSecOps, changeset, dan status aktual. Audit penuh modul existing dan uji peserta nyata belum dilakukan dalam riset ini.
