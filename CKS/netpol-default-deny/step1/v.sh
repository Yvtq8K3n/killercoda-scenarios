#!/bin/bash

NS=app
fail() { echo "Validation FAILED: $1"; exit 1; }

IP=$(kubectl -n $NS get pod backend -o jsonpath='{.status.podIP}' 2>/dev/null)
[ -n "$IP" ] || fail "pod backend not found"

# Default deny: a policy selecting ALL pods ({}), with no rules, covering Ingress and Egress
deny=$(kubectl -n $NS get netpol -o json | jq -r '
  [.items[]
   | select((.spec.podSelector | length) == 0)
   | select(((.spec.ingress // []) | length) == 0 and ((.spec.egress // []) | length) == 0)
   | .spec.policyTypes[]] | unique | join(",")')
[ "$deny" = "Egress,Ingress" ] || fail "no default-deny policy for Ingress and Egress (found: '$deny')"

if kubectl -n $NS exec frontend -- wget -qO- -T 3 http://$IP >/dev/null 2>&1; then
  fail "frontend can still reach backend, everything must be blocked"
fi

[ -s /root/blocked.txt ] || fail "/root/blocked.txt is missing or empty"
if grep -q "Welcome to nginx" /root/blocked.txt; then
  fail "/root/blocked.txt contains the nginx page, but the connection should have been blocked"
fi

echo "Validation PASSED: everything is denied by default."
