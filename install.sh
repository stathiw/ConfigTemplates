#!/bin/bash

# Install script for the project

# Install common libraries
echo "Installing common libraries..."
sudo apt update && sudo apt install -y \
    git \
    curl \
    wget \
    build-essential \
    python3 \
    python3-pip \
    unzip \
    zip \
    software-properties-common \
    silversearcher-ag \
    tree \
    htop \
    terminator \

echo

# Install vimrc
# Ask user if they want to install the vimrc
# If 'Y' or 'y', copy the vimrc file to the user's home directory
read -p "Do you want to install the vimrc? (Y/n): " install_vimrc

if [[ "$install_vimrc" == "Y" || "$install_vimrc" == "y" || -z "$install_vimrc" ]]; then
    echo "Installing vimrc..."
    # Check if the vimrc already file exists
    
    if [ -f ~/.vimrc ]; then
        echo "Warning: ~/.vimrc already exists. It will be overwritten."
        read -p "Do you want to continue? (Y/n): " confirm
        if [[ "$confirm" != "Y" && "$confirm" != "y" && -n "$confirm" ]]; then
            echo "Aborting vimrc installation."
            exit 1
        fi
    else
        echo "No existing ~/.vimrc found. Proceeding with installation."
        # Create the .vimrc file
        touch ~/.vimrc
    fi
    cp vimrc ~/.vimrc
    echo "vimrc installed successfully."
else
    echo "Skipping vimrc installation."
fi
echo

# Ask user if install Copilot in vim
read -p "Do you want to install Copilot in vim? (Y/n): " install_copilot
if [[ "$install_copilot" == "Y" || "$install_copilot" == "y" || -z "$install_copilot" ]]; then
    echo "Installing Copilot in vim..."

    ### Install dependencies
    sudo apt update
    sudo apt install vim

    # Install nodejs
    # Download and install nvm:
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

    # in lieu of restarting the shell
    \. "$HOME/.nvm/nvm.sh"

    # Download and install Node.js:
    nvm install 22

    # Verify the Node.js version:
    node -v # Should print "v22.17.0".
    nvm current # Should print "v22.17.0".

    # Verify npm version:
    npm -v # Should print "10.9.2".

    ### Install copilot.vim
    git clone --depth=1 https://github.com/github/copilot.vim.git \
        ~/.vim/pack/github/start/copilot.vim

    
    echo "Copilot installed successfully."
else
    echo "Skipping Copilot installation."
fi
echo

# Install Docker
read -p "Do you want to install Docker? (Y/n): " install_docker
if [[ "$install_docker" == "Y" || "$install_docker" == "y" || -z "$install_docker" ]]; then
    echo "Installing Docker..."

    if command -v docker &> /dev/null; then
        echo "Docker is already installed: $(docker --version)"
    else
        # Remove any old/conflicting packages
        for pkg in docker.io docker-doc docker-compose podman-docker containerd runc; do
            sudo apt-get remove -y $pkg 2>/dev/null
        done

        # Add Docker's official GPG key and apt repo
        sudo apt-get install -y ca-certificates gnupg
        sudo install -m 0755 -d /etc/apt/keyrings
        curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
        sudo chmod a+r /etc/apt/keyrings/docker.gpg

        echo \
          "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
          $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
          sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

        sudo apt-get update
        sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

        # Add current user to docker group so you don't need sudo
        sudo usermod -aG docker $USER
        newgrp docker
        echo "Docker installed successfully."
    fi
else
    echo "Skipping Docker installation."
fi
echo

# Install Tailscale
read -p "Do you want to install Tailscale? (Y/n): " install_tailscale
if [[ "$install_tailscale" == "Y" || "$install_tailscale" == "y" || -z "$install_tailscale" ]]; then
    echo "Installing Tailscale..."

    if command -v tailscale &> /dev/null; then
        echo "Tailscale is already installed: $(tailscale version)"
    else
        curl -fsSL https://tailscale.com/install.sh | sh
        echo "Tailscale installed. Run 'sudo tailscale up' to connect."
    fi
else
    echo "Skipping Tailscale installation."
fi
echo

# Set up bash git prompts
echo "Setting up bash git prompt..."
# Clone the bash-git-prompt repository
if [ -d ~/.bash-git-prompt ]; then
    echo "Warning: ~/.bash-git-prompt already exists."
else
    git clone --depth=1 https://github.com/magicmonty/bash-git-prompt.git ~/.bash-git-prompt
fi

# Add to bashrc if not already present
if ! grep -q "bash-git-prompt" ~/.bashrc; then
    echo "source ~/.bash-git-prompt/gitprompt.sh" >> ~/.bashrc
    echo "Bash git prompt set up successfully."
else
    echo "Bash git prompt already set up in ~/.bashrc."
fi
