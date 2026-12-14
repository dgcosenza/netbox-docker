#!/usr/bin/env bash
# Hardened rootless entrypoint for dgcosenza/netbox.
set -Eeuo pipefail

if [ -z "${SECRET_KEY:-}" ] && [ -z "${SECRET_KEY_FILE:-}" ]; then
  echo "ERROR: SECRET_KEY or SECRET_KEY_FILE must be set (50+ random characters)." >&2
  exit 1
fi

if [ "${SKIP_MIGRATIONS:-false}" != "true" ] && [ "${1:-}" = "gunicorn" ]; then
  echo "==> Running NetBox database migrations..."
  python3 /opt/netbox/netbox/manage.py migrate --no-input
fi

exec "$@"
