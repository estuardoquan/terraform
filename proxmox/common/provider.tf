terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.66"
    }
  }
}

variable "proxmox_api_url" {
  type = string
}

variable "proxmox_api_token" {
  type      = string
  sensitive = true
}

# root@pam password. Replaces the API token when set: Proxmox only accepts
# hostpci with a raw device id or a ROM file from a root@pam login.
variable "proxmox_password" {
  type      = string
  sensitive = true
  default   = ""
}

variable "proxmox_ssh_user" {
  type    = string
  default = "root"
}

provider "proxmox" {
  endpoint  = var.proxmox_api_url
  api_token = var.proxmox_password == "" ? var.proxmox_api_token : null
  username  = var.proxmox_password == "" ? null : "root@pam"
  password  = var.proxmox_password == "" ? null : var.proxmox_password
  insecure  = true

  # Snippets are uploaded over SFTP, not the HTTP API — a PAM account is
  # required. The API token cannot do this on its own.
  #ssh {
  #  agent    = true
  #  username = var.proxmox_ssh_user
  #}

  ssh {
    username    = var.proxmox_ssh_user
    private_key = file(pathexpand(var.ssh_key_file))
  }
}
