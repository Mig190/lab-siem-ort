variable "admin_user" {
  description = "compte cree par cloud-init dans les VM Wazuh"
  type        = string
  default     = "mk"
}

variable "ssh_public_key_path" {
  description = "Cle publique SSH copie dans les VM"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}