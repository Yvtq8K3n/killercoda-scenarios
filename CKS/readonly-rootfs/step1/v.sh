#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

ro=$(kubectl get pod web -o jsonpath='{.spec.containers[0].securityContext.readOnlyRootFilesystem}' 2>/dev/null)
[ "$ro" = "true" ] || fail "pod web must keep readOnlyRootFilesystem: true"

phase=$(kubectl get pod web -o jsonpath='{.status.phase}' 2>/dev/null)
ready=$(kubectl get pod web -o jsonpath='{.status.containerStatuses[0].ready}' 2>/dev/null)
[ "$phase" = "Running" ] && [ "$ready" = "true" ] || fail "pod web is not Running and Ready (phase=$phase ready=$ready)"

if kubectl exec web -- touch /etc/ro-test >/dev/null 2>&1; then
  fail "the root filesystem is writable (/etc/ro-test was created)"
fi

kubectl exec web -- touch /var/cache/nginx/rw-test >/dev/null 2>&1 \
  || fail "/var/cache/nginx should be writable (mount an emptyDir there)"

echo "Validation PASSED: read-only root filesystem with only the needed paths writable."
