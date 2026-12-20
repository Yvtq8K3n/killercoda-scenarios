#!/bin/bash

NS=app
fail() { echo "Validation FAILED: $1"; exit 1; }

IP=$(kubectl -n $NS get pod db -o jsonpath='{.status.podIP}' 2>/dev/null)
[ -n "$IP" ] || fail "pod db not found"

deny=$(kubectl -n app get netpol -o json | jq -r '
  [.items[]
   | select((.spec.podSelector | length) == 0)
   | .spec.policyTypes[]] | unique | join(",")')
[ "$deny" = "Egress,Ingress" ] || fail "no default-deny policy for Ingress and Egress in app (found: '$deny')"

np=$(kubectl -n $NS get netpol -o json)

echo "$np" | jq -e '[.items[].spec.ingress[]?.from[]? | select(.podSelector.matchLabels.role == "backend")] | length > 0' >/dev/null \
  || fail "no ingress rule with podSelector role=backend"
echo "$np" | jq -e '[.items[].spec.ingress[]?.from[]? | select(.namespaceSelector.matchLabels.env == "prod")] | length > 0' >/dev/null \
  || fail "no ingress rule with namespaceSelector env=prod"
echo "$np" | jq -e '[.items[].spec.ingress[]?.from[]? | select(.ipBlock.cidr == "172.16.100.0/28" and ((.ipBlock.except // []) | any(. == "172.16.100.5" or . == "172.16.100.5/32")))] | length > 0' >/dev/null \
  || fail "no ipBlock rule for 172.16.100.0/28 with an except for 172.16.100.5"

kubectl -n prod exec client -- wget -qO- -T 3 http://$IP:3306/hostname >/dev/null 2>&1 \
  || fail "prod/client cannot reach db on 3306 (check the namespaceSelector rule, and that prod is not blocking its own egress)"
if kubectl -n stranger exec client -- wget -qO- -T 3 http://$IP:3306/hostname >/dev/null 2>&1; then
  fail "stranger/client can reach db, it must be blocked"
fi

echo "Validation PASSED: db accepts only the Pod, namespace and IP range you allowed."
