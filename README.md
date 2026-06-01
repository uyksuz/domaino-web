# Domaino Web

Single-file web dashboard for the Domaino domain scanner. Connects to Firebase Realtime Database to show live scan progress, available domains, and statistics. Includes nginx configuration and VPS setup scripts.

## Features

- Login screen with Firebase Authentication
- Real-time scanner status and progress
- Available domains list with filtering
- Statistics charts (Chart.js)
- Dark / light theme toggle
- Responsive layout — works on desktop and mobile

## Stack

- Vanilla HTML/CSS/JS — zero build step
- Firebase JS SDK (compat) loaded from CDN
- Chart.js 4

## Files

```
index.html          # Full dashboard (single file)
nginx-domaino.conf  # nginx server block config
setup.sh            # Basic VPS setup script
setup-hestia.sh     # Hestia Control Panel setup script
```

## Deploy

### nginx

Copy `index.html` to your web root and include `nginx-domaino.conf` in your nginx config:

```bash
cp nginx-domaino.conf /etc/nginx/sites-available/domaino
ln -s /etc/nginx/sites-available/domaino /etc/nginx/sites-enabled/
nginx -t && systemctl reload nginx
```

### Hestia CP

```bash
bash setup-hestia.sh
```

## Firebase Config

Edit the Firebase config object inside `index.html` with your project credentials before deploying.
