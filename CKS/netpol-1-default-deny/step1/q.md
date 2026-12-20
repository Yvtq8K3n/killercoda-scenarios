
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: By default every Pod can talk to every other Pod, in any namespace. A NetworkPolicy only restricts the Pods it selects, so without a default deny a single forgotten Pod stays wide open. Start by denying everything, then open only what is needed.
> * `podSelector: {}` - an empty selector picks every Pod in the namespace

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
