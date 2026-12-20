
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Namespace `app` has the Pods:

* `db` (label `role=db`), listening on TCP `3306` and TCP `9000`
* `backend` (label `role=backend`)
* `other`

Ensure proper hardening in namespace `app`:

* Deny all ingress and egress by default

Then combine **L3 + L4**:

* Allow ingress to the `db` Pods only from Pods labeled `role=backend` **and** only on `TCP/3306`, in a single rule
* `backend` needs egress to `db` on `TCP/3306` too

Validate it:

* `backend` can reach `db` on `3306`
* `backend` on another port (`9000`) is blocked
* Another Pod (`other`) on `3306` is blocked

Note: Test with `kubectl -n app exec backend -- wget -qO- -T 2 http://<db-ip>:3306/hostname`
