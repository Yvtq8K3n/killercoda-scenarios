#!/bin/bash

NS=team-a
fail() { echo "Validation FAILED: $1"; exit 1; }

hard() {
  kubectl -n $NS get resourcequota -o json | jq -r --arg k "$1" '[.items[].spec.hard[$k]] | map(select(. != null)) | first // empty'
}

check() {
  v=$(hard "$1")
  [ -n "$v" ] || fail "no ResourceQuota sets $1"
  shift
  for ok in "$@"; do [ "$v" = "$ok" ] && return 0; done
  fail "unexpected value '$v' (expected: $*)"
}

check requests.cpu "1" "1000m"
check limits.cpu "2" "2000m"
check requests.memory "1Gi" "1024Mi"
check limits.memory "2Gi" "2048Mi"
check pods "3"
check secrets "2"
check configmaps "3"
check services "2"
check requests.storage "5Gi" "5120Mi"

# Behaviour: creating ConfigMaps beyond the limit must be rejected
rejected=0
for i in 1 2 3 4 5; do
  if ! kubectl -n $NS create configmap vq-cm-$i --from-literal=a=b >/dev/null 2>/tmp/vq.err; then
    grep -q "exceeded quota" /tmp/vq.err && rejected=$((rejected+1))
  fi
done
for i in 1 2 3 4 5; do kubectl -n $NS delete configmap vq-cm-$i --ignore-not-found >/dev/null 2>&1; done
[ "$rejected" -ge 1 ] || fail "creating ConfigMaps beyond the limit was never rejected with 'exceeded quota'"

echo "Validation PASSED: the quota is in place and enforced."
