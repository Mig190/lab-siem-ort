
resource "proxmox_virtual_environment_vm" "kali" {
  name            = "kali-attaquant"
  node_name       = "srv1"
  vm_id           = 120
  tags            = ["attaquant", "kali"]
  pool_id         = "lab-siem-ort"
  stop_on_destroy = true
  started         = true

  agent {
    enabled = false
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    import_from  = "stockage:import/kali-cloud.raw"
    interface    = "virtio0"
    size         = 30
  }

  network_device {
    bridge  = "vmbr1"
    vlan_id = 40
  }

  serial_device {}

  initialization {
    datastore_id = "local-lvm"
    ip_config {
      ipv4 {
        address = "10.10.40.50/24"
        gateway = "10.10.40.1"
      }
    }
    dns {
      servers = ["10.10.10.10"]
    }
    user_account {
      username = "kali"
      keys     = [trimspace(file(pathexpand("~/.ssh/id_ed25519.pub")))]
    }
  }

  operating_system {
    type = "l26"
  }
}


/***********************Machine Debian**************************/

resource "proxmox_virtual_environment_vm" "debian_salle" {
  name            = "debian-salle-02"
  node_name       = "srv1"
  vm_id           = 121
  tags            = ["debian-salle-02"]
  pool_id         = "lab-siem-ort"
  stop_on_destroy = true
  started         = true

  agent {
    enabled = false
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    import_from  = "stockage:import/debian-13-genericcloud-amd64.qcow2"
    interface    = "virtio0"
    size         = 30
  }

  network_device {
    bridge  = "vmbr1"
    vlan_id = 40
  }

  serial_device {}

  initialization {
    datastore_id = "local-lvm"
    ip_config {
      ipv4 {
        address = "10.10.40.60/24"
        gateway = "10.10.40.1"
      }
    }
    dns {
      servers = ["10.10.10.10"]
    }
    user_account {
      username = "debian"
      keys     = [trimspace(file(pathexpand("~/.ssh/id_ed25519.pub")))]
    }
  }

  operating_system {
    type = "l26"
  }
}
