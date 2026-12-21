#!/bin/bash

kubectl run web --image=nginx --overrides='{"spec":{"nodeName":"node01"}}'
kubectl wait --for=condition=Ready pod/web --timeout=120s

ssh -o StrictHostKeyChecking=no node01 'bash -s' <<'REMOTE'
export DEBIAN_FRONTEND=noninteractive
curl -fsSL https://falco.org/repo/falcosecurity-packages.asc | gpg --dearmor -o /usr/share/keyrings/falco-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/falco-archive-keyring.gpg] https://download.falco.org/packages/deb stable main" > /etc/apt/sources.list.d/falcosecurity.list
apt-get update -qq
apt-get install -y -qq jq
FALCO_FRONTEND=noninteractive FALCO_DRIVER_CHOICE=modern_ebpf apt-get install -y -qq falco
systemctl enable --now falco-modern-bpf.service
REMOTE

ssh -o StrictHostKeyChecking=no node01 'bash -s' <<'REMOTE'
cat > /etc/falco/falco_rules.local.yaml <<'EOF'
- rule: Netcat in container
  desc: Detect netcat tools running inside a container
  condition: spawned_process and container and network_tools
  output: Netcat tool started (user=%user.name command=%proc.cmdline container=%container.name)
  priority: WARNING
EOF
systemctl restart falco-modern-bpf.service || true
REMOTE
