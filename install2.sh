#!/bin/bash

# DESCRIPTION: Script to set up the rest of the Ubuntu development environment and terminal.
# PREREQUISITES: Execute install1.sh first, then run this script in a new terminal session.


# 1. Prompt to let user know they should have restarted the terminal
echo -e "\e[32mContinuing setup... If you haven't run install1.sh and restarted your terminal session yet, please do so now.\e[0m"

read -p "Do you want to continue? " -n 1 -r
echo    # (optional) move to a new line
if [[ $REPLY =~ ^[Yy]$ ]]
then
  # 2. Add configurations, e.g., install plugins
  # The Oh My Zsh directory is located at ~/.oh-my-zsh by default.
  echo -e "\e[32mOh My Zsh installed. You may need to start a new terminal session for changes to take effect and then run install2.sh.\e[0m"

  # 2.1 Plugin - Pure Prompt
  echo -e "\e[32mInstalling Zsh Pure Prompt...\e[0m"
  git clone https://github.com/sindresorhus/pure.git "$HOME/.zsh/pure"

  # 2.2 Plugin - FastFetch
  echo -e "\e[32mInstalling FastFetch...\e[0m"
  sudo apt install fastfetch -y

  # 2.3 Plugin - Syntax Highlighting
  echo -e "\e[32mInstalling Zsh Syntax Highlighting...\e[0m"
  echo 'deb http://download.opensuse.org/repositories/shells:/zsh-users:/zsh-syntax-highlighting/xUbuntu_22.04/ /' | sudo tee /etc/apt/sources.list.d/shells:zsh-users:zsh-syntax-highlighting.list
  curl -fsSL https://download.opensuse.org/repositories/shells:zsh-users:zsh-syntax-highlighting/xUbuntu_22.04/Release.key | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/shells_zsh-users_zsh-syntax-highlighting.gpg > /dev/null
  sudo apt install zsh-syntax-highlighting -y

  # 2.4 Plugin - Autosuggestions
  echo -e "\e[32mInstalling Zsh Autosuggestions...\e[0m"
  echo 'deb http://download.opensuse.org/repositories/shells:/zsh-users:/zsh-autosuggestions/xUbuntu_22.04/ /' | sudo tee /etc/apt/sources.list.d/shells:zsh-users:zsh-autosuggestions.list
  curl -fsSL https://download.opensuse.org/repositories/shells:zsh-users:zsh-autosuggestions/xUbuntu_22.04/Release.key | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/shells_zsh-users_zsh-autosuggestions.gpg > /dev/null
  sudo apt install zsh-autosuggestions -y

  # 3. Copy configuration files
  echo -e "\e[32mCopying configuration files...\e[0m"
  sudo cp .zshrc ~/.zshrc
  sudo cp .hushlogin ~/.hushlogin

  sudo cp motd.sh /etc/motd.sh
  sudo chmod +x /etc/motd.sh

  mkdir ~/.local
  mkdir ~/.local/fastfetch
  sudo cp config.jsonc ~/.local/fastfetch/config.jsonc

  # 3. Symlink for MacOS Development folder (OrbStack only)
  if [ -d "/mnt/mac" ]; then
    echo -e "\e[32mCreating symlink for MacOS Development folder...\e[0m"
    ln -s /mnt/mac/Users/luca/Development ~/Development
  fi

  # 4. Final message
  echo -e "\e[32mSetup complete! Please restart your terminal or log out and back in to start using Zsh with Oh My Zsh.\e[0m"
else
  echo -e "\e[31mSetup aborted by user.\e[0m"
fi