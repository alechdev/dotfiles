# Add deno completions to search path
if [[ ":$FPATH:" != *":/home/alejandro/.zsh/completions:"* ]]; then export FPATH="/home/alejandro/.zsh/completions:$FPATH"; fi
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# plugins=(git)

# Oh My Zsh framework startup is disabled because plugins/themes are loaded with
# Zinit below.
# source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#555555"
zinit light Aloxaf/fzf-tab

# Add in snippets
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

# Minimal prompt: path and git branch when present.
autoload -Uz add-zsh-hook vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:git:*' unstagedstr '*'
zstyle ':vcs_info:git:*' stagedstr '+'
zstyle ':vcs_info:git:*' formats ' (%b%u%c)'
zstyle ':vcs_info:git:*' actionformats ' (%b|%a%u%c)'
setopt prompt_subst
# Hide zsh's marker for command output that does not end with a newline.
PROMPT_EOL_MARK=''
add-zsh-hook precmd vcs_info

_set_gpg_tty() {
  if [[ -t 1 ]]; then
    export GPG_TTY="$(tty)"
    gpg-connect-agent updatestartuptty /bye >/dev/null 2>&1
  fi
}
add-zsh-hook precmd _set_gpg_tty
_set_gpg_tty

PROMPT='${SSH_CONNECTION:+%n@%m }%(?..%F{196}[%?]%f )%F{39}%~%f%F{220}${vcs_info_msg_0_}%f %F{244}%(!.#.$)%f '
RPROMPT=''

