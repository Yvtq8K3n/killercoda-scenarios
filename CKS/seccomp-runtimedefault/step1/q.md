
> <strong>Useful Resources</strong>: [Restrict a Container's Syscalls with seccomp](https://kubernetes.io/docs/tutorials/security/seccomp/)<br>
> <strong>Tip</strong>: `RuntimeDefault` applies the filter of the container runtime, so the dangerous syscalls are blocked without you writing a profile. `Unconfined` turns the filtering off.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

The Pods are defined in `/root/amicontained.yaml` and `/root/amicontained-unconfined.yaml`.

Ensure proper hardening with seccomp, so that:

* `amicontained` runs with the `RuntimeDefault` seccomp profile
* `amicontained-unconfined` runs with the `Unconfined` profile

Validate (optional):

* The logs of `amicontained` list the blocked syscalls, compare their count with the logs of the unconfined one

Note: The `amicontained` image, tests seccomp by validating each syscall and giving a full report
