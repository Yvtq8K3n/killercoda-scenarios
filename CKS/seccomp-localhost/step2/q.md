
> <strong>Useful Resources</strong>: [Restrict a Container's Syscalls with seccomp](https://kubernetes.io/docs/tutorials/security/seccomp/)

<br>

Validate (optional):

The profile blocks a syscall. See it from inside the Pod:

* `kubectl exec audit-nginx -- touch /tmp/test`{{exec}}
* `kubectl exec audit-nginx -- ls /tmp`{{exec}}

One of them fails. Which syscall is behind it? Compare with the profile:

* `ssh node01 cat /var/lib/kubelet/seccomp/profiles/audit.json`{{exec}}
