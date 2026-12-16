
> <strong>Useful Resources</strong>: [Falco docs](https://falco.org/docs/)<br>
> <strong>Tip</strong>: Falco is deployed as a service, so it only sees the events of the node it runs on.
> * `ssh` into `node01` to read its logs.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Falco is installed and Pod `intruder` is running.

Trigger the alert:

* Read `/etc/shadow` from inside the Pod `intruder`

Capture it:

* Find the Falco alert this triggers
* Save that **one alert line** to `/root/alert.txt`
