#!/bin/bash

kubectl create namespace shop
kubectl -n shop create serviceaccount app-sa

kubectl -n shop run web --image=nginx --overrides='{"spec":{"serviceAccountName":"app-sa"}}'
kubectl -n shop wait --for=condition=Ready pod/web --timeout=180s
kubectl -n shop get pod web -o jsonpath='{.metadata.uid}' > /root/.web-uid

which jq >/dev/null 2>&1 || (apt-get update -qq && apt-get install -y -qq jq)
