# Portable CI untuk kurikulum dan CLI

## Metadata

- Version: `v1.3.0`
- Last updated: `2026-12-12`
- Changeset: `Pin action di ci.yml ke SHA penuh (2026-12-12); baris Pin menjadi Ada. check:fidelity belum di CI (menunggu keputusan pemilik).`
- Tipe: `referensi`

Status: usulan implementasi. Pelacak: https://github.com/ahliweb/cac/issues/328.

## Lingkup P1

Validasi schema kurikulum, referensi, link, build dokumentasi dan CLI sesuai stack aktual; regression fixture, license/provenance materi dan artifact. Public hosted CI untuk PR tidak dipercaya, direct local CI portabel, tidak mengekspor data internal. Uji perubahan schema dan compatibility CLI; catat digest dan evidence, publish setelah release gate.

## Kontrak dan acceptance

Review AGENTS/ADR, issue dan pipeline; gunakan entrypoint kanonik yang sama di CI lokal dan hosted. Catat dependency pin, exit status, resource profile, exact SHA, pipeline digest, test report dan artifact digest jika relevan. NOT_RUN bukan verified. Test failure/retry; check wajib SUCCESS, approval manusia sesuai kebijakan, release lock dan rollback. Tidak mengubah workflow/host/secret dalam PR docs ini. Update indeks dan changelog.

## Kondisi nyata (diverifikasi 2026-12-12 terhadap `main` 622d315)

Sumber: `.github/workflows/ci.yml`, `.github/workflows/keamanan.yml`, `package.json`, `docs/development/ci-cd.md`, `docs/development/releasing.md`.

| Pernyataan | Status | Bukti |
| --- | --- | --- |
| Validasi schema dan korpus, build, typecheck, lint, format | Ada | job `Quality` di `ci.yml`: `format:check`, `lint`, `assist:check`, `typecheck`, `test:coverage`, `build`, `validate`, validasi CLI `cac` dan alias `osn` |
| Referensi, fidelity materi, kode contoh modul, aset pembelajar, privasi | Ada | langkah `check:requirements`, `check:module-code`, `check:learner-assets`, `privacy-check` di `ci.yml`; `check:fidelity` dan `check:checklist-fidelity` ada di `package.json`, belum dipanggil `ci.yml` |
| Leg keamanan | Ada | `keamanan.yml` (`keamanan / sast-rahasia-dependensi`): gitleaks, `bun audit`, OpenGrep terpin |
| Runner | GitHub-hosted | `ubuntu-latest` (`ci.yml`) dan `ubuntu-24.04` (`keamanan.yml`); repo publik, tidak ada runner lokal |
| Pin | Ada (2026-12-12) | Bun 1.4.5 dipin; `ci.yml` dan `keamanan.yml` memakai SHA penuh dengan komentar versi (`actions/checkout` v7.0.1, `oven-sh/setup-bun` v2.2.0; SHA diverifikasi lewat API tag GitHub) |
| Entrypoint kanonik yang sama di CI lokal dan hosted | Sebagian | perintah `bun run <skrip>` didefinisikan di `package.json` dan dipanggil workflow; belum ada satu perintah pembungkus |
| Uji kompatibilitas perubahan schema dan CLI (alias `osn`) | Sebagian | validasi CLI `cac` dan `osn` di `ci.yml`; tidak ada uji perbandingan schema antar versi |
| Artefak, digest, SBOM, provenance, penandatanganan, publish | Tidak ada | paket `private: true`; `ci-cd.md` menyatakan pipeline tidak menerbitkan rilis; `bun run build` hanya menghasilkan `dist` lokal |
| Changeset wajib di CI | Tidak ditegakkan | `releasing.md`: reviewer yang memeriksa lewat templat PR |
| Ansible, materi pedagogis | Belum ada | tidak ada inventory atau playbook di repo; bagian Ansible di bawah adalah usulan |

Hasil check pada kepala PR dicatat di PR; item acceptance tentang digest artefak, uji kegagalan, dan runbook berstatus `NOT_RUN`.

## Referensi

- [GitHub secure use](https://docs.github.com/en/actions/reference/security/secure-use)
- [NIST SSDF](https://csrc.nist.gov/pubs/sp/800/218/final)
- [SLSA](https://slsa.dev/)

## Ansible dan DevSecOps (validasi 2026-12-12)

Ansible tidak menjadi dependency wajib kurikulum/CLI. Sediakan contoh pedagogis inventory lab sintetis dan playbook idempotent tanpa secret sebagai materi opsional yang diuji syntax/lint, tanpa menyebut infrastruktur privat. DevSecOps pembelajaran: threat modeling, license/provenance sumber, scan dependency/secret, validate schema dan reproducible docs/CLI build.

DevSecOps end-to-end: threat model/data classification, review, secret/SAST/SCA dan IaC lint sesuai ekosistem, pin dependency/toolchain, SBOM/provenance/signing sesuai artifact, negative/integration/security test, release gate dan least privilege deployment, monitoring/drift/CVE/incident/rollback. Reuse pipeline kanonik dan kontrol existing; tidak menambah scanner redundan. Jika memakai Ansible, operator memakai reviewed role/inventory dan pinned isolated EE; check mode bukan sandbox, preview credential read-only, approval bound to plan/target/digest, no free-form shell/extra-vars, no secrets from PR. Uji syntax/lint, idempotence dua run dan postcondition. Bukti exact SHA/toolchain/policy/artifact digest, NOT_RUN bukan verified. Tidak ada runtime atau deployment lewat dokumen ini.

Referensi: [Ansible check mode](https://docs.ansible.com/projects/ansible/latest/playbook_guide/playbooks_checkmode.html), [SSDF](https://csrc.nist.gov/pubs/sp/800/218/final), [SLSA](https://slsa.dev/).

## Changelog

### 2026-12-12 - v1.3.0

- `ci.yml` memakai SHA penuh untuk `actions/checkout` dan `oven-sh/setup-bun`; baris Pin diubah dari Sebagian menjadi Ada. Entrypoint kanonik tetap Sebagian dan `check:fidelity` belum dipanggil CI.

### 2026-12-12 - v1.2.0

- Menambah bagian kondisi nyata terverifikasi; menandai artefak, SBOM, signing, publish, uji kompatibilitas schema, dan Ansible sebagai belum ada.

### 2026-12-12 - v1.1.0

- Rencana DevSecOps/Ansible dan acceptance criteria.

### 2026-12-12 - v1.0.0

- Baseline roadmap; belum ada perubahan runtime.
