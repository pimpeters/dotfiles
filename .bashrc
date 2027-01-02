# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Ensure git-prompt.sh is downloaded
if [ ! -f ~/.git_prompt.sh ]; then
    curl -fsSL --connect-timeout 5 https://raw.githubusercontent.com/git/git/v2.52.0/contrib/completion/git-prompt.sh -o ~/.git_prompt.sh.tmp \
        && mv ~/.git_prompt.sh.tmp ~/.git_prompt.sh
fi

if [ -f ~/.git_prompt.sh ]; then
    source ~/.git_prompt.sh
else
    __git_ps1() { :; } # Keep the prompt working when the download failed
fi

export KEYTIMEOUT=1
export EDITOR=nvim
export GIT_EDITOR=nvim

export GIT_PS1_SHOWDIRTYSTATE=1
export GIT_PS1_SHOWSTASHSTATE=1
export GIT_PS1_SHOWUNTRACKEDFILES=
export GIT_PS1_SHOWCOLORHINTS=1
export GIT_PS1_DESCRIBE_STYLE="branch"

PS1='\[\e[34m\]\w\[\e[0m\]$(__git_ps1 " (\[\e[32m\]%s\[\e[0m\])")\[\e[35m\] | \[\e[0m\]'

# Include .bashrc.local if it exists
[ -f "$HOME/.bashrc.local" ] && source "$HOME/.bashrc.local"
