snippet_store = "proxmox"
cloudinit_store = "proxmox"
snippet_node = "pve-38"

servers = {
    dev = {
        vmid = 311
        node = "pve-38"
        template = 310
        memory = 8192
        cpu = {
            cores = 4
            type = "host"
        }
        address = "10.10.0.79"
        nameservers = ["10.10.0.254"]
        net = {
            bridge = "vmbr0"
            gateway = "10.10.0.254"
        }
        # datastore = ""
        disks = {
            "scsi0" = {
                size = 16
            }
            "scsi1" = {
                size = 32
                lvm = {
                    vg = "vg1"
                    lv = {
                        "lv_home" = {
                            mount = "/home"
                            size = "100%"
                        }
                        "lv_docker" = {
                            mount = "/var/lib/docker"
                            size = "25%"
                        }                   
                    }
                }
            }
        }
       packages = [
            "docker",
            "docker-compose",
        ]
        runcmd = [
            "systemctl enable --now docker",
        ]
        users = {
            admin = {
                groups = ["docker", "wheel"]
                hashed_passwd_file = "~/.secrets/admin-passwd"
            }
        }
    }
}

default_packages = [
    "git",
    "neovim",
    "nodejs",
    "npm",
    "stow",
    "tmux",
    "iperf3"
]

