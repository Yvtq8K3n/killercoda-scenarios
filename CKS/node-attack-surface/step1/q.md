
> <strong>Useful Resources</strong>: [Securing a Cluster](https://kubernetes.io/docs/tasks/administer-cluster/securing-a-cluster/)<br>
> <strong>Tip</strong>: Everything installed, loaded or listening on a node that nothing needs is free attack surface.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening on `node01`:

* Remove `apache2`, stopping and disabling its service first
* Blacklist the kernel modules `sctp` and `dccp` in `/etc/modprobe.d/blacklist.conf`
* Kill whatever is listening on port `8080`

Validate (optional):

* `apache2` is gone and nothing listens on port `8080` (`ss -ltnp`)
* `/etc/modprobe.d/blacklist.conf` lists `sctp` and `dccp`

Note: `ssh node01` to get there
