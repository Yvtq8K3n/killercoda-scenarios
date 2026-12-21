#!/bin/bash

cat > /root/amicontained.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: amicontained
spec:
  restartPolicy: Never
  containers:
  - name: amicontained
    image: jess/amicontained
    args: ["amicontained"]
EOF

cat > /root/amicontained-unconfined.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: amicontained-unconfined
spec:
  restartPolicy: Never
  containers:
  - name: amicontained-unconfined
    image: jess/amicontained
    args: ["amicontained"]
EOF
