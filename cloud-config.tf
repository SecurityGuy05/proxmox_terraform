resource "proxmox_virtual_environment_file" "cloud_config" {
  content_type = "snippets"
  datastore_id = "local"
  node_name    = "HomePVE"

  source_raw {
    file_name = "${var.vm_hostname}-user-data.yaml"
    data      = <<-EOF
      #cloud-config
      hostname: ${var.vm_hostname}
      timezone: America/Chicago
      users:
        - name: matthew
          groups: sudo
          shell: /bin/bash
          sudo: ALL=(ALL) NOPASSWD:ALL
          lock_passwd: true
          ssh_authorized_keys:
            - ${trimspace(data.local_file.ssh_public_key.content)}
      package_update: true
      package_upgrade: true
      packages:
        - qemu-guest-agent
        - curl
        - wget
        - vim
        - htop
        - tmux
      runcmd:
        - systemctl enable qemu-guest-agent
        - systemctl start qemu-guest-agent
    EOF
  }
}