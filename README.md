# curriculum-as-code

**Belajar untuk semua kalangan — teknologi dan nonteknologi.**

CAC dikembangkan sebagai pusat kurikulum AhliWeb untuk masyarakat umum, pemula komputer, pelajar, pekerja, praktisi, dan pengusaha. Curriculum as Code adalah cara tim mengelola kurikulum, bukan kewajiban peserta belajar coding.

## Mulai belajar di sini (tanpa instalasi)

- [Panduan belajar untuk semua](docs/panduan/belajar-untuk-semua.md) — pilih jalur, coba latihan pertama, dan pelajari cara meminta pendampingan.
- [Materi coding dewasa](content/dewasa-coding/modules/) — pekerjaan, profesi, pribadi dan bisnis.
- [Peta program sekolah dan perguruan tinggi](docs/programs/README.md) — program yang telah terdaftar.
- [Riset integrasi AWPDF/AWLF dan katalog lintas bidang](docs/riset/integrasi-pembelajaran-ahliweb-awpdf-2026-12-13.md) — **DRAF**, pengembangan diri, literasi digital, bisnis, komunikasi, dan lainnya; belum menjadi program aktif.

Anda cukup membaca melalui browser. Git, CLI, Bun dan instalasi di bawah hanya untuk pengembang atau mentor yang membutuhkan tooling. Akses materi umum tidak bergantung pada penguasaan coding. Jangan unggah data pribadi atau rahasia.

## Identitas dan riwayat teknis

> **Perubahan identitas (rename selesai, 2026-11-20):** pemilik menetapkan nama repository **ahliweb/cac**, paradigma **Curriculum as Code (CaC)**, dan identitas produk **AhliKoding Curriculum**. Perintah CLI canonical kini **`cac`** dan nama paket privat **`curriculum-as-code`**; **`osn` tetap tersedia sebagai alias kompatibel** yang berperilaku identik (kebijakan penghapusan: hanya pada rilis MAJOR, paling cepat enam bulan setelah pengumuman dan tanpa pengguna aktif; ADR-0009). Repository **di-rename in-place pada 2026-11-20** dari `ahliweb/osn` (ID repo sama; issue, PR, tag, rilis, dan riwayat terpelihara): URL repository di dokumen ini kini `ahliweb/cac`, `ahliweb/osn` hanya dialihkan, dan dilarang membuat repo baru bernama `osn`. ID program `osn`, `data/osn/`, dan data silabus tidak berubah. Baca [ADR-0009](docs/architecture/adr/0009-cac-platform-identity.md), [rencana migrasi](docs/migrations/2026-11-osn-to-cac.md), [matriks dampak](docs/migrations/2026-11-cac-impact-matrix.md), [kontrak kebutuhan](docs/requirements/identity-cac.md), dan [roadmap](docs/roadmap.md).


The original curriculum-as-code programme is the **Silabus Operasional Pembinaan OSN Informatika
2026** (v2.0, 4 September 2026): a typed, validated, versioned
representation of the 28-week operational syllabus, plus the governance
documentation that syllabus mandates.

> **Non-affiliation notice**
>
> The source document states, verbatim: *"Dokumen kurikulum independen.
> Bukan dokumen resmi Puspresnas, IA TOKI, atau IOI."* — this is an
> independent curriculum document and **not** an official document of
> **Puspresnas**, **IA TOKI**, or the **IOI** (International Olympiad in
> Informatics). This repository, as a machine-readable encoding of that
> document, inherits that non-affiliated status. It is authored by **Tim
> Riset AhliKoding.com dari AhliWeb.com** and is not published, endorsed,
> or reviewed by Puspresnas, IA TOKI, or the IOI.

## Panduan penggunaan (Bahasa Indonesia)

Panduan berorientasi tugas per peran ada di [`docs/panduan/`](docs/panduan/README.md):

