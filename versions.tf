terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.105"
    }
  }
}

provider "proxmox" {
  endpoint  = "https://proxmox.homeyers.net/"
  api_token = var.proxmox_api_token
  insecure  = false

  ssh {
    agent    = false
    username = "root"
    password = var.proxmox_ssh_password
  }
}