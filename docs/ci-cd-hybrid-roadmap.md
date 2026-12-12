# Portable CI untuk kurikulum dan CLI

## Metadata

- Version: `v1.0.0`
- Last updated: `2026-12-12`
- Changeset: `Rencana CI/CD portabel dan evidence.`
- Tipe: `referensi`

Status: usulan implementasi. Pelacak: https://github.com/ahliweb/cac/issues/328.

## Lingkup P1

Validasi schema kurikulum, referensi, link, build dokumentasi dan CLI sesuai stack aktual; regression fixture, license/provenance materi dan artifact. Public hosted CI untuk PR tidak dipercaya, direct local CI portabel, tidak mengekspor data internal. Uji perubahan schema dan compatibility CLI; catat digest dan evidence, publish setelah release gate.

## Kontrak dan acceptance

Review AGENTS/ADR, issue dan pipeline; gunakan entrypoint kanonik yang sama di CI lokal dan hosted. Catat dependency pin, exit status, resource profile, exact SHA, pipeline digest, test report dan artifact digest jika relevan. NOT_RUN bukan verified. Test failure/retry; check wajib SUCCESS, approval manusia sesuai kebijakan, release lock dan rollback. Tidak mengubah workflow/host/secret dalam PR docs ini. Update indeks dan changelog.

## Referensi

- [GitHub secure use](https://docs.github.com/en/actions/reference/security/secure-use)
- [NIST SSDF](https://csrc.nist.gov/pubs/sp/800/218/final)
- [SLSA](https://slsa.dev/)

## Changelog

### 2026-12-12 - v1.0.0

- Baseline roadmap; belum ada perubahan runtime.
