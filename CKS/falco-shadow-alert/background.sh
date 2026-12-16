#!/bin/bash

# Falco only sees the node it runs on, so pin the Pod to the controlplane
kubectl run intruder --image=nginx --overrides='{"spec":{"nodeName":"controlplane"}}'
kubectl wait --for=condition=Ready pod/intruder --timeout=120s

export DEBIAN_FRONTEND=noninteractive
curl -fsSL https://falco.org/repo/falcosecurity-packages.asc | gpg --dearmor -o /usr/share/keyrings/falco-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/falco-archive-keyring.gpg] https://download.falco.org/packages/deb stable main" > /etc/apt/sources.list.d/falcosecurity.list
apt-get update -qq
FALCO_FRONTEND=noninteractive FALCO_DRIVER_CHOICE=modern_ebpf apt-get install -y -qq falco
systemctl enable --now falco-modern-bpf.service
