#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

kubectl get pod proj >/dev/null 2>&1 || fail "pod proj not found"
[ "$(kubectl get pod proj -o jsonpath='{.status.phase}')" = "Running" ] || fail "pod proj is not Running"
[ "$(kubectl get pod proj -o jsonpath='{.spec.serviceAccountName}')" = "app-sa" ] || fail "pod proj must use the ServiceAccount app-sa"
[ "$(kubectl get pod proj -o jsonpath='{.spec.automountServiceAccountToken}')" = "false" ] || fail "automountServiceAccountToken must be false on the Pod"

aud=$(kubectl get pod proj -o jsonpath='{.spec.volumes[*].projected.sources[*].serviceAccountToken.audience}')
exp=$(kubectl get pod proj -o jsonpath='{.spec.volumes[*].projected.sources[*].serviceAccountToken.expirationSeconds}')
[ "$aud" = "vault" ] || fail "the projected token audience must be vault (found: '$aud')"
[ "$exp" = "3600" ] || fail "expirationSeconds must be 3600 (found: '$exp')"

token=$(kubectl exec proj -- cat /var/run/secrets/tokens/vault-token 2>/dev/null)
[ -n "$token" ] || fail "/var/run/secrets/tokens/vault-token is missing or empty in the Pod"

# decode the JWT payload with base64 (no python needed)
payload=$(echo "$token" | cut -d. -f2 | tr '_-' '/+')
decoded=$(echo "${payload}==" | base64 -d 2>/dev/null)
echo "$decoded" | grep -q '"aud":\["vault"\]' || fail "the token aud claim is not vault (payload: $decoded)"

echo "Validation PASSED: a projected token for the audience vault."
