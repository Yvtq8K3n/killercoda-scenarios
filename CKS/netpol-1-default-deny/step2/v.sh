#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

IP=$(kubectl -n data get pod redis -o jsonpath='{.status.podIP}' 2>/dev/null)
[ -n "$IP" ] || fail "pod redis not found in data"

deny=$(kubectl -n app get netpol -o json | jq -r '
  [.items[]
   | select((.spec.podSelector | length) == 0)
   | .spec.policyTypes[]] | unique | join(",")')
[ "$deny" = "Egress,Ingress" ] || fail "no default-deny policy for Ingress and Egress in app (found: '$deny')"

deny=$(kubectl -n data get netpol -o json | jq -r '
  [.items[]
   | select((.spec.podSelector | length) == 0)
   | .spec.policyTypes[]] | unique | join(",")')
[ "$deny" = "Egress,Ingress" ] || fail "no default-deny policy for Ingress and Egress in data (found: '$deny')"

deny=$(kubectl -n stranger get netpol -o json | jq -r '
  [.items[]
   | select((.spec.podSelector | length) == 0)
   | .spec.policyTypes[]] | unique | join(",")')
[ "$deny" = "Egress,Ingress" ] || fail "no default-deny policy for Ingress and Egress in stranger (found: '$deny')"

kubectl -n app exec backend -- wget -qO- -T 3 http://$IP:6379/hostname >/dev/null 2>&1 \
  || fail "backend cannot reach redis on 6379 (check the egress of app and the ingress of data)"
if kubectl -n app exec frontend -- wget -qO- -T 3 http://$IP:6379/hostname >/dev/null 2>&1; then
  fail "frontend can reach redis, only backend may"
fi
if kubectl -n stranger exec client -- wget -qO- -T 3 http://$IP:6379/hostname >/dev/null 2>&1; then
  fail "stranger/client can reach redis, only backend may"
fi

grep -q "redis" /root/allowed.txt 2>/dev/null || fail "/root/allowed.txt must hold the response from redis"

echo "Validation PASSED: only backend reaches redis."
