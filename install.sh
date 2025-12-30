#!/bin/bash

# DESCRIPTION: Script to set up a Ubuntu development machine with essential tools and configurations.
# PREREQUISITES: Clone this repository to the target machine before running the script.

# update apt
sudo apt update -y
sudo apt upgrade -y

# install base packages
sudo apt install git nano tree curl git npm zsh -y

# install ohmyzsh
sudo sh -c "$(curl -fsSL https://raw.github.com/robbyrussell/oh-my-zsh/master/tools/install.sh)"

# install zsh pure prompt
git clone https://github.com/sindresorhus/pure.git "$HOME/.zsh/pure"

# install fastfetch
sudo apt install fastfetch -y

# install zsh syntax highlighting
echo 'deb http://download.opensuse.org/repositories/shells:/zsh-users:/zsh-syntax-highlighting/xUbuntu_22.04/ /' | sudo tee /etc/apt/sources.list.d/shells:zsh-users:zsh-syntax-highlighting.list
curl -fsSL https://download.opensuse.org/repositories/shells:zsh-users:zsh-syntax-highlighting/xUbuntu_22.04/Release.key | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/shells_zsh-users_zsh-syntax-highlighting.gpg > /dev/null
sudo apt install zsh-syntax-highlighting -y

# copy files
cd $(dirname "$0")
sudo cp .zshrc ~/.zshrc
sudo cp .hushlogin ~/.hushlogin
sudo cp .motd.sh /etc/motd.sh

mkdir ~/fastfetch
sudo cp config.jsonc ~/fastfetch/config.jsonc

# set execute permission for motd script
sudo chmod +x /etc/motd.sh