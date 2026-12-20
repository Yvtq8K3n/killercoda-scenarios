#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

IP=$(kubectl -n data get pod redis -o jsonpath='{.status.podIP}' 2>/dev/null)
CIP=$(kubectl -n app-commerce get pod commerce -o jsonpath='{.status.podIP}' 2>/dev/null)
[ -n "$IP" ] && [ -n "$CIP" ] || fail "pods redis or commerce not found"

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

kubectl -n app-finance exec finance -- wget -qO- -T 3 http://$IP:6379/hostname >/dev/null 2>&1 \
  || fail "finance cannot reach redis on 6379 (check the egress of app-finance and the ingress of data)"
kubectl -n app-commerce exec commerce -- wget -qO- -T 3 http://$IP:6379/hostname >/dev/null 2>&1 \
  || fail "commerce cannot reach redis on 6379 (check the egress of app-commerce and the ingress of data)"
if kubectl -n app-finance exec finance -- wget -qO- -T 3 http://$CIP:80 >/dev/null 2>&1; then
  fail "finance can reach commerce, the applications must stay isolated from each other"
fi

grep -q "redis" /root/allowed.txt 2>/dev/null || fail "/root/allowed.txt must hold the response from redis"

echo "Validation PASSED: the applications reach redis and stay isolated from each other."
