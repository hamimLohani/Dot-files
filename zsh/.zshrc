# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"


# Optional: disable compfix warning (do this early)
ZSH_DISABLE_COMPFIX=true

# Plugins (DO NOT include zsh-autosuggestions here)
# Removed: fzf (heavy), web-search (unused) for faster startup
plugins=(
  git
  zsh-syntax-highlighting
  z
  extract
)

# Load Oh My Zsh (must come BEFORE binding keys)
source $ZSH/oh-my-zsh.sh

# Manually source autosuggestions (after Oh My Zsh)
source $ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh



# search a file with preview and open with nvim 
alias openWithNvim='nvim $(fzf -m --preview="bat --color=always {}")'
alias ls='ls -p --color=auto'
alias la='eza -la'
alias cat='bat'
alias c='clear'
alias py='python3'
# ESP-IDF
alias get_idf='. $HOME/Developer/esp/esp-idf/export.sh'

EDITOR='nvim'

# Enable help command in zsh
autoload -Uz run-help
alias help=run-help

# Make TAB accept autosuggestions
# Restore default Right Arrow behavior
bindkey '^[[C' forward-char

# Make Left Arrow accept the suggestion
bindkey '^[[D' autosuggest-accept

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# Lazy-load Java only when needed
alias usejava='export JAVA_HOME=$(/usr/libexec/java_home -v 25); export PATH="$JAVA_HOME/bin:$PATH"; echo "Java environment loaded"'

# Keep other paths (needed for tools)
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
export PATH="/opt/homebrew/opt/python@3.13/libexec/bin:$PATH"
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
# Disabled automatic pyenv init to stop per-shell auto-activation of Python

# enable 24-bit color in terminal
export TERM=xterm-256color
export COLORTERM=truecolor
export PATH="/opt/homebrew/bin:$PATH"

# Lazy-load CPLEX only when needed
alias usecplex='export CPLEX_HOME=/Users/Inz_mac/Applications/CPLEX_Studio_Community2212/cplex; export DYLD_LIBRARY_PATH=$CPLEX_HOME/lib/arm64_osx/static_pic:$DYLD_LIBRARY_PATH; export PATH=$CPLEX_HOME/bin:$PATH; echo "CPLEX environment loaded"'


# Added by Antigravity
export PATH="/Users/Inz_mac/.antigravity/antigravity/bin:$PATH"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/Inz_mac/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/Inz_mac/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/Users/Inz_mac/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/Users/Inz_mac/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# Lazy-load conda function
conda() {
    __conda_setup="$('/Users/Inz_mac/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
    if [ $? -eq 0 ]; then
        eval "$__conda_setup"
    else
        if [ -f "/Users/Inz_mac/miniconda3/etc/profile.d/conda.sh" ]; then
            . "/Users/Inz_mac/miniconda3/etc/profile.d/conda.sh"
        else
            export PATH="/Users/Inz_mac/miniconda3/bin:$PATH"
        fi
    fi
    command conda "$@"
}

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/bin:/opt/homebrew/bin:$PATH"
export PATH="$HOME/bin:/opt/homebrew/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/Users/Inz_mac/.local/bin:$PATH"
