
> <strong>Useful Resources</strong>: [Falco docs](https://falco.org/docs/)

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Falco runs as a service on the `controlplane` node, and Pod `intruder` is running on that same node.

* Read `/etc/shadow` from inside the Pod `intruder`.
* Find the Falco alert this triggers and save that **one alert line** to `/root/alert.txt`.
