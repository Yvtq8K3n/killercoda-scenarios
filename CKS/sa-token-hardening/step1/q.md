
> <strong>Useful Resources</strong>: [Service Accounts](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/)<br>
> <strong>Tip</strong>: By design, Kubernetes is permissive and automounts a ServiceAccount token that can call the Kubernetes API into every Pod. This poses a huge security risk, since it creates a huge blast radius exposure. A Pod that does not talk to the API should not have the token.
> * `automountServiceAccountToken: false` - the setting that stops the mount

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

In namespace `shop` the Pod `web` (image `nginx`, ServiceAccount `app-sa`) is running and it does not talk to the API.

Ensure proper hardening of the ServiceAccount token:

* The token is an extra attack surface, `web` must **not** have it mounted

Validate it:

* The directory `/var/run/secrets/kubernetes.io/serviceaccount` does not exist inside the Pod

    `kubectl -n shop exec web -- ls /var/run/secrets/kubernetes.io/serviceaccount`{{exec}}

Note: A Pod can't be edited in place for this, recreate it
