variable "openbao_address" {
  description = "OpenBao base URL, without the /v1 suffix."
  type        = string
}

variable "repository" {
  description = "GitHub repository allowed to authenticate, in owner/name form."
  type        = string
  default     = "kigawa-net/kalender"
}

variable "branch" {
  description = "Protected branch allowed to authenticate."
  type        = string
  default     = "master"
}

variable "jwt_mount_path" {
  description = "OpenBao JWT auth mount path."
  type        = string
  default     = "jwt"
}

variable "kv_mount_path" {
  description = "KV v2 mount containing CI credentials."
  type        = string
  default     = "secret"
}

variable "secret_path" {
  description = "KV v2 path under the mount containing CI credentials."
  type        = string
  default     = "kalender/ci"
}

variable "jwt_audience" {
  description = "Audience requested by GitHub Actions and accepted by the OpenBao role."
  type        = string
  default     = "https://github.com/kigawa-net"
}

variable "github_owner" {
  description = "GitHub organization that owns the repository."
  type        = string
  default     = "kigawa-net"
}

variable "github_repository" {
  description = "GitHub repository name (without the owner) that receives the Actions variable."
  type        = string
  default     = "kalender"
}
