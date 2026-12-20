#!/bin/bash

NS=app
fail() { echo "Validation FAILED: $1"; exit 1; }

IP=$(kubectl -n $NS get pod backend -o jsonpath='{.status.podIP}' 2>/dev/null)
[ -n "$IP" ] || fail "pod backend not found"

# The default deny must still be there
deny=$(kubectl -n $NS get netpol -o json | jq -r '
  [.items[]
   | select((.spec.podSelector | length) == 0)
   | select(((.spec.ingress // []) | length) == 0 and ((.spec.egress // []) | length) == 0)
   | .spec.policyTypes[]] | unique | join(",")')
[ "$deny" = "Egress,Ingress" ] || fail "the default-deny policy for Ingress and Egress was removed"

kubectl -n $NS exec frontend -- wget -qO- -T 3 http://$IP >/dev/null 2>&1 \
  || fail "frontend cannot reach backend on port 80"

if kubectl -n $NS exec other -- wget -qO- -T 3 http://$IP >/dev/null 2>&1; then
  fail "other can reach backend, it must be blocked"
fi

grep -q "Welcome to nginx" /root/allowed.txt 2>/dev/null \
  || fail "/root/allowed.txt must contain the response from backend"

echo "Validation PASSED: only frontend -> backend on port 80 is allowed."
