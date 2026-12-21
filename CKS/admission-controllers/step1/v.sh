#!/bin/bash

M=/etc/kubernetes/manifests/kube-apiserver.yaml
fail() { echo "Validation FAILED: $1"; exit 1; }

grep -- '--enable-admission-plugins=' "$M" | grep -q NodeRestriction \
  || fail "--enable-admission-plugins with NodeRestriction is not set on the kube-apiserver"
grep -- '--disable-admission-plugins=' "$M" | grep -q DefaultStorageClass \
  || fail "--disable-admission-plugins with DefaultStorageClass is not set on the kube-apiserver"

# the static Pod restarts on its own: wait a little for the running process to carry the flags
for i in $(seq 1 8); do
  p=$(pgrep -af kube-apiserver)
  echo "$p" | grep -q 'enable-admission-plugins=[^ ]*NodeRestriction' \
    && echo "$p" | grep -q 'disable-admission-plugins=[^ ]*DefaultStorageClass' \
    && kubectl --request-timeout=5s get nodes >/dev/null 2>&1 && break
  echo "Waiting for the kube-apiserver to boot with the new flags ($i/8)..."
  sleep 3
done

echo "$p" | grep -q 'enable-admission-plugins=[^ ]*NodeRestriction' || fail "the running kube-apiserver does not have NodeRestriction enabled yet (it may still be restarting, wait a minute and validate again)"
echo "$p" | grep -q 'disable-admission-plugins=[^ ]*DefaultStorageClass' || fail "the running kube-apiserver does not have DefaultStorageClass disabled yet (it may still be restarting, wait a minute and validate again)"
kubectl --request-timeout=5s get nodes >/dev/null 2>&1 || fail "the API server is not answering yet, wait a minute and validate again"

echo "Validation PASSED: NodeRestriction is enabled and DefaultStorageClass is disabled."
