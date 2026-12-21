
> <strong>Useful Resources</strong>: [Falco rules](https://falco.org/docs/concepts/rules/)<br>
> <strong>Tip</strong>: A mistake in one custom rule stops Falco from starting, and the node loses its runtime protection. Validate a rules file before you restart the service.
> * `falco -V <file>` validates a rules file without starting Falco

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Falco is installed on `node01`, the Pod `web` is running there.

A colleague edited `/etc/falco/falco_rules.local.yaml` and now Falco does not start.

Ensure proper monitoring again:

* Find out why Falco fails
* Fix it
* Falco must be running and raising alerts again

Validate (optional):

* Read `/etc/shadow` inside `web` and find the alert

Note: Falco only sees its own node, `ssh node01` to work there
