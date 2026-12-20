
> <strong>Useful Resources</strong>: [Securing a Cluster](https://kubernetes.io/docs/tasks/administer-cluster/securing-a-cluster/)<br>
> <strong>Tip</strong>: Everything installed, loaded or listening on a node that nothing needs is free attack surface.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Ensure proper hardening on `node01`:

* A web server is installed and not needed: stop and disable its service, then remove the package
* Blacklist the kernel modules `sctp` and `dccp` in `/etc/modprobe.d/blacklist.conf`
* Something listens on port `8080`: nothing should, **not even after a reboot**

Validate (optional):

* `ss -ltnp` shows nothing on port `8080`
* `/etc/modprobe.d/blacklist.conf` lists `sctp` and `dccp`

Note: `ssh node01` to get there
