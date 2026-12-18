snippet_store = "proxmox"

servers = {
    "claud-ia" = {
        vmid = 799
        node = "pve-38"
        template = 200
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
        datastore = "local-lvm"
        disks = {
            "scsi0" = {
                size = 8
            }
            "scsi1" = {
                size = 56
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
            "docker-cli-compose",
            "libgcc", 
            "libstdc++", 
            "ripgrep"
        ]
        runcmd = [
            "rc-update add docker default",
            "rc-service docker start",
            "su claude -c 'curl -fsSL https://claude.ai/install.sh | bash'"
        ]
        users = {
            admin = {
                groups = ["docker", "wheel"]
            }
            claude = {}
        }
    }
    "claud-io" = {
        vmid = 798
        node = "pve-38"
        template = 200
        memory = 4096
        cpu = {
            cores = 2
        }
        domain = "public"
        address = "10.255.255.78"
        nameservers = ["10.255.255.254"]
        net = {
            bridge = "vxlan0"
            gateway = "10.255.255.254"
        }
        datastore = "local-lvm"
        disks = {
            "scsi0" = {
                size = 8
            }
            "scsi1" = {
                size = 56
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
            "docker-cli-compose",
            "libgcc", 
            "libstdc++", 
            "ripgrep"
        ]
        runcmd = [
            "rc-update add docker default",
            "rc-service docker start",
            "su claude -c 'curl -fsSL https://claude.ai/install.sh | bash'"
        ]
        users = {
            admin = {
                groups = ["docker", "wheel"]
            }
            claude = {}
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
