
> <strong>Useful Resources</strong>: [Service Account Token Volume Projection](https://kubernetes.io/docs/concepts/storage/projected-volumes/#serviceaccounttoken)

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
