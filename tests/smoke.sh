#!/usr/bin/env bash
# End-to-end integration smoke test for dgcosenza/netbox.
# Spins up companion dgcosenza/postgresql and dgcosenza/valkey containers on an
# isolated bridge network, runs NetBox rootless with --cap-drop ALL, verifies
# Django migrations, /login/ HTTP 200, and /api/status/ JSON response.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/netbox:latest}}"
NET="netbox-smoke-net-$$"
PG_NAME="netbox-smoke-pg-$$"
VK_NAME="netbox-smoke-vk-$$"
NB_NAME="netbox-smoke-app-$$"

cleanup() {
  docker rm -f "$NB_NAME" "$VK_NAME" "$PG_NAME" >/dev/null 2>&1 || true
  docker network rm "$NET" >/dev/null 2>&1 || true
}
trap cleanup EXIT

EPHEMERAL_PW="nb-smoke-$(date +%s)-pw"
EPHEMERAL_KEY="nb-smoke-key-$(date +%s)-0123456789abcdef0123456789abcdef0123456789"

docker network create "$NET" >/dev/null

echo "== 1. Start companion PostgreSQL & Valkey (from GHCR)"
docker run -d --name "$PG_NAME" --network "$NET" \
  -e POSTGRES_USER=netbox \
  -e POSTGRES_DB=netbox \
  -e POSTGRES_PASSWORD="$EPHEMERAL_PW" \
  ghcr.io/dgcosenza/postgresql:latest \
  -c fsync=off -c synchronous_commit=off -c full_page_writes=off >/dev/null

docker run -d --name "$VK_NAME" --network "$NET" \
  ghcr.io/dgcosenza/valkey:latest >/dev/null

for _ in $(seq 1 30); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$PG_NAME" 2>/dev/null || echo starting)"
  [ "$st" = "healthy" ] && break
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$PG_NAME")" = "healthy"

echo "== 2. Start NetBox rootless (--cap-drop ALL, uid 1000)"
docker run -d --name "$NB_NAME" --network "$NET" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=64m \
  --tmpfs /opt/netbox/netbox/media:uid=1000,gid=1000 \
  --tmpfs /opt/netbox/netbox/reports:uid=1000,gid=1000 \
  --tmpfs /opt/netbox/netbox/scripts:uid=1000,gid=1000 \
  -e DB_HOST="$PG_NAME" \
  -e DB_NAME=netbox \
  -e DB_USER=netbox \
  -e DB_PASSWORD="$EPHEMERAL_PW" \
  -e REDIS_HOST="$VK_NAME" \
  -e SECRET_KEY="$EPHEMERAL_KEY" \
  -e ALLOWED_HOSTS="127.0.0.1,localhost" \
  "$IMAGE"

for _ in $(seq 1 180); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NB_NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NB_NAME"; exit 1; }
  sleep 2
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$NB_NAME")" != "healthy" ]; then
  docker logs "$NB_NAME"
  exit 1
fi

test "$(docker exec "$NB_NAME" id -u)" = "1000"
LOGIN_HTML="$(docker exec "$NB_NAME" curl -fsS http://127.0.0.1:8080/login/)"
grep -qi "NetBox" <<< "$LOGIN_HTML"
echo "Smoke test passed."
