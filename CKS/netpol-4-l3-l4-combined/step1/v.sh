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

# L3 AND L4 in ONE ingress rule: from podSelector role=backend + ports TCP/3306
echo "$np" | jq -e '[.items[].spec.ingress[]?
  | select((.from // []) | any(.podSelector.matchLabels.role == "backend"))
  | select((.ports // []) | any((.protocol // "TCP") == "TCP" and .port == 3306))] | length > 0' >/dev/null \
  || fail "no single ingress rule combining from podSelector role=backend AND port TCP/3306"

kubectl -n $NS exec backend -- wget -qO- -T 3 http://$IP:3306/hostname >/dev/null 2>&1 \
  || fail "backend cannot reach db on 3306 (check the ingress rule and backend's egress)"
if kubectl -n $NS exec backend -- wget -qO- -T 3 http://$IP:9000/hostname >/dev/null 2>&1; then
  fail "backend can reach db on 9000, only 3306 may be open"
fi
if kubectl -n $NS exec other -- wget -qO- -T 3 http://$IP:3306/hostname >/dev/null 2>&1; then
  fail "other can reach db on 3306, only role=backend may"
fi

echo "Validation PASSED: only role=backend on TCP/3306 reaches db."
