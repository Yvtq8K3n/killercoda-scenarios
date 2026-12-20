
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

<br>

Now open only what is needed:

* `backend` receives traffic **only** from `frontend`, on TCP port `80`
* `frontend` needs egress to `backend` too
* Keep the default deny in place

Validate it:

* `frontend` can reach `backend`
* `other` cannot reach `backend`
* Save the response `frontend` gets from `backend` to `/root/allowed.txt`

Note: Redirect the output of `kubectl -n app exec frontend -- wget -qO- -T 2 http://<backend-ip>` to the file
