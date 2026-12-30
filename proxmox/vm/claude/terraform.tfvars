snippet_store = "proxmox"
cloudinit_store = "proxmox"
snippet_node = "pve-38"

servers = {
    "claude" = {
        vmid = 319
        node = "pve-38"
        template = 310
        memory = 4096
        cpu = {
            cores = 2
        }
        domain = "public"
        address = "10.255.255.79"
        nameservers = ["10.255.255.254"]
        net = {
            bridge = "vxlan0"
            gateway = "10.255.255.254"
        }
        #datastore = "local-lvm"
        disks = {
            "scsi0" = {
                size = 12
            }
            "scsi1" = {
                size = 32
                lvm = {
                    vg = "vg1"
                    lv = {
                        "lv_home" = {
                            mount = "/home"
                            size = "50%"
                        }
                        "lv_docker" = {
                            mount = "/var/lib/docker"
                            size = "100%"
                        }
                    }
                }
            }
        }
        packages = [
            "docker",
            "docker-compose",
            "libgcc", 
            "libstdc++", 
            "ripgrep",
        ]
        runcmd = [
            "systemctl enable --now docker",
            "su admin -c 'curl -fsSL https://claude.ai/install.sh | bash'",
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
