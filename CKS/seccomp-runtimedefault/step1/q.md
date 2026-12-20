
> <strong>Useful Resources</strong>: [Restrict a Container's Syscalls with seccomp](https://kubernetes.io/docs/tutorials/security/seccomp/)<br>
> <strong>Tip</strong>: `RuntimeDefault` applies the filter of the container runtime, so the dangerous syscalls are blocked without you writing a profile. `Unconfined` turns the filtering off.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening with seccomp, running two Pods with image `r.j3ss.co/amicontained` and args `amicontained`:

* `amicontained` with the `RuntimeDefault` seccomp profile
* `amicontained-unconfined` with `Unconfined`

Validate (optional):

* The logs of `amicontained` list the blocked syscalls, compare their count with the logs of the unconfined one

Note: These Pods run once and exit, `restartPolicy: Never` keeps them from restarting
