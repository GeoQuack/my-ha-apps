#!/bin/sh
set -e

if [ -n "${SPOOLMAN_LOGGING_LEVEL:-}" ]; then
  export SPOOLMAN_LOGGING_LEVEL="$(printf '%s' "$SPOOLMAN_LOGGING_LEVEL" | tr '[:lower:]' '[:upper:]')"
fi

DATA_DIR="${SPOOLMAN_DIR_DATA:-/config}"
mkdir -p "$DATA_DIR"
chown -R "${PUID:-1000}:${PGID:-1000}" "$DATA_DIR"

exec /home/app/spoolman/entrypoint.sh "$@"
