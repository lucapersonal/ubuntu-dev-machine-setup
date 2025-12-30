#!/bin/bash

# DESCRIPTION: Script to set up a Ubuntu development machine with essential tools and configurations.
# PREREQUISITES: Clone this repository to the target machine before running the script.


# 1. Install prerequisites (example for Debian/Ubuntu)
echo -e "\e[32mInstalling prerequisites (git, curl, zsh)...\e[0m"
sudo apt update && sudo apt install git nano tree curl git npm zsh -y

# 2. Set Zsh as the default shell (optional for automation, but usually desired)
echo -e "\e[32mSetting Zsh as the default shell for the current user...\e[0m"
sudo chsh -s $(which zsh) $(whoami)

# 3. Install Oh My Zsh in unattended mode
echo -e "\e[32mInstalling Oh My Zsh in unattended mode...\e[0m"
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# 4. (Optional) Add configurations, e.g., install plugins
# The Oh My Zsh directory is located at ~/.oh-my-zsh by default.
echo -e "\e[32mOh My Zsh installed. You may need to start a new terminal session for changes to take effect and then run install2.sh.\e[0m"
