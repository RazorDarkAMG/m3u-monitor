<p align="center">
  <img src="logo-banner.svg" alt="M3U-Monitor Logo" width="400">
</p>

<p align="center">
  A lightweight, secure, and self-hosted web application to monitor Xtream Codes (M3U) playlist credentials and expiration dates, with built-in Gotify notifications and automatic background scheduling.
</p>

---

## Key Features

### Xtream Codes Dashboard
- **Real-time account monitoring:** Track account status (`Active`, `Expired`, `Trial`, `Banned`), active vs. maximum allowed connections, exact expiration dates, and a live countdown in days.
- **One-click M3U link:** Automatically generate and copy the full M3U playlist URL directly from the dashboard.
- **Search & quick refresh:** Filter playlists instantly and trigger manual refreshes (individually or all at once).

### User Experience & Interface
- **Responsive design:** Optimized for both desktop and mobile screens.
- **Dark mode:** Clean, modern dark-themed UI.
- **In-app notifications:** Built-in notification center (drawer) and toast alerts for status changes, errors, and sync results.
- **Multi-language support:** French 🇫🇷, English 🇬🇧, Spanish 🇪🇸, and German 🇩🇪 with native SVG flags.

### First-Time Setup & Multi-User Management
- **Guided `/setup` wizard:** On first launch, create your administrator account through a dedicated setup page.
- **Isolated workspaces:** Each user has their own private dashboard and monitored playlists.
- **Admin controls:** Enable or disable public user registration (`/register`) directly from the administration panel.

### Background Scheduler & Gotify Alerts
- **Automated synchronization:** Periodic background checks keep all account statuses and expiration dates up to date without manual intervention.
- **Gotify integration:** Receive automated expiration alerts with configurable warning thresholds (days before expiration), repeat frequencies, and a built-in test button.

### Security & Persistence
- **Encrypted local storage:** All IPTV credentials are encrypted at rest using AES-128 (Fernet) inside the `/data` volume.
- **Strong authentication:** User passwords are hashed with `PBKDF2-SHA256`.
- **Extremely lightweight:** Built with Python (Flask) on Alpine Linux (~15–20 MB RAM).

---

## Docker Compose Setup

```yaml
services:
  m3u-monitor:
    image: ghcr.io/razordarkamg/m3u-monitor:latest
    container_name: m3u-monitor
    restart: unless-stopped
    environment:
      - TZ=Europe/Paris
    volumes:
      - /path/to/data:/data
    ports:
      - "5056:5000"
```

### Volume & Persistence
- `/data`: Stores the encrypted credentials database, application configuration, and encryption key. Make sure to back up this directory if you migrate your instance.

### First Launch
1. Start the container with `docker compose up -d`.
2. Open `http://<your-server-ip>:5056` in your browser.
3. Complete the `/setup` wizard to create your administrator account.
4. Add your Xtream Codes credentials and configure Gotify notifications (optional) in the settings.
