snippet_store = "proxmox"

servers = {
    "claud-ia" = {
        vmid = 799
        node = "pve-39"
        template = 210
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
                size = 24
                lvm = {
                    vg = "vg1"
                    lv = {
                        "lv_home" = {
                            mount = "/home"
                            size = "33%"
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
            "su admin -c 'mkdir -p /home/claude/.config/rc/runlevels/default'",
            "su admin -c 'ln -sf /etc/user/init.d/dbus /etc/user/init.d/pipewire /etc/user/init.d/pipewire-pulse /etc/user/init.d/wireplumber /home/claude/.config/rc/runlevels/default/'",
            "su claude -c 'curl -fsSL https://claude.ai/install.sh | bash'",
            "su claude -c 'mkdir -p /home/claude/.config/rc/runlevels/default'",
            "su claude -c 'ln -sf /etc/user/init.d/dbus /etc/user/init.d/pipewire /etc/user/init.d/pipewire-pulse /etc/user/init.d/wireplumber /home/claude/.config/rc/runlevels/default/'"
        ]
        users = {
            admin = {
                groups = ["docker", "wheel"]
                hashed_passwd_file = ".secrets/admin-passwd"
            }
            claude = {
                hashed_passwd_file = ".secrets/claude-passwd"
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
