# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG NETBOX_VERSION=4.7.7

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/netbox-docker"

# ---- Stage 1: build NetBox Python venv on Debian 13 Python 3.13 ------------
FROM ${DEBIAN_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG NETBOX_VERSION
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /src

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        git \
        libffi-dev \
        libjpeg62-turbo-dev \
        libpq-dev \
        libssl-dev \
        libxml2-dev \
        libxslt1-dev \
        pkg-config \
        python3 \
        python3-dev \
        python3-venv \
        zlib1g-dev; \
    rm -rf /var/lib/apt/lists/*; \
    git clone --depth 1 --branch "v${NETBOX_VERSION}" https://github.com/netbox-community/netbox.git /src; \
    install -d /opt/netbox /opt/notices; \
    cp -a /src/netbox /opt/netbox/netbox; \
    install -m 0644 /src/LICENSE.txt /opt/notices/LICENSE.txt; \
    python3 -m venv /opt/netbox/venv; \
    /opt/netbox/venv/bin/pip install --no-cache-dir --upgrade pip setuptools wheel; \
    /opt/netbox/venv/bin/pip install --no-cache-dir \
        -r /src/requirements.txt \
        whitenoise \
        "urllib3>=2.8.0"; \
    /opt/netbox/venv/bin/pip install --no-cache-dir --upgrade \
        "social-auth-core>=7.4.0" \
        "social-auth-app-django>=8.3.0"; \
    /opt/netbox/venv/bin/pip uninstall -y pip setuptools wheel || true; \
    rm -rf /opt/netbox/venv/bin/pip*

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        libjpeg62-turbo \
        libpq5 \
        libssl3t64 \
        libxml2 \
        libxslt1.1 \
        python3 \
        tini \
        tzdata \
        zlib1g; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    groupadd --gid 1000 netbox; \
    useradd --uid 1000 --gid 1000 --home-dir /opt/netbox --no-create-home --shell /usr/sbin/nologin netbox; \
    install -d -o netbox -g netbox -m 0750 \
        /opt/netbox/netbox/media \
        /opt/netbox/netbox/reports \
        /opt/netbox/netbox/scripts

COPY --from=builder /opt/netbox/venv/ /opt/netbox/venv/
COPY --from=builder /opt/netbox/netbox/ /opt/netbox/netbox/
COPY --from=builder /opt/notices/ /usr/share/doc/netbox-notices/
COPY configuration.py /opt/netbox/netbox/netbox/configuration.py
COPY --chmod=0755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN set -eux; \
    chown -R netbox:netbox /opt/netbox/netbox/media /opt/netbox/netbox/reports /opt/netbox/netbox/scripts; \
    SECRET_KEY="build-time-collectstatic-placeholder-key-0123456789abcdef" \
    DB_HOST="localhost" REDIS_HOST="localhost" \
        /opt/netbox/venv/bin/python /opt/netbox/netbox/manage.py collectstatic --no-input

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG NETBOX_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/opt/netbox/venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    TZ=Etc/UTC \
    NETBOX_PORT=8080

WORKDIR /opt/netbox/netbox
VOLUME ["/opt/netbox/netbox/media", "/opt/netbox/netbox/reports", "/opt/netbox/netbox/scripts"]
EXPOSE 8080/tcp

USER netbox

HEALTHCHECK --interval=30s --timeout=10s --start-period=180s --retries=3 \
    CMD ["sh", "-c", "curl -fsS -o /dev/null http://127.0.0.1:${NETBOX_PORT:-8080}/login/"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "3", "--threads", "2", "--pythonpath", "/opt/netbox/netbox", "netbox.wsgi"]

LABEL org.opencontainers.image.title="NetBox (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch NetBox IPAM and DCIM server built from official source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/netbox" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${NETBOX_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="Apache-2.0 AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.netbox.upstream_version="${NETBOX_VERSION}"
