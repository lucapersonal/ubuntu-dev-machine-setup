# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME=""
ZSH_DISABLE_COMPFIX=true


# --- PLUGINS ---
# Load default plugins
plugins=(
  git
  vscode
)


# Load oh-my-zsh
source $ZSH/oh-my-zsh.sh

# Load additional plugins
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# --- PURE PROMPT ---
# Load ZSH pure theme (found in ~/.zsh/pure)
fpath+="$HOME/.zsh/pure"
autoload -U promptinit; promptinit

# Pure prompt options
PURE_CMD_MAX_EXEC_TIME=10

# Pure configuration (via zstyle)
zstyle :prompt:pure:path color green
zstyle ':prompt:pure:prompt:*' color cyan
zstyle :prompt:pure:git:stash show yes

# Run Pure
prompt pure


# --- CUSTOMIZATIONS ---
# Load MOTD Script (changes message of the day)
/etc/motd.sh

