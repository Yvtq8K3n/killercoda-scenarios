
> <strong>Useful Resources</strong>: [Service Accounts](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Create a Pod `no-token` (image `nginx`) in the `default` namespace.

Ensure proper hardening of the ServiceAccount token:

* The token must **not** be mounted into the Pod automatically

Validate it:

* The directory `/var/run/secrets/kubernetes.io/serviceaccount` does not exist inside the Pod
