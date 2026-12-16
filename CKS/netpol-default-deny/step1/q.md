
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Namespace `app` has three Pods: `backend` (nginx), `frontend` and `other` (busybox).

Ensure proper hardening in namespace `app`:

* Deny all ingress **and** egress traffic by default.
* Then allow `backend` to receive traffic **only** from `frontend`, on TCP port `80` (remember `frontend` needs egress to `backend` too).

Verify: `frontend` can reach `backend`, `other` cannot.

`kubectl -n app exec frontend -- wget -qO- -T 2 http://<backend-ip>`
