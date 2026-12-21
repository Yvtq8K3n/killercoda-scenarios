#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

for p in amicontained amicontained-unconfined; do
  kubectl get pod "$p" >/dev/null 2>&1 || fail "pod $p not found"
done

kind() {
  kubectl get pod "$1" -o jsonpath='{.spec.securityContext.seccompProfile.type}{.spec.containers[0].securityContext.seccompProfile.type}'
}
[ "$(kind amicontained)" = "RuntimeDefault" ] || fail "amicontained must use the RuntimeDefault seccomp profile (found: '$(kind amicontained)')"
# Unconfined is the default, so an empty field is fine; the logs below prove it
case "$(kind amicontained-unconfined)" in
  ""|Unconfined) ;;
  *) fail "amicontained-unconfined must run Unconfined (found: '$(kind amicontained-unconfined)')" ;;
esac

for i in $(seq 1 30); do
  a=$(kubectl logs amicontained 2>/dev/null)
  u=$(kubectl logs amicontained-unconfined 2>/dev/null)
  echo "$a" | grep -qi 'seccomp' && echo "$u" | grep -qi 'seccomp' && break
  sleep 3
done

echo "$a" | grep -qi 'seccomp: *filtering' || fail "the logs of amicontained do not show seccomp filtering"
echo "$u" | grep -qi 'seccomp: *disabled' || fail "the logs of amicontained-unconfined do not show seccomp disabled"

echo "Validation PASSED: RuntimeDefault filters syscalls, Unconfined does not."
