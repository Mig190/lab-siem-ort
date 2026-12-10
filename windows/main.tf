locals {
  roles = {
    salle = { vlan = 40, count = 1, vm_id_base = 107 } # actif
    admin = { vlan = 20, count = 1, vm_id_base = 108 } # 
    peda  = { vlan = 30, count = 1, vm_id_base = 109 } # 
    it    = { vlan = 99, count = 1, vm_id_base = 110 } # 
  }

  postes = merge([
    for role, cfg in local.roles : {
      for i in range(1, cfg.count + 1) :
      format("PC-%s-%02d", upper(role), i) => {
        vm_id = cfg.vm_id_base + i - 1
        vlan  = cfg.vlan
      }
    }
  ]...)
}


resource "proxmox_virtual_environment_vm" "poste" {
  for_each = local.postes

  name            = each.key
  node_name       = "srv1"
  vm_id           = each.value.vm_id
  tags            = ["windows", "poste"]
  pool_id         = "lab-siem-ort"
  stop_on_destroy = true
  started         = true

  bios    = "ovmf"
  machine = "pc-q35-11.0"
  lifecycle {
    ignore_changes = [keyboard_layout]
  }

  operating_system {
    type = "win11"
  }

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

  efi_disk {
    datastore_id      = "local-lvm"
    type              = "4m"
    pre_enrolled_keys = true
  }

  tpm_state {
    datastore_id = "local-lvm"
    version      = "v2.0"
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "sata0"
    size         = 64
  }

  cdrom {
    file_id   = "stockage:iso/Win11_24H2_French_x64.iso"
    interface = "ide2"
  }

  boot_order = ["sata0", "ide2"]

  network_device {
    bridge  = "vmbr1"
    model   = "e1000e"
    vlan_id = each.value.vlan
  }
}


resource "proxmox_virtual_environment_vm" "srv_fichiers" {
  name            = "srv-fichiers"
  node_name       = "srv1"
  vm_id           = 106
  tags            = ["windows", "serveur"]
  pool_id         = "lab-siem-ort"
  stop_on_destroy = true
  started         = true
  bios            = "ovmf"
  machine         = "pc-q35-11.0"

  lifecycle {
    ignore_changes = [keyboard_layout]
  }

  operating_system { type = "win11" }
  agent { enabled = false }
  cpu {
    cores = 2
    type  = "host"
  }
  memory { dedicated = 4096 }

  efi_disk {
    datastore_id      = "local-lvm"
    type              = "4m"
    pre_enrolled_keys = true
  }
  tpm_state {
    datastore_id = "local-lvm"
    version      = "v2.0"
  }
  disk {
    datastore_id = "local-lvm"
    interface    = "sata0"
    size         = 64
  }
  cdrom {
    file_id   = "stockage:iso/windows_server_2025.iso"
    interface = "ide2"
  }
  boot_order = ["sata0", "ide2"]

  network_device {
    bridge  = "vmbr1"
    model   = "e1000e"
    vlan_id = 10
  }
}