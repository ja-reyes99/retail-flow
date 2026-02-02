#!/bin/sh
set -e

echo "Waiting for Postgres at ${POSTGRES_HOST}:${POSTGRES_PORT}..."

python - <<'PY'
import os, time, socket
host = os.getenv("POSTGRES_HOST", "db")
port = int(os.getenv("POSTGRES_PORT", "5432"))
for i in range(60):
    try:
        with socket.create_connection((host, port), timeout=2):
            print("Postgres is up!")
            raise SystemExit(0)
    except OSError:
        time.sleep(1)
print("Postgres not reachable after 60s")
raise SystemExit(1)
PY

python manage.py migrate --noinput

exec "$@"
