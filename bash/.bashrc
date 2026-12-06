#
# ~/.bashrc
#


# for git prompt and git completions >>>
 . ~/.git-prompt.sh
 source ~/.git-completion.bash
# <<<

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

PROMPT_COMMAND='__git_ps1 "\w" "\\\$ "'
alias grep='grep --color=auto'

export FONTCONFIG_PATH=~/.local/share/fonts:$FONTCONFIG_PATH


# setup default editor $EDITOR
export EDITOR="nvim"

export PATH=$PATH:/home/niraj/opt/bin

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

case ":$PATH:" in
    *:/home/niraj/.juliaup/bin:*)
        ;;

    *)
        export PATH=/home/niraj/.juliaup/bin${PATH:+:${PATH}}
        ;;
esac

# <<< juliaup initialize <<<

# ls
alias ls='ls --color'

export PATH=$PATH:~/scripts

# unalias rm 2>/dev/null
# rm() {
#   echo "Use trash-put(tp) instead." >&2
#   return 1
# }

. "$HOME/.local/bin/env"

# petsc slepc
export PETSC_DIR=/home/niraj/petsc
export PETSC_ARCH=arch-linux-c-debug

export SLEPC_DIR=/home/niraj/slepc

alias rm='echo "This is not the command you are looking for."; false'
