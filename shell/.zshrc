# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
typeset -U path PATH

# Load local environment variables (secrets, IPs, etc.)
# Create ~/.env.local with your private values - see .env.local.example
[[ -f ~/.env.local ]] && source ~/.env.local

# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:/home/linuxbrew/.linuxbrew/bin:$PATH

# Path to your Oh My Zsh installation.
#export PATH="$HOME/.local/bin:$PATH"
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="afowler"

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
plugins=(git zsh-autosuggestions zoxide)

source $ZSH/oh-my-zsh.sh

# User configuration

# Ensure zoxide is initialized even if plugin loading is skipped in some shells.
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
   export EDITOR='nvim'
   export VISUAL='nvim'
# fi

export PROJECT_PATHS="/mnt/c/Users/Developer/Documents"
export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git --exclude node_modules"
export FZF_DEFAULT_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exlude .git"

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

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
alias ds="docker start next -i"
alias d3="docker start next_n3 -i"
alias lab="docker start next_n3Lab -i"
alias sys="ssh ${SSH_SYS}"
alias crt="ssh ${SSH_CRT}"
alias root="ssh ${SSH_ROOT}"
alias 205="ssh ${SSH_205}"
alias ai="ssh ${SSH_AI}"
alias docs='cd /mnt/c/Users/Developer/Documents'
alias dev='cd /mnt/c/Users/Developer/Documents/devnext'
alias alv='/mnt/c/Users/Developer/Documents/DevAlvarado'
alias n3='cd /mnt/c/Users/Developer/Documents/n3'
alias n='nvim'
alias la='ls -la'
alias ..='cd ..'
alias c='cd'
alias cn="cd ~/.config/nvim/"
alias d="docker"
alias co="sftp -i ${PATH_COSACO}"
alias h='cd $HOME'
alias notes='/mnt/c/Users/Developer/Documents/mind/mindNextcloud/notes'
alias dots="/mnt/c/Users/Developer/Documents/DevAlvarado/dots"
alias o="opencode"
alias fb='fzf --preview="bat --theme=gruvbox-dark --color=always {}"'
alias fn='nvim $(fzf --preview="bat --theme=gruvbox-dark --color=always {}")'

setopt NO_NOMATCH
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

#Auto-start tmux
if command -v tmux >/dev/null 2>&1; then
  if [[ -z "$TMUX" && "$TERM" != "dumb" ]]; then
    tmux has-session -t dev 2>/dev/null && tmux attach -t dev || tmux new -s dev
  fi
fi

#Icons
autoload -Uz vcs_info
precmd() { vcs_info }

zstyle ':vcs_info:git:*' formats ''
zstyle ':vcs_info:*' enable git
setopt prompt_subst
#PROMPT='%F{cyan}%n%f:%F{blue}%~%f %F{magenta}${vcs_info_msg_0_}%f ❯ '

# opencode
export PATH=/home/developer/.opencode/bin:$PATH

# LS_COLORS - Vesper theme (naranja #FFC799)
export LS_COLORS="di=38;2;255;199;153:ow=38;2;255;199;153:tw=38;2;255;199;153"

export PATH="$PATH:/opt/mssql-tools18/bin"
