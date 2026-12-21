
> <strong>Useful Resources</strong>: [Falco rules](https://falco.org/docs/concepts/rules/)<br>
> <strong>Tip</strong>: A stolen ServiceAccount token lets an attacker call the Kubernetes API as that Pod. Few legitimate processes read it, so a read is worth an alert.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Falco is installed on `node01` and the Pod `web` is running there.

Ensure proper monitoring with a custom rule in `/etc/falco/falco_rules.local.yaml`:

* Alert (`CRITICAL`) when any process in a container reads the ServiceAccount token (`/var/run/secrets/kubernetes.io/serviceaccount/token`)
* Restart Falco

Validate (optional):

* Run `cat` on the token inside `web` and find your alert

Note: Falco only sees its own node, `ssh node01` to work there
