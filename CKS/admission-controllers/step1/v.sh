#!/bin/bash

M=/etc/kubernetes/manifests/kube-apiserver.yaml
fail() { echo "Validation FAILED: $1"; exit 1; }

grep -- '--enable-admission-plugins=' "$M" | grep -q NodeRestriction \
  || fail "--enable-admission-plugins with NodeRestriction is not set on the kube-apiserver"
grep -- '--disable-admission-plugins=' "$M" | grep -q DefaultStorageClass \
  || fail "--disable-admission-plugins with DefaultStorageClass is not set on the kube-apiserver"

# the static Pod restarts on its own: wait for the running process to carry the flags
for i in $(seq 1 40); do
  p=$(pgrep -af kube-apiserver)
  echo "$p" | grep -q 'enable-admission-plugins=[^ ]*NodeRestriction' \
    && echo "$p" | grep -q 'disable-admission-plugins=[^ ]*DefaultStorageClass' \
    && kubectl get nodes >/dev/null 2>&1 && break
  sleep 4
done

echo "$p" | grep -q 'enable-admission-plugins=[^ ]*NodeRestriction' || fail "the running kube-apiserver does not have NodeRestriction enabled yet"
echo "$p" | grep -q 'disable-admission-plugins=[^ ]*DefaultStorageClass' || fail "the running kube-apiserver does not have DefaultStorageClass disabled yet"
kubectl get nodes >/dev/null 2>&1 || fail "the API server is not answering"

echo "Validation PASSED: NodeRestriction is enabled and DefaultStorageClass is disabled."
