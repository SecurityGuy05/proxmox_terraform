data "local_file" "ssh_public_key" {
  filename = var.ssh_public_key_path
}

resource "proxmox_virtual_environment_vm" "debian" {
  name      = var.vm_hostname
  node_name = "HomePVE"
  vm_id     = var.vm_id

  clone {
    vm_id = 9000
    full  = true
  }

  agent {
    enabled = true
  }

  cpu {
    cores = var.vm_cores
    type  = "host"
  }

  memory {
    dedicated = var.vm_memory
  }

  disk {
    datastore_id = "local-zfs"
    interface    = "scsi0"
    size         = var.vm_disk_size
    discard      = "on"
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    datastore_id = "local-zfs"

    ip_config {
      ipv4 {
        address = var.vm_ip
        gateway = var.vm_gateway
      }
    }
    user_data_file_id = proxmox_virtual_environment_file.cloud_config.id
  }

  operating_system {
    type = "l26"
  }

  started = true
}

output "vm_ip" {
  value = var.vm_ip
}

output "ssh_command" {
  value = "ssh matthew@${split("/", var.vm_ip)[0]}"
}