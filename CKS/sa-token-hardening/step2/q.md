
> <strong>Useful Resources</strong>: [Service Accounts](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/)

<br>

Other teams also create Pods with `serviceAccountName: app-sa`, and they never set `automountServiceAccountToken` on their Pods.

Ensure proper hardening at the source:

* Every Pod that uses `app-sa` must **not** get the token automatically, unless the Pod asks for it

Validate it:

* A new Pod with only `serviceAccountName: app-sa` has no token volume

    `kubectl -n shop run check --image=nginx --overrides='{"spec":{"serviceAccountName":"app-sa"}}' --dry-run=server -o yaml | grep kube-api-access`{{exec}}

Note: No output from `grep` means no token volume. This is not only about `default`, any ServiceAccount is auto-mounted unless it is told otherwise
