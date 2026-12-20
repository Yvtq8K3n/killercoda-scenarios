
> <strong>Useful Resources</strong>: [Service Accounts](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/)

<br>

All Pods in `shop` are mounting the `default` ServiceAccount token:

`kubectl -n shop get pods -o custom-columns=POD:.metadata.name,SERVICEACCOUNT:.spec.serviceAccountName`{{exec}}

Take the appropriate action:

* Pods of `shop` must **not** get the token automatically, unless it's explicitly required

Validate it:

* A new Pod with no settings has no token volume

    `kubectl -n shop run check --image=nginx --dry-run=server -o yaml | grep kube-api-access`{{exec}}

Note: No output from `grep` means no token volume. The Pods that already exist keep their token until they are recreated
