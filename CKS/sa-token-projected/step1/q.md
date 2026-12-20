
> <strong>Useful Resources</strong>: [Service Accounts](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/) , [Service Account Token Volume Projection](https://kubernetes.io/docs/concepts/storage/projected-volumes/#serviceaccounttoken)<br>
> <strong>Tip</strong>: Use a projected token when a Pod must prove its identity to something other than the Kubernetes API (Vault, a cloud service). The token mounted by default is meant for the API server, so a service that receives it could replay it there. A projected token is issued for one audience only, so a stolen copy is useless anywhere else.
> * `audience: vault` - only the receiver named here accepts the token
> * `expirationSeconds: 3600` - it dies after 1h and the kubelet renews it (minimum `600`)
> * `path` is the file name, `mountPath` is the directory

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
