#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }
N="ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 node01"

$N "test -s /var/lib/kubelet/seccomp/profiles/audit.json" >/dev/null 2>&1 \
  || fail "the profile is not in /var/lib/kubelet/seccomp/profiles/ on node01"

kubectl get pod audit-nginx >/dev/null 2>&1 || fail "pod audit-nginx not found"
[ "$(kubectl get pod audit-nginx -o jsonpath='{.metadata.uid}')" != "$(cat /root/.audit-nginx-uid 2>/dev/null)" ] \
  || fail "audit-nginx is still the original Pod, it must be recreated with the profile"

type=$(kubectl get pod audit-nginx -o jsonpath='{.spec.securityContext.seccompProfile.type}{.spec.containers[0].securityContext.seccompProfile.type}')
path=$(kubectl get pod audit-nginx -o jsonpath='{.spec.securityContext.seccompProfile.localhostProfile}{.spec.containers[0].securityContext.seccompProfile.localhostProfile}')
[ "$type" = "Localhost" ] || fail "the seccomp profile type must be Localhost (found: '$type')"
[ "$path" = "profiles/audit.json" ] || fail "localhostProfile must be profiles/audit.json, the path is relative to /var/lib/kubelet/seccomp (found: '$path')"

for i in $(seq 1 30); do
  [ "$(kubectl get pod audit-nginx -o jsonpath='{.status.phase}')" = "Running" ] && break
  sleep 3
done
[ "$(kubectl get pod audit-nginx -o jsonpath='{.status.phase}')" = "Running" ] || fail "audit-nginx is not Running (does the profile exist on the node it runs on?)"

echo "Validation PASSED: audit-nginx runs with the Localhost profile."
