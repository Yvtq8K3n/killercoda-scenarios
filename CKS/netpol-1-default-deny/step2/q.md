
> <strong>Useful Resources</strong>: [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

<br>

Now `backend` needs its sessions back, and nobody else does.

Open only what is needed:

* Only the Pod `backend` of namespace `app` may reach `redis`, on TCP `6379`
* Keep the default deny

Validate it:

* `backend` reaches `redis`, `frontend` and `stranger/client` do not
* Save the response `backend` gets to `/root/allowed.txt`

Note: A `podSelector` alone only looks at the namespace of the policy
