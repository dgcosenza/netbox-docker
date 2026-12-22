# NetBox for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/netbox-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/netbox-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/netbox-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/netbox-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/netbox-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/netbox-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/netbox-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/netbox-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/netbox-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/netbox-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/netbox-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/netbox-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18141/badge)](https://www.bestpractices.dev/projects/18141)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fnetbox%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/netbox-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fnetbox%2Fsupply-chain.json)](https://github.com/dgcosenza/netbox-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fnetbox%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/netbox-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/netbox-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/netbox-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/netbox-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/netbox-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/netbox-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/netbox-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/netbox-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/netbox-docker?label=version&logo=github)](https://github.com/dgcosenza/netbox-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/netbox-docker?label=released&logo=github)](https://github.com/dgcosenza/netbox-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/netbox-docker?logo=github)](https://github.com/dgcosenza/netbox-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/netbox?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/netbox)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/netbox/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/netbox)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/netbox-docker/pkgs/container/netbox)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/netbox-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-Apache--2.0-green?logo=opensourceinitiative&logoColor=white)](https://github.com/netbox-community/netbox/blob/main/LICENSE.txt)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/netbox-docker?logo=github)](https://github.com/dgcosenza/netbox-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [NetBox](https://netboxlabs.com/oss/) — open-source IPAM and DCIM infrastructure source of truth built on Debian 13 Python 3.13 + Gunicorn. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/netbox`](https://hub.docker.com/r/dgcosenza/netbox)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/netbox`](https://github.com/dgcosenza/netbox-docker/pkgs/container/netbox) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/netbox`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/netbox-docker`](https://github.com/dgcosenza/netbox-docker)
- **Upstream Application:** [`netbox-community/netbox`](https://netboxlabs.com/oss/) (`Apache-2.0`)

---

## Overview

`dgcosenza/netbox` builds official tagged releases of NetBox on Debian 13 (`trixie-slim`) for `linux/amd64` and `linux/arm64`:

- **Rootless & read-only rootfs ready:** Runs as `USER netbox` (`1000:1000`) on port `8080` under `tini`, verified end-to-end against `dgcosenza/postgresql` and `dgcosenza/valkey` with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Docker Secrets native:** Supports `SECRET_KEY_FILE`, `DB_PASSWORD_FILE`, and `REDIS_PASSWORD_FILE`.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| NetBox | `4.7.8` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 154.6 MB, arm64: 153.7 MB` |
| Last verified build (UTC) | `2026-12-22` |
| Published multi-arch digest | `dgcosenza/netbox@sha256:c8193e4d8f362b0d570d598b8f132ead94c5c8246728e2e4693239772ee4b698` |
| GHCR mirror | `ghcr.io/dgcosenza/netbox@sha256:c8193e4d8f362b0d570d598b8f132ead94c5c8246728e2e4693239772ee4b698` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/netbox@sha256:c8193e4d8f362b0d570d598b8f132ead94c5c8246728e2e4693239772ee4b698` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (37 upstream-unfixed) |

**Recent upstream changes:**
- [#23959](https://github.com/netbox-community/netbox/issues/23959) - Restyle the browsable REST API to match the NetBox UI and remove its dependency on the outdated Bootstrap and...
- [#23788](https://github.com/netbox-community/netbox/issues/23788) - Avoid lock contention among concurrent REST API writes and bulk imports by updating cached counters (e.g. a d...
- [#23406](https://github.com/netbox-community/netbox/issues/23406) - Restrict the counts displayed on the Images, Journal, Jobs, and Contacts tabs to objects the user has permiss...
- [#23491](https://github.com/netbox-community/netbox/issues/23491) - Display the cable path of each channel subinterface in the connection panel and cable trace of a channelized...
- [#23636](https://github.com/netbox-community/netbox/issues/23636) - Restore a data source's overdue recurring synchronization when the data source is saved, if its scheduled bac...

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-113351`, `CVE-2026-115506`, `CVE-2026-117610`, `CVE-2026-118370`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-12064` (+27 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/netbox`), **GHCR** (`ghcr.io/dgcosenza/netbox`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/netbox`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/netbox-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `4.7.7-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `4.7.7`) | Moving | Latest Debian 13 rebuild of that NetBox release. |
| `4` | Moving | Latest verified NetBox v4 build. |
| `latest` | Moving | Latest verified NetBox build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays — see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/netbox:4.7.7@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/netbox:4.7.7@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/netbox:4.7.7@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | End-to-end smoke-tested with PostgreSQL + Valkey under `--read-only --cap-drop ALL`, Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | End-to-end smoke-tested with PostgreSQL + Valkey under `--read-only --cap-drop ALL`, Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

See [`docker-compose.example.yml`](https://github.com/dgcosenza/netbox-docker/blob/main/docker-compose.example.yml) to launch NetBox together with `dgcosenza/postgresql` and `dgcosenza/valkey`.

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/netbox-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8080/tcp` | HTTP Web UI & REST API | Gunicorn WSGI server |
| `/opt/netbox/netbox/media` | Owner `netbox:netbox` (`1000:1000`) | Uploaded images & attachments |
| `/opt/netbox/netbox/reports` | Owner `netbox:netbox` (`1000:1000`) | Custom reports |
| `/opt/netbox/netbox/scripts` | Owner `netbox:netbox` (`1000:1000`) | Custom scripts |

### Environment Variables

| Variable | Default | Description |
| --- | --- | --- |
| `SECRET_KEY` / `SECRET_KEY_FILE` | *(required)* | Django secret key (50+ random characters) |
| `DB_HOST`, `DB_NAME`, `DB_USER`, `DB_PASSWORD` (`_FILE`) | `localhost`, `netbox` | PostgreSQL connection parameters |
| `REDIS_HOST`, `REDIS_PORT`, `REDIS_PASSWORD` (`_FILE`) | `localhost`, `6379` | Valkey/Redis connection parameters |
| `ALLOWED_HOSTS` | `*` | Comma-separated allowed HTTP hostnames |
| `SKIP_MIGRATIONS` | `false` | Set `true` for worker containers (`rqworker`) |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD ["sh", "-c", "curl -fsS -o /dev/null http://127.0.0.1:${NETBOX_PORT:-8080}/login/"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/netbox-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/netbox:latest

gh attestation verify oci://ghcr.io/dgcosenza/netbox:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/netbox-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/netbox-docker.git
cd netbox-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/netbox:local \
  .

./tests/smoke.sh dgcosenza/netbox:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/netbox-docker/blob/main/LICENSE) — copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (NetBox):** `Apache-2.0` — see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/netbox-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/netbox-community/netbox/blob/main/LICENSE.txt).
