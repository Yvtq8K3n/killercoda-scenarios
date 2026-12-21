
> <strong>Useful Resources</strong>: [Falco outputs](https://falco.org/docs/concepts/outputs/)<br>
> <strong>Tip</strong>: Alerts that only scroll by on a screen are lost. JSON written to a file can be searched, filtered and shipped to a central place.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

Falco is installed on `node01` and the Pod `web` is running there.

Ensure proper monitoring in `/etc/falco/falco.yaml`:

* Enable `json_output`
* Write the alerts to `/var/log/falco.json` (`file_output`)
* Restart Falco

Validate (optional):

* Trigger two different rules from `web`
* With `jq`, list only the rule name and the Pod of each alert

Note: Falco only sees its own node, `ssh node01` to work there