autoload -Uz compinit
if [[ -n ${HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

zinit cdreplay -q

# Keybindings
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[[1;5C' forward-word    # Ctrl+Right
bindkey '^[[1;5D' backward-word  # Ctrl+Left
bindkey '^[[H'   beginning-of-line  # Home
bindkey '^[OH'   beginning-of-line  # Home (alt sequence)
bindkey '^[[F'   end-of-line        # End
bindkey '^[OF'   end-of-line        # End (alt sequence)
bindkey '^[[3;5~' kill-word         # Ctrl+Delete (delete word forward)

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups
setopt auto_cd
REPORTTIME=2

eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

# Private local overrides (SSH aliases, secrets, etc.)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH=$BUN_INSTALL/bin:$PATH

export DOCKER_GROUP=docker

# Java HOME
export JAVA_HOME=/usr/lib/jvm/java-26-openjdk

# Android SDK
export ANDROID_HOME=/opt/android-sdk
export ANDROID_SDK_ROOT=$ANDROID_HOME
export PATH=$ANDROID_HOME/platform-tools:$ANDROID_HOME/tools/bin:$PATH

# Netbeans fix
export _JAVA_AWT_WM_NONREPARENTING=1
export AWT_TOOLKIT=MToolkit
export _JAVA_OPTIONS='-Dawt.useSystemAAFontSettings=on'

# bun completions
[ -s "/home/alejandro/.bun/_bun" ] && source "/home/alejandro/.bun/_bun"

export QT_QPA_PLATFORM=wayland
export GDK_BACKEND=wayland
export MOZ_ENABLE_WAYLAND=1
export XDG_SESSION_TYPE=wayland
export ELECTRON_OZONE_PLATFORM_HINT=wayland

export PATH=$PATH:/home/alejandro/.spicetify

# Lazy-load NVM and Node tooling on first use.
export NVM_DIR="$HOME/.nvm"
_lazy_load_nvm() {
  unset -f _lazy_load_nvm nvm node npm npx corepack yarn pnpm
  [ -s "/usr/share/nvm/init-nvm.sh" ] && source "/usr/share/nvm/init-nvm.sh"
}
nvm() { _lazy_load_nvm; nvm "$@"; }
node() { _lazy_load_nvm; node "$@"; }
npm() { _lazy_load_nvm; npm "$@"; }
npx() { _lazy_load_nvm; npx "$@"; }
corepack() { _lazy_load_nvm; corepack "$@"; }
yarn() { _lazy_load_nvm; yarn "$@"; }
pnpm() { _lazy_load_nvm; pnpm "$@"; }

# pnpm
export PNPM_HOME="/home/alejandro/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Only source env file if it exists
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# Lazy-load pyenv shell integration on first use.
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
[[ -d $PYENV_ROOT/shims ]] && export PATH="$PYENV_ROOT/shims:$PATH"
_lazy_load_pyenv() {
  unset -f _lazy_load_pyenv pyenv
  eval "$(pyenv init - zsh)"
}
pyenv() { _lazy_load_pyenv; pyenv "$@"; }

eval "$(dircolors -b)"
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias space='sudo find . -maxdepth 1 -mindepth 1 -exec du -sh {} + | sort -h'
alias syu='sudo pacman -Syu --noconfirm'
alias yay-insiders='yay -S visual-studio-code-insiders-bin --noconfirm --answerclean All --answerdiff None'
#eval "$(gh copilot alias -- zsh)"

. "/home/alejandro/.deno/env"
# Created by `pipx` on 2025-09-24 20:20:53
export PATH="$PATH:/home/alejandro/.local/bin"

# OpenFront.io lobby watcher: ~/dev/of-lobbies (`of-lobbies` CLI, Waybar custom/of)

# Stable npm global bin directory for user-installed CLIs.
export PATH="$HOME/.local/npm-global/bin:$PATH"


export ROCM_PATH=/opt/rocm
export HSA_OVERRIDE_GFX_VERSION=11.0.0  # For RX 7900 series (gfx1100)

# opencode
export PATH=/home/alejandro/.opencode/bin:$PATH

alias c='ENV_FILE="$HOME/.config/opencode/.env"; [ -f "$ENV_FILE" ] && set -a && source "$ENV_FILE" && set +a; opencode --port=4096 --hostname=0.0.0.0'
alias cx='NO_PROXY=localhost,127.0.0.1,0.0.0.0 HTTP_PROXY=http://127.0.0.1:8080 HTTPS_PROXY=http://127.0.0.1:8080 NODE_EXTRA_CA_CERTS="$HOME/.mitmproxy/mitmproxy-ca-cert.pem" command opencode serve --port=4096 --hostname=0.0.0.0'
alias cpx='NO_PROXY=localhost,127.0.0.1,0.0.0.0 HTTP_PROXY=http://127.0.0.1:8080 HTTPS_PROXY=http://127.0.0.1:8080 NODE_EXTRA_CA_CERTS="$HOME/.mitmproxy/mitmproxy-ca-cert.pem" command opencode --hostname=0.0.0.0'
alias cpx2='NO_PROXY=localhost,127.0.0.1,0.0.0.0 HTTP_PROXY=http://127.0.0.1:8081 HTTPS_PROXY=http://127.0.0.1:8081 NODE_EXTRA_CA_CERTS="$HOME/.mitmproxy/mitmproxy-ca-cert.pem" command opencode --port=4096 --hostname=0.0.0.0'
alias cup='opencode upgrade'

# shuvcode
alias s='shuvcode --port=4097 --hostname=0.0.0.0'
alias sx='NO_PROXY=localhost,127.0.0.1,0.0.0.0 HTTP_PROXY=http://127.0.0.1:8080 HTTPS_PROXY=http://127.0.0.1:8080 NODE_EXTRA_CA_CERTS="$HOME/.mitmproxy/mitmproxy-ca-cert.pem" command shuvcode serve --port=4097 --hostname=0.0.0.0'
alias spx='NO_PROXY=localhost,127.0.0.1,0.0.0.0 HTTP_PROXY=http://127.0.0.1:8080 HTTPS_PROXY=http://127.0.0.1:8080 NODE_EXTRA_CA_CERTS="$HOME/.mitmproxy/mitmproxy-ca-cert.pem" command shuvcode --port=4097 --hostname=0.0.0.0'
alias sup='bun pm cache rm && bun remove -g shuvcode; bun i -g shuvcode@latest'

alias proxy='~/Downloads/proxy_app'

export EDITOR=zeditor

# WezTerm: report cwd (OSC 7) so tab titles show the path instead of "zsh"
if [[ -n "$WEZTERM_PANE" ]]; then
  _wezterm_osc7() {
    printf '\033]7;file://%s%s\033\\' "$HOST" "$PWD"
  }
  if typeset -f add-zsh-hook >/dev/null; then
    add-zsh-hook precmd _wezterm_osc7
  else
    precmd_functions+=(_wezterm_osc7)
  fi
fi


# Cargo (Rust) binaries
export PATH="$HOME/.cargo/bin:$PATH"

# Added by Antigravity CLI installer
export PATH="/home/alejandro/.local/bin:$PATH"



# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<
