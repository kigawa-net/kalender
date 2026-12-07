# Kalender GitHub Actions authentication to OpenBao

This Terraform configuration creates a GitHub Actions JWT auth mount, a
repository-and-branch-bound role, and a read-only policy for the CI secret.
It does not create or store credentials in Terraform state.

## Apply

Use an OpenBao administrative token through `VAULT_TOKEN` and set
`VAULT_ADDR` to the OpenBao base URL. Configure `openbao_address` to the same
URL, then run:

```sh
terraform init
terraform plan -var='openbao_address=https://bao.example.net'
terraform apply -var='openbao_address=https://bao.example.net'
```

The Vault Terraform provider is used because OpenBao exposes the Vault API.
Check provider resource compatibility against the deployed OpenBao version
before applying.

## Secret and GitHub setup

Create the KV v2 secret separately, without placing its values in Terraform:

```sh
bao kv put secret/kalender/ci \
  harbor_password='...' \
  kube_config='...'
```

The repository Actions variable `OPENBAO_ADDR` is created by this
configuration (`github_actions_variable`), so it does not need
to be added by hand. Set `openbao_address` to the same URL that the
workflow will reach, for example:

```sh
terraform plan  \
  -var='openbao_address=https://bao.kigawa.net'
terraform apply \
  -var='openbao_address=https://bao.kigawa.net'
```

The provider reads `GITHUB_TOKEN` from the environment. The token needs
`repository_variables: write` on `kigawa-net/kalender`.

The GitHub Actions workflow must request the same audience configured by
`jwt_audience` (`https://github.com/kigawa-net`) and use auth mount `jwt` and
role `kalender-github-actions`.

The role only accepts `repo:kigawa-net/kalender:ref:refs/heads/master`.
Consequently, pull request jobs cannot use this role. The policy grants read
access only to the configured KV v2 data path. If deployment credentials
should be isolated further, use separate policies/roles and read only the
required key in each job.
