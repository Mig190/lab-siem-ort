//VM Wazuh Indexer
resource "proxmox_virtual_environment_vm" "wazuh_indexer" {
  name            = "wazuh-indexer"
  node_name       = "srv1"
  vm_id           = 201
  tags            = ["siem", "wazuh"]
  pool_id         = "lab-siem-ort"
  stop_on_destroy = true

  agent {
    enabled = false
  }
  cpu {
    cores = 4
    type  = "host"
  }

  memory {
    dedicated = 8192
  }

  disk {
    datastore_id = "local-lvm"
    import_from  = "stockage:import/noble-server-cloudimg-amd64.qcow2"
    interface    = "virtio0"
    iothread     = true
    discard      = "on"
    size         = 80
  }

  network_device {
    bridge  = "vmbr1"
    vlan_id = 15
  }

  initialization {
    datastore_id = "local-lvm"
    ip_config {
      ipv4 {
        address = "10.10.15.10/28"
        gateway = "10.10.15.1"
      }
    }
    dns {
      servers = ["10.10.15.1"]
    }
    user_account {
      username = var.admin_user
      keys     = [trimspace(file(var.ssh_public_key_path))]
    }
  }
  operating_system {
    type = "l26"
  }


}

//VM Wazuh Manager
resource "proxmox_virtual_environment_vm" "wazuh_manager" {
  name            = "wazuh-manager"
  node_name       = "srv1"
  vm_id           = 202
  tags            = ["siem", "wazuh"]
  pool_id         = "lab-siem-ort"
  stop_on_destroy = true

  agent {
    enabled = false
  }
  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = "local-lvm"
    import_from  = "stockage:import/noble-server-cloudimg-amd64.qcow2"
    interface    = "virtio0"
    iothread     = true
    discard      = "on"
    size         = 40
  }

  network_device {
    bridge  = "vmbr1"
    vlan_id = 15
  }

  initialization {
    datastore_id = "local-lvm"
    ip_config {
      ipv4 {
        address = "10.10.15.11/28"
        gateway = "10.10.15.1"
      }
    }
    dns {
      servers = ["10.10.15.1"]
    }
    user_account {
      username = var.admin_user
      keys     = [trimspace(file(var.ssh_public_key_path))]
    }
  }
  operating_system {
    type = "l26"
  }


}

//VM Wazuh Dashboard

resource "proxmox_virtual_environment_vm" "wazuh_dashboard" {
  name            = "wazuh-dashboard"
  node_name       = "srv1"
  vm_id           = 203
  tags            = ["siem", "wazuh"]
  pool_id         = "lab-siem-ort"
  stop_on_destroy = true

  agent {
    enabled = false
  }
  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = "local-lvm"
    import_from  = "stockage:import/noble-server-cloudimg-amd64.qcow2"
    interface    = "virtio0"
    iothread     = true
    discard      = "on"
    size         = 30
  }

  network_device {
    bridge  = "vmbr1"
    vlan_id = 15
  }

  initialization {
    datastore_id = "local-lvm"
    ip_config {
      ipv4 {
        address = "10.10.15.12/28"
        gateway = "10.10.15.1"
      }
    }
    dns {
      servers = ["10.10.15.1"]
    }
    user_account {
      username = var.admin_user
      keys     = [trimspace(file(var.ssh_public_key_path))]
    }
  }
  operating_system {
    type = "l26"
  }


}