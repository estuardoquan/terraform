snippet_store = "proxmox"

servers = {
    "bkup-0" = {
        vmid = 301
        node = "pve-38"
        template = 399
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
        address = "10.255.255.39"
        nameservers = ["10.255.255.254"]
        net = {
            bridge = "vmbr0"
            gateway = "10.255.255.254"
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
