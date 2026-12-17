#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WEB_ROOT="/var/www/document-centre"
SITE_CONF="/etc/nginx/sites-available/document-centre"

echo "[1/5] Installing Nginx..."
sudo apt update && sudo apt install -y nginx

echo "[2/5] Creating web root directories at ${WEB_ROOT}..."
sudo mkdir -p "${WEB_ROOT}/css" "${WEB_ROOT}/documents/forms" "${WEB_ROOT}/documents/manuals"

echo "[3/5] Copying site files and sample PDF documents..."
sudo cp "${SCRIPT_DIR}/index.html" "${WEB_ROOT}/"
sudo cp "${SCRIPT_DIR}/css/style.css" "${WEB_ROOT}/css/"
sudo cp "${SCRIPT_DIR}/documents/forms/"*.pdf "${WEB_ROOT}/documents/forms/"
sudo cp "${SCRIPT_DIR}/documents/manuals/"*.pdf "${WEB_ROOT}/documents/manuals/"
sudo chmod -R a+rX "${WEB_ROOT}"

echo "[4/5] Configuring Nginx server block..."
sudo cp "${SCRIPT_DIR}/nginx/document-centre" "${SITE_CONF}"
sudo ln -sf "${SITE_CONF}" /etc/nginx/sites-enabled/document-centre
sudo rm -f /etc/nginx/sites-enabled/default

echo "[5/5] Testing and starting Nginx..."
sudo nginx -t
sudo systemctl enable --now nginx
sudo systemctl reload nginx

echo ""
echo "Deployment complete!"
echo "Open in browser: http://localhost/  (or http://<VM_IP>/ from another lab client)"
echo "Run verification: chmod +x ${SCRIPT_DIR}/tests/verify_site.sh && ${SCRIPT_DIR}/tests/verify_site.sh http://localhost"
