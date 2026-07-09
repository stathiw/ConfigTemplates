# ConfigTemplates
Dev machine setup script and config templates for a fresh Ubuntu install.

## Usage

```bash
git clone <this-repo> && cd ConfigTemplates
chmod +x install.sh
./install.sh
```

## What's included

The install script will prompt for each section — skip anything you don't need.

| Section | What it does |
|---|---|
| **Common libraries** | git, curl, wget, build-essential, python3, ag, tree, htop, terminator |
| **Vim config** | Copies `vimrc` template to `~/.vimrc` (syntax on, line numbers, 4-space tabs) |
| **Claude Code** | Installs nvm, Node.js (if needed), and Claude Code CLI |
| **Docker** | Docker CE + Compose v2 + BuildX from official apt repo, adds user to docker group |
| **Tailscale** | Mesh VPN via official install script |
| **bash-git-prompt** | Git branch/status info in your terminal prompt |

## Config files

- `vimrc` — minimal vim configuration
- `bashrc` — bash config additions (WIP)
