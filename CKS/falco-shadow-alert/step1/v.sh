#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

# Accept the file on the controlplane or on node01 (where Falco runs)
f=/root/alert.txt
if [ ! -s "$f" ]; then
  f=/tmp/alert-from-node01.txt
  ssh -o StrictHostKeyChecking=no node01 cat /root/alert.txt > "$f" 2>/dev/null
fi

[ -s "$f" ] || fail "/root/alert.txt is missing or empty"
grep -q "/etc/shadow" "$f" || fail "the saved line does not mention /etc/shadow"
grep -qi "intruder" "$f" || fail "the saved line does not mention the Pod/container intruder"

echo "Validation PASSED: the Falco alert was captured."
