#!/bin/sh
set -e

DATA_DIR="${SPOOLMAN_DIR_DATA:-/config}"
mkdir -p "$DATA_DIR"
chown -R "${PUID:-1000}:${PGID:-1000}" "$DATA_DIR"

exec /home/app/spoolman/entrypoint.sh "$@"
