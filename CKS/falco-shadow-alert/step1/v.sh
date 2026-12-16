#!/bin/bash

fail() { echo "Validation FAILED: $1"; exit 1; }

[ -s /root/alert.txt ] || fail "/root/alert.txt is missing or empty"
grep -q "/etc/shadow" /root/alert.txt || fail "the saved line does not mention /etc/shadow"
grep -qi "intruder" /root/alert.txt || fail "the saved line does not mention the Pod/container intruder"

echo "Validation PASSED: the Falco alert was captured."
