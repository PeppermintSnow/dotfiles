# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/snow/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

# Fetch tty number for use in the subsequent conditionals
if [[ "$(tty)" == "/dev/tty1" ]]; then
    exec river
fi

eval "$(starship init zsh)"

# dotfiles and cargo
export PATH="$PATH:$HOME/.dotfiles/bin:$HOME/.local/bin:$HOME/.cargo/bin"

# android
export ANDROID_HOME=/opt/android-sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
export PATH=$PATH:$ANDROID_HOME/platform-tools

# flutter
export PATH="/opt/flutter/bin:$PATH"
