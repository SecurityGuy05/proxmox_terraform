variable "proxmox_api_token" {
  description = "Proxmox API token in format user@pam!tokenid=secret"
  sensitive   = true
}

variable "vm_hostname" {
  description = "Hostname for the new VM"
  default     = "debian-vm"
}

variable "vm_ip" {
  description = "Static IP with prefix, e.g. 192.168.150.50/24"
  default     = "192.168.150.50/24"
}

variable "vm_gateway" {
  default = "192.168.150.1"
}

variable "vm_id" {
  description = "Proxmox VM ID (must be unique)"
  default     = 200
}

variable "vm_cores" {
  default = 2
}

variable "vm_memory" {
  description = "RAM in MB"
  default     = 2048
}

variable "vm_disk_size" {
  description = "Disk size in GB"
  default     = 20
}

variable "proxmox_ssh_password" {
  description = "Root SSH password for Proxmox host (used for snippet uploads)"
  sensitive   = true
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key file"
  default     = "~/.ssh/id_ed25519.pub"
}