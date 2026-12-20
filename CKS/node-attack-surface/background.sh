#!/bin/bash

ssh -o StrictHostKeyChecking=no node01 'bash -s' <<'REMOTE'
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq apache2
command -v python3 >/dev/null || apt-get install -y -qq python3
systemctl enable --now apache2
cat > /etc/systemd/system/legacy-web.service <<'UNIT'
[Unit]
Description=Legacy internal web page

[Service]
ExecStart=/usr/bin/python3 -m http.server 8080 --directory /tmp
Restart=always

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable --now legacy-web
REMOTE
