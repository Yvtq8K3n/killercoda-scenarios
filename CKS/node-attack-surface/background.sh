#!/bin/bash

ssh -o StrictHostKeyChecking=no node01 'bash -s' <<'REMOTE'
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq apache2
command -v python3 >/dev/null || apt-get install -y -qq python3
systemctl enable --now apache2
setsid -f python3 -m http.server 8080 --directory /tmp >/dev/null 2>&1 </dev/null
REMOTE
