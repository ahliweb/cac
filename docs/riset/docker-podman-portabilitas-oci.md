# Riset: Docker, Podman dan portabilitas OCI

- Version: v0.1.0
- Last updated: 2026-12-30
- Status: DRAF (riset, bukan silabus/corpus). [#355](https://github.com/ahliweb/cac/issues/355); baseline 3a6cf8773aa53921d8006a1e7ce6a770c34f544b.

## Tujuan belajar

Membedakan image OCI, engine, Compose, isolation dan pemulihan. Docker Engine memakai daemon; Podman CLI lokal daemonless, keduanya mendukung rootless. Podman Compose memakai provider eksternal. OCI image tidak menjamin kesetaraan fitur. Rootless bukan sandbox kode tidak tepercaya.

| Lab usulan | Aktivitas | Bukti belajar |
| --- | --- | --- |
| 1 | Bandingkan image OCI dan arsitektur platform di VM disposable | Catat digest/platform dan versi engine; jangan mengasumsikan parity |
| 2 | Jalankan proses latihan rootless non-root | Catat UID/GID dan limit, tanpa socket/privileged/file sensitif |
| 3 | Jalankan Compose web dan DB latihan dengan provider terpin | Catat DNS, port, readiness/exit; jelaskan bahaya alias global |
| 4 | Backup data contoh, restore ke volume baru | Cocokkan checksum/jumlah record, tidak ada dua writer |
| 5 | Simulasikan health failure dan rollback VM | Catat keputusan stop, pemulihan, verifikasi dan SHA/digest/log tersamar |

Instruktur menyediakan VM disposable, image terpin dan data sintetis; tanpa kredensial produksi. Engine kedua opsional; jangan hapus data/engine dari laptop siswa. Nilai pemahaman konsep, reproduktibilitas, keamanan dan refleksi, bukan klaim performa. Laporkan VERIFIED/NOT_RUN/BLOCKED; seluruh lab NOT_RUN. Adopsi silabus/corpus perlu review pendidik menurut ADR-0007.
## References / Referensi

- [Podman CLI](https://docs.podman.io/en/latest/markdown/podman.1.html)
- [Compose provider](https://docs.podman.io/en/latest/markdown/podman-compose.1.html)
- [Podman API service](https://docs.podman.io/en/latest/markdown/podman-system-service.1.html)
- [Quadlet](https://docs.podman.io/en/latest/markdown/podman-systemd.unit.5.html)
- [OCI specification](https://github.com/opencontainers/image-spec)
- [Rootless Docker](https://docs.docker.com/engine/security/rootless/)
- [GitHub runner requirements](https://docs.github.com/en/actions/hosting-your-own-runners/managing-self-hosted-runners/about-self-hosted-runners)
