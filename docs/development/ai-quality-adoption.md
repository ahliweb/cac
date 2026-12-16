# AI output quality and external concept adoption

## Metadata

- Version: `v1.0.0`
- Last updated: `2026-12-16`
- Changeset: `Add task-specific evidence-first quality guidance`
- Tipe: `referensi`

## Scope and status

Curriculum-as-code repository: the OSN Informatika 2026 syllabus and six coding programmes (TK to adult) as validated data, with schema, `cac` CLI, rendering pipeline and authored learner modules. Documentation proposal only; follow [AGENTS.md](../../AGENTS.md) and the ADRs under `docs/architecture/adr`. This note is not a skill registry or a permission grant.

## Applicable procedure

Create original beginner/non-technical and technical labs with outcomes, prerequisites, rubric, synthetic data and evidence. An independent short educational video workflow may be considered, with verified facts, original visual assets, accessibility and human review. No historical course material is copied.

1. Define the task, audience, constraints, acceptance criteria, approved stack and authority. For UI, require direction and real controls; verify keyboard, accessibility, responsive layout, loading, empty, error and permission states, and truthful claims. For comments preserve rationale, legal notices and invariants; no executable edits in comment-only review.
2. For API and cloud tasks use current contracts, input validation, authorization, data isolation, retry and timeout, secret handling and negative tests. UI style rules do not apply to backend, data, infrastructure or test-only work.
3. For educational, media and knowledge tasks verify source facts, rights, original content, data classification, provider and model provenance, reproducibility and human review. No copying of protected expression. No paid or external execution without authorization.
4. Report PASS / FAIL / NOT RUN / N/A per applicable check with evidence path or command, environment, severity and remediation; justify N/A. A required FAIL or NOT RUN blocks readiness. Run native checks without weakening them. Independent review and mandatory CI precede merge. Future implementation remains subject to ADR-0007 owner approval (an AI agent never marks content `disetujui`), the repository's required CI (`Quality`, `keamanan`) and, where the programme applies it, the AWSES gates 9/15 described in `docs/programs/awses.md`. This change alters no curriculum data, syllabus or approval status, and makes no production or runtime change.

## Sources and licence boundaries

Concept-only adoption: nothing is imported. No code, skill, file or text from these sources is copied; repositories without a licence file are all-rights-reserved and are not reused.

- [Anti-Slop](https://github.com/miqdadbadjuber/anti-slop): MIT (Miqdad Badjuber, 2026); seven skills reviewed as concepts only.
- [3D Engineering Video](https://github.com/davidalfasunarna/3d-engineering-video-claude-skills): GPL-3.0; reviewed as concepts only.
- [`davidalfasunarna/social-media`](https://github.com/davidalfasunarna/social-media) (MIT) is cited only as a concept reference; [`davidalfasunarna/http-deep-linking`](https://github.com/davidalfasunarna/http-deep-linking) is empty (0 bytes) and offers no implementation evidence.
- [WCAG 2.2](https://www.w3.org/TR/WCAG22/) and [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/) as criteria references. ISO/IEC 25010 (software product quality) is named only as a quality vocabulary reference, not a certification claim. Audit and pin any future vendor import, retain notices and record provenance.

## Changelog

### 2026-12-16 - v1.0.0

- Add task-specific evidence-first quality guidance.
