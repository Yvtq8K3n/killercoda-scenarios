
> <strong>Useful Resources</strong>: [Service Accounts](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/)

<br>

A new Pod `monitor` (image `nginx`, ServiceAccount `app-sa`) really needs to call the API.

Give it the token **only to this Pod**:

* Create `monitor` in `shop` with the token mounted
* Do not undo what you did for the ServiceAccount

Validate it:

* `monitor` has the token directory, `web` still does not

    `kubectl -n shop exec monitor -- ls /var/run/secrets/kubernetes.io/serviceaccount`{{exec}}

Note: The setting on the Pod wins over the one on the ServiceAccount