- [Mulai cepat](docs/panduan/mulai-cepat.md): pemasangan dan pemeriksaan pertama.
- [Mentor OSN](docs/panduan/mentor-osn.md): kalender kohort, rencana sesi, lembar checkpoint, laporan KPI.
- [Guru SMA](docs/panduan/guru-sma.md): program `sma-coding`, silabus, data, kebutuhan lab.
- [Siswa](docs/panduan/siswa.md): lembar belajar, modul, kebijakan hint.
- [Pemilik dan peninjau](docs/panduan/pemilik-peninjau.md): review konten, keputusan, rilis.
- [Kontributor](docs/panduan/kontributor.md): alur issue sampai PR.

## What this repository is not

- **Not a judge.** It does not compile, run, or score submitted code.
- **Not an LMS.** It does not deliver lessons, track enrolment, or manage
  cohorts.
- **Not a student data store.** It holds no learner personal data. Sample
  data used anywhere in this repository is synthetic.

What it *is*: a public-readable curriculum and learning-material repository, plus schemas, domain models, CLI and rendering tools. The original OSN programme remains unchanged; the proposed expansion to general and non-technology learning is documented separately and does not register unapproved syllabi.

## Quick start (pengembang dan mentor teknis)

Prerequisites: [Bun](https://bun.sh) (the project pins `1.4.5` in CI —
see `.github/workflows/ci.yml`).

```sh
bun install
bun run format:check
bun run lint
bun run assist:check
bun run typecheck
bun test
```

## Repository map

