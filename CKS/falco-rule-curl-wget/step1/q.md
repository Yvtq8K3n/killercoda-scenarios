
> <strong>Useful Resources</strong>: [Falco rules](https://falco.org/docs/concepts/rules/)<br>
> <strong>Tip</strong>: Falco watches syscalls at runtime and alerts on behavior you define. A tool an attacker uses to download a payload can be caught the moment it runs.
> * Custom rules go in `falco_rules.local.yaml`, so the default file stays untouched

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Falco is installed on `node01` and the Pod `web` is running there.

Ensure proper monitoring with a custom rule in `/etc/falco/falco_rules.local.yaml`:

* Alert (`WARNING`) when `curl` or `wget` is executed inside a container
* The output must include the user, the Pod name and the namespace
* Restart Falco

Validate (optional):

* Run `curl` inside `web` and find your alert

Note: Falco only sees its own node, `ssh node01` to work there
