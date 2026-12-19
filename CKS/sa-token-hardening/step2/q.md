
> <strong>Useful Resources</strong>: [Service Accounts](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/)

<br>

Other teams keep creating Pods with `app-sa` and forgetting the setting.

Ensure proper hardening for **future** Pods:

* No new Pod that uses `app-sa` gets the token automatically, without any setting on the Pod itself

Validate it:

* A new Pod with only `serviceAccountName: app-sa` has no token volume

    `kubectl -n shop run check --image=nginx --overrides='{"spec":{"serviceAccountName":"app-sa"}}' --dry-run=server -o yaml | grep kube-api-access`{{exec}}

Note: No output from `grep` means no token volume
