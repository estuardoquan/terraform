snippet_store = "proxmox"

servers = {
    "shopify-ia" = {
        vmid = 799
        node = "pve-39"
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
                size = 32
            }
            "scsi1" = {
                size = 32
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
        packages = [
           "libgcc", 
           "libstdc++", 
           "ripgrep"
        ]
        runcmd = [
            "su claude -c 'curl -fsSL https://claude.ai/install.sh | bash'"
        ]
        users = {
            admin = {
                groups = ["wheel"]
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
