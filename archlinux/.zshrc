# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=5000
SAVEHIST=5000
bindkey -e
# End of lines configured by zsh-newuser-install

# The following lines were added by compinstall
autoload -Uz compinit
compinit
# End of lines added by compinstall

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme

bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^H' backward-kill-word
bindkey '^[[3~' delete-char

zstyle ':completion:*' menu select

#alias ls='ls --color=auto'
#alias ll='ls -alFh --time-style=iso'
#alias la='ls -a --color=auto'

alias ls='eza'
alias ll='eza -alh'
alias la='eza -a'
alias lt='eza -T'

alias lg='lazygit'

alias ip='ip --color'
alias grep='grep --color=auto'
alias claer='clear'

alias ff="fastfetch"
#alias ffksm="ff --logo-type file --logo ~/repos/test/text/ksm2_24.txt"

alias niri-reload="niri msg action load-config-file"

alias ssh="kitty +kitten ssh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export PATH=$PATH:$(go env GOPATH)/bin
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.local/share/pnpm/bin:$PATH"

[[ -r "/usr/share/z/z.sh" ]] && source /usr/share/z/z.sh

export PATH="/opt/cangjie/bin:$PATH"
export PATH="/opt/cangjie/tools/bin:$PATH"

export EDITOR=vim
export VISUAL=vim

setopt INTERACTIVE_COMMENTS

export SYSTEMD_EDITOR=vim
