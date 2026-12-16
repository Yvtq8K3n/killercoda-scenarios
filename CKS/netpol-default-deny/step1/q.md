
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Namespace `app` has three Pods: `backend` (nginx), `frontend` and `other` (busybox).

Ensure proper hardening in namespace `app`:

* Deny all ingress by default
* Deny all egress by default

Validate it:

* `frontend` cannot reach `backend`
* Save the output of that test to `/root/blocked.txt`

Note: Get the backend IP with `kubectl -n app get pod backend -o jsonpath='{.status.podIP}'`, then test with `kubectl -n app exec frontend -- wget -qO- -T 2 http://<backend-ip>`. The error goes to stderr, so redirect it with `2>`
