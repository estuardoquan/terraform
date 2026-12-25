// Cluster nodes //
variable "servers" {
  type = map(object({
    vmid = number
    node = string
    template  = number
    domain = optional(string,"local")
    // HARDWARE
    cpu = optional(object({
      cores = optional(number, 2)
      type = optional(string, "x86-64-v2-AES")
    }),{})
    vga = optional(string)
    pci = optional(map(object({
      id = string
      rom = optional(string)
    })), {})
    datastore = optional(string, "local-lvm")
    disks = optional(map(object({
      size = optional(number, 2)
      lvm = optional(object({
        vg = optional(string, "vg0")
        lv = optional(map(object({
          mount = optional(string)
          size = optional(string, "100%")
        })), {
          "lv_root" = {}
        })
      }), {})
    })), {
      "scsi0" = {
        size = 4
      }
      "scsi1" = {
        lvm = {
          vg = "vg1"
          lv = {
            "lv_home" = {
              mount = "/home"
            }
          }
        }
      }
    })   
    swap_size = optional(string, "")
    memory = number
    // NETWORK
    address   = string
    nameservers = list(string)
    net = optional(object({
      bridge = optional(string,"vmbr0")
      gateway = optional(string, "10.0.0.254")
      prefix = optional(number, 24) 
      trunks = optional(string)
      vlan = optional(number)
    }),{})
    // ACCOUNT
    users = optional(map(object({
      shell = optional(string, "bash")
      groups = optional(list(string),[])
      hashed_passwd_file = optional(string)
      ssh_authorized_keys = optional(list(string), [
        "~/.ssh/id_workstation"
      ])
    })), {})
    packages = optional(list(string), [])
    runcmd = optional(list(string), [])
  }))
}

variable "ssh_key_file" {
  type    = string
  default = "~/.ssh/id_ed25519"
}

variable "github_ssh_key_file" {
  type    = string
  default = "~/.ssh/id_github"
}

variable "snippet_store" {
  type = string
  default = "local-lvm"
}

variable "snippet_node" {
  type = string
  default = "pve-39"
}

variable "default_packages" {
  type = list(string)
  default = []
}

