# Spoolman

Keep track of your 3D-printer filament spool inventory using the official [Donkie/Spoolman](https://github.com/Donkie/Spoolman) container image.

## Configuration

| Option | Required | Default | Description |
| --- | --- | --- | --- |
| `FORWARDED_ALLOW_IPS` | No | `127.0.0.0/8, 172.30.32.0/23` | Comma-separated IPs or CIDR ranges trusted for `X-Forwarded-For` and `X-Forwarded-Proto` headers. The default trusts Home Assistant's `hassio` network (including Nginx Proxy Manager). |
| `SPOOLMAN_ALLOWED_HOSTS` | No | `spoolman.yourdomain.com` | Comma-separated hostnames allowed to access Spoolman (no `https://` or port). |
| `SPOOLMAN_CORS_ORIGIN` | No | *(unused)* | Allowed CORS origin(s), including `http://` or `https://` (useful if Mainsail or Fluidd connects directly from another origin. e.g., `http://my3Dprinter.local` or `https://fluid.local`). |
| `SPOOLMAN_BASE_PATH` | No | *(unused)* | Subpath prefix (e.g., `/spoolman`) if hosting under a subpath instead of a dedicated subdomain. |

## Reverse Proxy Setup (Nginx Proxy Manager)

1. Create a new **Proxy Host** in Nginx Proxy Manager pointing to this app's container hostname (or Home Assistant host IP) on port `8000` (or host port `7912`).
2. Enable **Websockets Support** so real-time inventory updates work properly.
3. Under the **SSL** tab, select your certificate and enable **Force SSL**.
4. **Recommended:** Attach an **Access List** or external authentication provider if exposing Spoolman outside your LAN, as Spoolman has no built-in login.

## Data Persistence

Spoolman's SQLite database and data files are stored in this app's persistent `/config` directory (`addon_config:rw`) and are automatically included in Home Assistant backups.

## Support

For Spoolman usage, Moonraker/OctoPrint integration, and API documentation, see the [official Spoolman Wiki](https://github.com/Donkie/Spoolman/wiki).
