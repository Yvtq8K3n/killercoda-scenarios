
> <strong>Useful Resources</strong>: [Service Account Token Volume Projection](https://kubernetes.io/docs/concepts/storage/projected-volumes/#serviceaccounttoken)<br>
> <strong>Tip</strong>: A projected token is issued by Kubernetes for one specific receiver and expires on its own, unlike the long-lived default token.
> * `audience: vault` - who the token is for. The receiving service rejects any token whose `aud` is not its own, so a leaked token is useless elsewhere.
> * `expirationSeconds: 3600` - how long it lives. The kubelet renews it before it expires, so the Pod always reads a fresh one (the minimum is `600`).
> * `path: vault-token` - the file name of the token inside the volume.
> * `mountPath: /var/run/secrets/tokens` - the directory where the volume is mounted in the container.

For this question, please set this context (In exam, diff cluster name)

`kubectl config use-context kubernetes-admin@kubernetes`{{exec}}

<br>

A ServiceAccount `app-sa` exists in the `default` namespace.

Create a Pod `proj` (image `nginx`) that uses `app-sa`:

* Do **not** auto-mount the default token
* Project a token manually: audience `vault`, expiry `3600` seconds, mounted at `/var/run/secrets/tokens` as `vault-token`

Validate it:

* The file `/var/run/secrets/tokens/vault-token` exists in the Pod
* The token's `aud` claim is `vault`
