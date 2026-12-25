# Spoolman (Custom Home Assistant App)

Runs the official [Donkie/Spoolman](https://github.com/Donkie/Spoolman) Docker image (`ghcr.io/donkie/spoolman`) directly inside Home Assistant with full support for running behind a reverse proxy such as Nginx Proxy Manager.

## Features

- Pulls directly from the upstream `ghcr.io/donkie/spoolman` multi-arch image (`amd64` and `aarch64`).
- Exposes reverse-proxy environment variables (`FORWARDED_ALLOW_IPS`, `SPOOLMAN_ALLOWED_HOSTS`, `SPOOLMAN_CORS_ORIGIN`, `SPOOLMAN_BASE_PATH`) directly in the Home Assistant Configuration UI.
- Stores the SQLite database and logs persistently in Home Assistant's managed app config directory (`/config`).

## Security Notice

Spoolman has **no built-in authentication**. If you expose it outside your local network through Nginx Proxy Manager, protect it with an Access List (Basic Auth) or an authentication proxy (such as Authelia or Authentik).

## Documentation

See [DOCS.md](./DOCS.md) for configuration options and reverse-proxy setup instructions, or visit the [Spoolman Wiki](https://github.com/Donkie/Spoolman/wiki).
