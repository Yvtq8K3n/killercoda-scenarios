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

in_ports='[.items[].spec.ingress[]?.ports[]? | {p: (.protocol // "TCP"), port: .port, end: .endPort}]'
echo "$np" | jq -e "$in_ports | any(.p == \"TCP\" and .port == 3306)" >/dev/null || fail "ingress TCP/3306 is not allowed"
echo "$np" | jq -e "$in_ports | any(.p == \"UDP\" and .port == 5353)" >/dev/null || fail "ingress UDP/5353 is not allowed"
echo "$np" | jq -e "$in_ports | any(.p == \"TCP\" and .port == 8000 and .end == 8100)" >/dev/null || fail "ingress TCP 8000-8100 (endPort) is not allowed"

eg_ports='[.items[].spec.egress[]?.ports[]? | {p: (.protocol // "TCP"), port: .port}]'
echo "$np" | jq -e "$eg_ports | any(.p == \"UDP\" and .port == 53)" >/dev/null || fail "egress UDP/53 is not allowed"
echo "$np" | jq -e "$eg_ports | any(.p == \"TCP\" and .port == 53)" >/dev/null || fail "egress TCP/53 is not allowed"

kubectl -n stranger exec client -- wget -qO- -T 3 http://$IP:3306/hostname >/dev/null 2>&1 \
  || fail "stranger/client cannot reach db on TCP/3306"
if kubectl -n stranger exec client -- wget -qO- -T 3 http://$IP:9000/hostname >/dev/null 2>&1; then
  fail "TCP/9000 is reachable, only the listed ports may be open"
fi

echo "Validation PASSED: only the listed ports and protocols are open."
