#!/bin/bash

M=/etc/kubernetes/manifests/kube-apiserver.yaml
cp "$M" /root/.kube-apiserver.orig
sed -i '/--enable-admission-plugins=/d' "$M"
echo "Restarting the kube-apiserver, wait until kubectl works..."

# wait until the API server restarted without NodeRestriction, then until it answers
for i in $(seq 1 60); do
  pgrep -af kube-apiserver | grep -q 'enable-admission-plugins=[^ ]*NodeRestriction' || break
  sleep 3
done
for i in $(seq 1 60); do
  kubectl get nodes >/dev/null 2>&1 && break
  sleep 3
done
