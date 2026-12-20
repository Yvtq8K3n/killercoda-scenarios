
> <strong>Useful Resources</strong>: [Restrict a Container's Syscalls with seccomp](https://kubernetes.io/docs/tutorials/security/seccomp/)<br>
> <strong>Tip</strong>: A seccomp profile filters the syscalls a container can make. A `Localhost` profile is read from the disk of the node, so the file has to be on the node where the Pod runs.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

The Pod `audit-nginx` is already running on `node01`, and the custom profile is in `/root/audit.json`.

Ensure proper hardening with seccomp:

* Copy the profile to `/var/lib/kubelet/seccomp/profiles/` on the node where the Pod runs
* Apply it to `audit-nginx` as a `Localhost` profile

Validate (optional):

* The Pod is `Running` with the profile applied

Note: The path of a `Localhost` profile is relative to `/var/lib/kubelet/seccomp`. A Pod can't be edited in place for this, recreate it
