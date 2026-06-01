#!/bin/bash
# Root olarak çalıştırın: sudo bash /home/domaino/domaino-web/setup.sh

set -e

DOMAIN="domaino.diyesto.com"
CONF_DIR="/etc/nginx/conf.d/domains"
WEB_DIR="/home/domaino/domaino-web"

echo "==> nginx config kopyalanıyor..."
cp "$WEB_DIR/nginx-domaino.conf" "$CONF_DIR/$DOMAIN.conf"

echo "==> nginx test ediliyor..."
nginx -t

echo "==> nginx yeniden yükleniyor..."
systemctl reload nginx

echo ""
echo "Tamam! http://$DOMAIN artık çalışıyor."
echo ""
echo "SSL için HestiaCP panelinden Let's Encrypt aktif edin ya da Cloudflare Full (Strict) modunu kullanın."
