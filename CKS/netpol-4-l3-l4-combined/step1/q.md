
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)<br>
> <strong>Tip</strong>: L3 + L4 together decide who may reach a Pod and on which port.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening in namespace `app`:

* By default all ingress and egress should be denied

Combining **L3 + L4**:

* Allow ingress to `db` pods only from `role=backend` pods **and** only on `TCP/3306`, in a single rule
* `backend` needs egress to `db` on `TCP/3306` too

Validate (optional):

* `backend` can reach `db` on `3306`
* `backend` on another port (for example `9000`), or `other` on `3306`, is blocked