| Path | Contents |
| --- | --- |
| `src/schema/` | Zod schemas for curriculum data — the single source of truth for both runtime validation and inferred static types (ADR-0003). |
| `src/domain/` | Domain model / business rules over parsed curriculum data: KPI engine, decision playbooks, cohort planning, learning records, and more. |
| `src/cli/` | The CLI's command handlers (`validate`, `plan`, `render`, `report`, `privacy-check`, `checklist`) and dispatcher. Two thin entries share one dispatcher: `cac.ts` (canonical `cac` command) and `index.ts` (the `osn` alias). |
| `src/render/` | Pure functions that turn domain data into mentor-facing Markdown artefacts (weekly plan, checkpoint sheet, SOP card, checklist) and the student learner sheet. |
| `src/index.ts` | Package entrypoint, built by `bun run build` into `dist/`. |
| `content/` | Authored learning-module bodies (`content/<program>/modules/<id>.md`, ADR-0007), indexed by `data/<program>/modules.json`. A module is marked `DRAF` until a human approves it; all 763 modules (OSN 10, six coding programmes 753) are `disetujui`, the 753 coding modules by the programme owner on 2026-11-20 (decision through the standard choice dialog; the reviewer's notes remain follow-up revisions, [#125](https://github.com/ahliweb/cac/issues/125)). |
| `data/programs.json` | The programme registry (ADR-0006): one entry per programme, validated by `src/schema/program.ts`. |
| `data/osn/` | The OSN programme corpus: 22 schema-validated JSON files plus the optional learning-module index `modules.json` (topic families, weeks, gates, references, assessment model, KPI definitions, playbooks, and more) plus `samples/` (synthetic learning records). The numbers differ by command on purpose: `cac validate` reports a per-programme count of corpus files (OSN 22, `sma-coding` 8, `tk-coding` 7, `kuliah-coding` 6, `dewasa-coding` 8, `sd-coding` 5, `smp-coding` 7; the optional `modules.json` is not counted), while `cac privacy-check` scans every `.json`/`.jsonl` under `data/` -- 72 files today: `data/programs.json` (1) + the 23 JSON files in `data/osn/` (22 + `modules.json`) + `data/osn/samples/learning-records.sample.jsonl` (1) + the 9 JSON files in `data/sma-coding/` (8 + `modules.json`) + the corpus files plus `modules.json` of `tk-coding` (7 + 1), `kuliah-coding` (6 + 1), `dewasa-coding` (8 + 1), `sd-coding` (5 + 1) and `smp-coding` (7 + 1). |
| `data/<id>/` (six more programmes) | `sma-coding`, `tk-coding`, `kuliah-coding`, `dewasa-coding`, `sd-coding`, `smp-coding`: each corpus is transcribed from the approved `docs/programs/<id>/silabus.md`, validated by that programme's own schemas (`src/schema/<prefix>-*.ts`), corpus audit (`src/domain/<prefix>-corpus-audit.ts`) and fidelity module (`src/cli/fidelity/<id>.ts`), all wired through the table `src/cli/program-registry.ts` (ADR-0008). `sma-coding` additionally has the optional module index `modules.json` and the grade-X foundation block `foundation.json`. |
| `tests/unit/` | Fast, isolated tests, one module at a time. |
| `tests/integration/` | Cross-module tests (requirements-register verification, full-corpus and CLI end-to-end tests). |
| `docs/development/` | Engineering process docs: testing, CI/CD, releasing, the proposed AI output quality note, and the input validation and sanitization standard. |
| `docs/architecture/` | System architecture overview, repository map, and Architecture Decision Records (`adr/`). |
| `docs/requirements/` | The requirements register and its traceability matrices. |
| `docs/cli/` | The `cac` CLI command reference (with the `osn` alias). |
| `docs/panduan/` | Panduan penggunaan berbahasa Indonesia per peran (mentor OSN, guru SMA, siswa, pemilik/peninjau, kontributor). |
| `docs/governance/` | Privacy policy, security policy, and incident-response procedure. |
| `docs/operations/` | The operational runbook, the syllabus-check procedure and `kebijakan-ai-osn.md` (AI-use policy for OSN coaching, #139). |
| `docs/silabus/` | The faithful Markdown transcription of the source syllabus PDF. |
| `docs/*.pdf` | The source syllabus document itself. |
| `docs/programs/` | Source documents of the programmes other than OSN (ADR-0006), one folder per programme id, and the level map `README.md` (TK → SD → SMP → SMA → university → adult). All six programmes are approved by the owner, registered and encoded (2026-11-19): `sma-coding` syllabus v1.4.2 (tracks A–E), `tk-coding` v1.0.3, `kuliah-coding` v1.2.1, `dewasa-coding` v1.2.1, `sd-coding` v1.1.0 and `smp-coding` v1.2.0. Each folder's `silabus.md` is the authored source of `data/<id>/` (ADR-0007). |
| `docs/riset/` | Cross-programme research (authored): `ilmu-belajar-kognitif.md` (cognitive science of effective learning) and `ai-rekayasa-perangkat-lunak.md` (AI in software engineering, the basis of the per-programme AI policies, issue [#139](https://github.com/ahliweb/cac/issues/139)); plus `ai-assisted-discovery-design-specification-2026-11-28.md` (draft evidence review on AI-assisted discovery, design and specification, input for #302 and #304; proposals only). |
| `docs/riset/agentic-engineering-loop-2026-12-02.md` | Draft supplement on an agentic engineering loop for AI-engineering learning (issue #322; proposals only). |
| `docs/riset/koleksi-qantaralit-2026-12-14.md` | Draft research on the QantaraLit collection of AI-assisted Islamic book translations, a case study for AI-assisted translation; its companion `koleksi-qantaralit-daftar-isi-2026-12-14.md` lists all 956 PDFs with direct Drive links (no programme change). |
| `.github/workflows/` | CI pipeline (`ci.yml`). |
| `.github/ISSUE_TEMPLATE/` | Bug, feature, and curriculum-change issue forms. |
| `.changeset/` | Pending changesets (see `docs/development/releasing.md`). |
| `.claude/agents/` | Claude Code executor subagents used by the orchestrator (see `AGENTS.md`). |

See `docs/architecture/repository-map.md` for the exhaustive,
directory-by-directory description.

## Command reference

All commands are run with `bun run <script>` (or directly, e.g. `bun
test`). This table matches `package.json` exactly.

| Command | Runs | Notes |
| --- | --- | --- |
| `bun install` | Install dependencies | — |
| `bun run typecheck` | `tsc --noEmit` | — |
| `bun run lint` | `biome lint .` | — |
| `bun run assist:check` | `biome check --formatter-enabled=false --linter-enabled=false .` | Enforces import organization. Neither `lint` nor `format:check` covers Biome's assist actions. |
| `bun run lint:fix` | `biome lint --write .` | — |
| `bun run format` | `biome format --write .` | — |
| `bun run format:check` | `biome format .` | Check-only, no rewrite. |
| `bun test` | `bun test` | Full test suite. |
| `bun run test:coverage` | `bun test --coverage` | Enforces the coverage gate in `bunfig.toml` (see `docs/development/testing.md`). |
| `bun run build` | `bun build ./src/index.ts --outdir dist --target bun` | — |
| `bun run validate` | `bun run src/cli/index.ts validate` (the `osn` alias of `cac validate`) | Validates `data/programs.json` and the corpus of every registered programme (or one, with `--program <id>`): schema, structural invariants, referential integrity, registry version agreement. Exits 0 clean / 1 on any finding. See `docs/cli/README.md`. |
| `bun run privacy-check` | `bun run src/cli/index.ts privacy-check` (the `osn` alias of `cac privacy-check`) | Recursively scans `data/` for direct-identifier-shaped keys (GR-04). Exits 0 clean / 1 on any finding. See `docs/cli/README.md`. |
| `bun run check:requirements` | `bun run scripts/check-requirements.ts` | Verifies `docs/requirements/register.md` and `traceability.md` are internally consistent and exhaustive. |
| `bun run check:checklist-fidelity` | `bun run scripts/check-checklist-fidelity.ts` | Verifies the §14.1/§14.2 data in `data/osn/` matches the source syllabus verbatim. |
| `bun run check:module-code` | `bun run scripts/check-module-code.ts` | Checks the fenced code of `content/**/modules/*.md` without running it: `cpp` with `g++ -std=c++17 -fsyntax-only`, `arduino` the same way against the mock `scripts/fixtures/arduino-mock/Arduino.h`, `python` with `python3 -I` `ast.parse`, `ts`/`typescript` and `js`/`javascript` with Bun's built-in `Bun.Transpiler` (syntax only, no type check); blocks marked `setengah-jadi` are skipped; indented fences are dedented. Exits 1 on a failing block or a missing `g++`/`python3`. |
| `bun run check:learner-assets` | `bun run scripts/check-learner-assets.ts` | Checks `content/<program>/gambar/*.svg` (well-formed, safe, at most 50 KB), that every image link of a learner sheet exists, and that no module or learner-sheet body starts with its own `#` title (the renderer prints it). Exits 1 on a finding. |
| `bun run check:fidelity` | `bun run scripts/check-fidelity.ts [--program <id>]` | Runs the fidelity check of every registered programme that has one (today `sma-coding`, `tk-coding`, `kuliah-coding`, `dewasa-coding`, `sd-coding`, `smp-coding`), or only `--program <id>`, via the programme table (ADR-0008). Exits 1 on drift, 2 on a usage error. |
| `bun run check:sma-fidelity` | `bun run scripts/check-sma-coding-fidelity.ts` | Verifies `data/sma-coding/*.json` matches the tables of the approved `docs/programs/sma-coding/silabus.md` cell by cell. Exits 1 on any drift. |
| `bun run changeset` | `changeset` | Interactive changeset creation. See `docs/development/releasing.md`. |
| `bun run version` | `changeset version` | Consumes changesets into `CHANGELOG.md` and bumps `package.json` version. |

## Roadmap

Milestones as tracked in the GitHub repository (`ahliweb/cac`):

| Milestone | Scope | Status |
| --- | --- | --- |
| **M1: Engineering Foundation** | Repo scaffolding, toolchain, CI/CD, release engineering, agent docs | Complete |
| **M2: Curriculum Corpus** | PDF to Markdown, requirements register, architecture docs | Complete |
| **M3: Curriculum Data Model** | Typed, validated machine-readable curriculum datasets | Complete |
| **M4: Pedagogy & Assessment** | Session template, SOP, hint policy, rubric, KPI, playbooks | Complete |
| **M5: CLI & Generators** | `cac` CLI (`osn` alias): validate, plan, render, report, checklist | Complete |
| **M6: Governance & Release** | Privacy, security, ISO mapping, runbook, v1.0.0 | Complete (v1.0.0, then v1.1.0). |
| **M7: Multi-program Foundation** | ADR-0006/0007, programme registry, `data/<program>/`, `--program` | Complete (v2.0.0). |
| **M8: OSN Learner Materials** | Learner sheet, learning modules | Complete — learner sheet and module framework shipped in v2.0.0; all ten modules exist since v2.1.0 ([#55](https://github.com/ahliweb/cac/issues/55)) and were approved by the programme owner on 2026-11-18. |
| **M9: SMA Coding Programme** | SMA coding syllabus (grades X–XII) and its corpus | Complete (2026-11-20) — syllabus v1.4.2 (tracks A, B, C, D and E, with the shared grade-X foundation block; tracks D and E are enrichment outside the CP wording and never counted as covering a CP item; v1.3 adds the AI items and the AI-use policy of section 7.4, [#139](https://github.com/ahliweb/cac/issues/139), PR #161) approved 2026-11-19 in `docs/programs/sma-coding/` and encoded into `data/sma-coding/` ([#52](https://github.com/ahliweb/cac/issues/52), [#92](https://github.com/ahliweb/cac/issues/92), [#68](https://github.com/ahliweb/cac/issues/68), [#84](https://github.com/ahliweb/cac/issues/84), [#88](https://github.com/ahliweb/cac/issues/88); v1.0 shipped in v2.1.0, v1.1 in v2.2.0, v1.2 in v2.3.0, v1.3 in v2.4.0, v1.4 in v2.5.0, v1.4.1 in v2.6.0, v1.4.2 (learning guardrails as recommendations in section 7.4, [#281](https://github.com/ahliweb/cac/issues/281)) pending release; `cac validate --program sma-coding`; `cac plan --track` and `cac render lembar-siswa --week <week-code>` support the programme ([#77](https://github.com/ahliweb/cac/issues/77)), while `render weekly`, `render checkpoint` and `render sop`, `report` and `checklist` exit 2). Done on 2026-11-20: the owner approved all 393 sma-coding modules (decision through the choice dialog, [#125](https://github.com/ahliweb/cac/issues/125); the notes of `docs/programs/catatan-tinjauan-modul.md` remain follow-up revisions). Done on 2026-11-19: 210 modules for tracks C (77), D (77) and E (56) ([#124](https://github.com/ahliweb/cac/issues/124)). Done on 2026-11-20: 154 modules for tracks A (77) and B (77) ([#237](https://github.com/ahliweb/cac/issues/237), shipped in v2.6.0). Done on 2026-11-19: the module index schema ([#106](https://github.com/ahliweb/cac/issues/106)) and 29 sma-coding modules (grade-X foundation [#107](https://github.com/ahliweb/cac/issues/107), computational maths [#87](https://github.com/ahliweb/cac/issues/87), cloud [#89](https://github.com/ahliweb/cac/issues/89), companion modules [#69](https://github.com/ahliweb/cac/issues/69) and two cross-track companion modules closing the CP gap F-LD-d/e for track A [#105](https://github.com/ahliweb/cac/issues/105)), first written as `draf`. |
| **M10: Coding Lintas Jenjang** | Coding learning programmes from kindergarten to adults, shared learning-science and AI research, per-programme AI policies | Complete (2026-11-20) — five programmes approved by the owner on 2026-11-19 and encoded into their own corpora (own schemas, corpus audit and fidelity module through the programme table, ADR-0008, [#140](https://github.com/ahliweb/cac/issues/140)): `tk-coding` ([#127](https://github.com/ahliweb/cac/issues/127)), `sd-coding` ([#128](https://github.com/ahliweb/cac/issues/128)), `smp-coding` ([#129](https://github.com/ahliweb/cac/issues/129)), `kuliah-coding` ([#130](https://github.com/ahliweb/cac/issues/130)) and `dewasa-coding` ([#131](https://github.com/ahliweb/cac/issues/131)), now at syllabus v1.0.3, v1.1.0, v1.2.0, v1.2.1 and v1.2.1 after the cross-programme bridges ([#177](https://github.com/ahliweb/cac/issues/177)); `cac validate` covers seven programmes and `bun run check:fidelity` six. Research done: cognitive science of learning ([#133](https://github.com/ahliweb/cac/issues/133), `docs/riset/ilmu-belajar-kognitif.md`) and AI in software engineering (`docs/riset/ai-rekayasa-perangkat-lunak.md`); the owner's decisions of [#139](https://github.com/ahliweb/cac/issues/139) are applied per programme: AI-use policy for OSN coaching (`docs/operations/kebijakan-ai-osn.md`), `sma-coding` v1.3 (section 7.4), `smp-coding` v1.1 (section 7.1), `kuliah-coding` v1.1 (6.3–6.5) and `dewasa-coding` v1.1 (9.1); TK and SD get no generative-AI tools for learners. Done on 2026-11-20: the first periodic review of the AI research ([#151](https://github.com/ahliweb/cac/issues/151), brought forward from May 2027 on the owner's instruction; next review May 2027, noted in the research document), with the owner's decision U-18 to add learning guardrails as recommendations to the AI policies of `sma-coding` (v1.4.2), `kuliah-coding` (v1.2.1) and `dewasa-coding` (v1.2.1), applied in [#281](https://github.com/ahliweb/cac/issues/281); the level map is `docs/programs/README.md`. Learning modules (ADR-0007) now exist for all six coding programmes (753 modules per 2026-11-20: `tk-coding` 48, `sd-coding` 168, `smp-coding` 84, `sma-coding` 393, `kuliah-coding` 24, `dewasa-coding` 36), all `disetujui` since 2026-11-20 by the programme owner's decision through the choice dialog (not a per-module human content review; the reviewer's notes remain follow-up revisions, issue [#125](https://github.com/ahliweb/cac/issues/125)); `render modul` supports them, `plan` and `render lembar-siswa` do not (only `osn` and `sma-coding`). |

See `gh issue list --repo ahliweb/cac --state all` (or the
[Issues](https://github.com/ahliweb/cac/issues) tab) for the individual
issues backing each milestone.

## AWSES — public software engineering learning guide

[AhliWeb Software Engineering Standard (AWSES)](docs/programs/awses.md) is an Indonesian, technology-neutral **draft supplementary learning guide** covering requirements, business processes, architecture, security, contracts, testing, AI-assisted engineering, release and continuous improvement. It is not a new registered programme or approved syllabus; age-appropriate AI policies and curriculum review remain in force.

## Further reading

- [`docs/riset/osn-video-pembahasan-2026.md`](docs/riset/osn-video-pembahasan-2026.md) — DRAF kurasi video pembahasan OSN Informatika, validasi per soal dan rencana pengayaan 28 minggu (#306–#309); bukan materi yang sudah disetujui.

- [`docs/development/testing.md`](docs/development/testing.md) — testing strategy and coverage gate.
- [`docs/development/ci-cd.md`](docs/development/ci-cd.md) — what CI runs and why.
- [`docs/ci-cd-hybrid-roadmap.md`](docs/ci-cd-hybrid-roadmap.md) — plan for portable CI and DevSecOps with the verified current state (plan only, #328).
- [`docs/development/releasing.md`](docs/development/releasing.md) — changesets, versioning, release procedure.
- [`docs/development/ai-quality-adoption.md`](docs/development/ai-quality-adoption.md) — proposed AI output quality checks and licence boundaries of external concept sources (reference, proposed).
- [`docs/development/input-validation-and-sanitization.md`](docs/development/input-validation-and-sanitization.md) — input validation and sanitization standard: server-side allow lists, output encoding, safe sinks, negative tests (reference).
- [`AGENTS.md`](AGENTS.md) — instructions for AI coding agents working in this repository.
- [`CONTRIBUTING.md`](CONTRIBUTING.md) — how to contribute, including proposing curriculum changes.
- Source document: [`docs/Silabus_Operasional_OSN_Informatika_2026_Siap_Pakai_AhliKoding_AhliWeb.pdf`](docs/Silabus_Operasional_OSN_Informatika_2026_Siap_Pakai_AhliKoding_AhliWeb.pdf) — Silabus Operasional Pembinaan OSN Informatika 2026, v2.0, 4 September 2026, Tim Riset AhliKoding.com dari AhliWeb.com.

## Licence

[MIT](LICENSE) — Copyright (c) 2026 Tim Riset AhliKoding.com — AhliWeb.com.

The MIT licence covers the software (schema, domain model, CLI, tooling)
in this repository. It does not by itself grant rights over the source
syllabus document's own content beyond what the document's authors have
made available here; see the source PDF for its own terms.
