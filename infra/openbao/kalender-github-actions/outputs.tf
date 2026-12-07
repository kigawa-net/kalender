output "openbao_address" {
  description = "Set this as the GitHub Actions repository variable OPENBAO_ADDR."
  value       = var.openbao_address
}

output "jwt_mount_path" {
  value = vault_jwt_auth_backend.github.path
}

output "role_name" {
  value = vault_jwt_auth_backend_role.github_actions.role_name
}

output "required_kv_path" {
  description = "Create this KV v2 secret separately with harbor_password and kube_config fields."
  value       = "${var.kv_mount_path}/${var.secret_path}"
}
