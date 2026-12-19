
> <strong>Useful Resources</strong>: [Service Accounts](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/)

<br>

All the Pods in `shop` use the `default` ServiceAccount, and nobody sets `automountServiceAccountToken` on them.

Ensure proper hardening at the source:

* Pods of `shop` must **not** get the token automatically, unless the Pod asks for it

Validate it:

* A new Pod with no settings has no token volume

    `kubectl -n shop run check --image=nginx --dry-run=server -o yaml | grep kube-api-access`{{exec}}

Note: No output from `grep` means no token volume
