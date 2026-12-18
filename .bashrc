# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

if test -n "$KITTY_INSTALLATION_DIR"; then
    export KITTY_SHELL_INTEGRATION="enabled"
    source "$KITTY_INSTALLATION_DIR/shell-integration/bash/kitty.bash"
fi

if [[ -e $HOME/.aliasrc ]]; then
    source $HOME/.aliasrc
fi

source /usr/share/git/git-prompt.sh
PROMPT_COMMAND='PS1_CMD1=$(__git_ps1 "(%s)")'
PS1='\[\e[92m\]\u\[\e[0;2m\]@\[\e[0;96m\]\H\[\e[0m\] \[\e[93m\]\W\[\e[0m\]${PS1_CMD1}\n\[\e[92m\]\$\[\e[0m\] '

if [[ -e $HOME/.optionalrc ]]; then
    source $HOME/.optionalrc
fi

source $HOME/.envrc

gpg-connect-agent updatestartuptty /bye &> /dev/null

source /usr/share/fzf/key-bindings.bash
