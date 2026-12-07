resource "vault_jwt_auth_backend" "github" {
  path               = var.jwt_mount_path
  oidc_discovery_url = "https://token.actions.githubusercontent.com"
  bound_issuer       = "https://token.actions.githubusercontent.com"
}

resource "vault_policy" "github_actions" {
  name = "kalender-github-actions"

  policy = <<-EOT
    path "${var.kv_mount_path}/data/${var.secret_path}" {
      capabilities = ["read"]
    }
  EOT
}

resource "vault_jwt_auth_backend_role" "github_actions" {
  backend         = vault_jwt_auth_backend.github.path
  role_name       = "kalender-github-actions"
  role_type       = "jwt"
  user_claim      = "sub"
  bound_audiences = [var.jwt_audience]
  bound_subject   = "repo:${var.repository}:ref:refs/heads/${var.branch}"
  token_policies  = [vault_policy.github_actions.name]
  token_ttl       = 300
  token_max_ttl   = 300
}

# hashicorp/vault-action が `url: ${{ vars.OPENBAO_ADDR }}` を読むので、
# リポジトリの Actions variable をここで管理する。手で GitHub の UI から
# 追加すると再現性が失われ、初回の build-push-server が
# "Input required and not supplied: url" で落ちていた (2026-11-14〜)。
resource "github_actions_variable" "openbao_addr" {
  repository    = var.github_repository
  variable_name = "OPENBAO_ADDR"
  value         = var.openbao_address
}
