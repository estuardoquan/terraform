snippet_store = "proxmox"
cloudinit_store = "proxmox"

servers = {
    "edge-proxy" = {
        vmid = 299
        node = "pve-39"
        template = 200
        memory = 2048
        cpu = {
            cores = 2
        }
        domain = "public"
        address = "10.255.255.99"
        nameservers = ["10.255.255.254"]
        net = {
            bridge = "vxlan0"
            gateway = "10.255.255.254"
        }
        datastore = "vm"
        disks = {
            "scsi0" = {
                size = 4
            }
            "scsi1" = {
                size = 8
                lvm = {
                    vg = "vg1"
                    lv = {
                        "lv_home" = {
                            mount = "/home"
                            size = "25%"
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
            "docker-cli-compose",
        ]
        runcmd = [
            "rc-update add docker default",
            "rc-service docker start",
        ]
        users = {
            admin = {
                groups = ["docker", "wheel"]
            }
        }
    }
    "meta-bot" = {
        vmid = 298
        node = "pve-39"
        template = 200
        memory = 2048
        cpu = {
            cores = 2
        }
        domain = "public"
        address = "10.255.255.98"
        nameservers = ["10.255.255.254"]
        net = {
            bridge = "vxlan0"
            gateway = "10.255.255.254"
        }
        datastore = "vm"
        disks = {
            "scsi0" = {
                size = 4
            }
            "scsi1" = {
                size = 8
                lvm = {
                    vg = "vg1"
                    lv = {
                        "lv_home" = {
                            mount = "/home"
                            size = "25%"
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
            "docker-cli-compose",
        ]
        runcmd = [
            "rc-update add docker default",
            "rc-service docker start",
        ]
        users = {
            admin = {
                groups = ["docker", "wheel"]
            }
        }
    }
}

default_packages = [
    "build-base",
    "clang-extra-tools",
    "git",
    "lua-language-server",
    "neovim",
    "nodejs",
    "npm",
    "stow",
    "tmux",
    "tree-sitter-cli",
]
