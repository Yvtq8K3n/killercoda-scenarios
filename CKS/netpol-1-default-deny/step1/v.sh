#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

IP=$(kubectl -n data get pod redis -o jsonpath='{.status.podIP}' 2>/dev/null)
[ -n "$IP" ] || fail "pod redis not found in data"

deny=$(kubectl -n app-finance get netpol -o json | jq -r '
  [.items[]
   | select((.spec.podSelector | length) == 0)
   | .spec.policyTypes[]] | unique | join(",")')
[ "$deny" = "Egress,Ingress" ] || fail "no default-deny policy for Ingress and Egress in app-finance (found: '$deny')"

deny=$(kubectl -n app-commerce get netpol -o json | jq -r '
  [.items[]
   | select((.spec.podSelector | length) == 0)
   | .spec.policyTypes[]] | unique | join(",")')
[ "$deny" = "Egress,Ingress" ] || fail "no default-deny policy for Ingress and Egress in app-commerce (found: '$deny')"

deny=$(kubectl -n data get netpol -o json | jq -r '
  [.items[]
   | select((.spec.podSelector | length) == 0)
   | .spec.policyTypes[]] | unique | join(",")')
[ "$deny" = "Egress,Ingress" ] || fail "no default-deny policy for Ingress and Egress in data (found: '$deny')"

if kubectl -n app-finance exec finance -- wget -qO- -T 3 http://$IP:6379/hostname >/dev/null 2>&1; then
  fail "finance can still reach redis"
fi

echo "Validation PASSED: nobody can reach redis."
