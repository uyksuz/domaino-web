#!/bin/bash
# Root olarak: bash /home/domaino/domaino-web/setup-hestia.sh
set -e

DOMAIN="domaino.diyesto.com"
USER="domaino"
WEB_SRC="/home/domaino/domaino-web"

echo "==> Eski nginx config siliniyor..."
rm -f /etc/nginx/conf.d/domains/$DOMAIN.conf

echo "==> HestiaCP'ye domain ekleniyor..."
/usr/local/hestia/bin/v-add-domain $USER $DOMAIN

echo "==> Web dosyaları kopyalanıyor..."
cp "$WEB_SRC/index.html" "/home/$USER/web/$DOMAIN/public_html/index.html"
chown $USER:$USER "/home/$USER/web/$DOMAIN/public_html/index.html"

echo "==> Let's Encrypt SSL ekleniyor..."
/usr/local/hestia/bin/v-add-letsencrypt-domain $USER $DOMAIN

echo ""
echo "Tamam! https://$DOMAIN hazır."
