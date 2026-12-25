snippet_store = "proxmox"
snippet_node = "pve-38"

servers = {
    dev = {
        vmid = 301
        node = "pve-38"
        template = 300
        memory = 4096
        disks = {
            "scsi0" = {
                size = 8
            }
            "scsi1" = {
                size = 16
                lvm = {
                    vg = "vg1"
                    lv = {
                        "lv_home" = {
                            mount = "/home"
                        }
                    }
                }
            }
        }
        cpu = {
            cores = 2
        }
        vga = "none"
        pci = {
            "hostpci0" = {
                id = "0000:06:00"
                rom = "d300-2-uefi.rom"
            }
        }
        address = "10.10.0.78"
        nameservers = ["10.10.0.254"]
        net = {
            bridge = "vmbr0"
            gateway = "10.10.0.254"
        }
        users = {
            admin = {
                groups = ["wheel"]
            }
        }
    }
}

default_packages = [
    "git",
    "neovim",
    "nodejs",
    "stow",
    "tmux",
    "unzip",
]
