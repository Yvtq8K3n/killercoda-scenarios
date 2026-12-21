#!/bin/bash

cat > /root/audit.json <<'EOF'
{
  "defaultAction": "SCMP_ACT_ALLOW",
  "syscalls": [
    {
      "names": ["symlink", "symlinkat"],
      "action": "SCMP_ACT_ERRNO"
    }
  ]
}
EOF

kubectl run audit-nginx --image=nginx --overrides='{"spec":{"nodeName":"node01"}}'
kubectl wait --for=condition=Ready pod/audit-nginx --timeout=180s
kubectl get pod audit-nginx -o jsonpath='{.metadata.uid}' > /root/.audit-nginx-uid
