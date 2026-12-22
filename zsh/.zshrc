# History: shared by all tabs, no repeats in a row, and a command that starts
# with a space is not saved.
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt extended_history share_history hist_ignore_dups hist_ignore_space
setopt hist_expire_dups_first hist_verify
alias history='fc -l 1'

# Folders: a path alone is enough to go there, `cd -<Tab>` lists the last ones.
setopt auto_cd auto_pushd pushd_ignore_dups pushd_minus
alias -g ...='../..' ....='../../..' .....='../../../..'
alias -- -='cd -'

setopt interactive_comments long_list_jobs no_flow_control

# Colours and short names.
export LSCOLORS=Gxfxcxdxbxegedabagacad
export LS_COLORS='di=1;36:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43'
export PAGER=${PAGER:-less} LESS=${LESS:--R}
alias ls='ls -G' l='ls -lah' ll='ls -lh' la='ls -lAh'
alias grep='grep --color=auto --exclude-dir={.git,.hg,.svn,.idea,.venv,venv}'
alias diff='diff --color=auto'
alias md='mkdir -p'
alias gpr='git pull --rebase'

# Completion: a menu to walk with the arrows, any letter case, parts of words.
typeset -U fpath
fpath=(~/.local/share/zsh/completions /opt/homebrew/share/zsh/site-functions $fpath)
zmodload zsh/complist
autoload -Uz compinit && compinit
setopt complete_in_word always_to_end
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path ~/.cache/zsh
zstyle ':completion:*:*:*:users' ignored-patterns '_*'
zstyle ':completion:*:*:*:*:processes' command "ps -u $USERNAME -o pid,user,comm -w -w"

# Keys: Up and Down search the history for what is already typed, Ctrl+X Ctrl+E
# opens the line in the editor. Words end at any punctuation.
bindkey -e
WORDCHARS=
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search edit-command-line
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
zle -N edit-command-line
bindkey '^[[A' up-line-or-beginning-search '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search '^[OB' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line '^[OH' beginning-of-line
bindkey '^[[F' end-of-line '^[OF' end-of-line
bindkey '^[[1;5D' backward-word '^[[1;5C' forward-word
bindkey '^[[3~' delete-char '^[[3;5~' kill-word
bindkey '^[[Z' reverse-menu-complete
bindkey '^X^E' edit-command-line
bindkey ' ' magic-space

# Quote the special characters of a pasted link.
autoload -Uz bracketed-paste-magic url-quote-magic
zle -N bracketed-paste bracketed-paste-magic
zle -N self-insert url-quote-magic

# Prompt: path, git, an arrow that turns red after an error; on the right,
# background jobs and the time of a command longer than 3 seconds.
# Git: <behind >ahead *stashes ~conflicts +staged !changed ?untracked.
# The OSC 133 marks let iTerm2 jump between commands.
zmodload zsh/datetime
autoload -Uz add-zsh-hook
setopt prompt_subst

_prompt_git() {
  local line head oid behind=0 ahead=0 stash=0 conflict=0 staged=0 changed=0 new=0
  _prompt_vcs=
  for line in ${(f)"$(git --no-optional-locks status --porcelain=v2 --branch --show-stash 2>/dev/null)"}; do
    case $line in
      '# branch.oid '*)  oid=${line##* } ;;
      '# branch.head '*) head=${line#\# branch.head } ;;
      '# branch.ab '*)   ahead=${${line#*+}%% *} behind=${line##*-} ;;
      '# stash '*)       stash=${line##* } ;;
      'u '*)             (( ++conflict )) ;;
      '? '*)             (( ++new )) ;;
      [12]' '*)
        [[ $line[3] == . ]] || (( ++staged ))
        [[ $line[4] == . ]] || (( ++changed )) ;;
    esac
  done
  [[ -n $head ]] || return 0
  [[ $head == '(detached)' ]] && head=@${oid[1,8]}
  _prompt_vcs=" %F{2}${head//\%/%%}"
  (( behind )) && _prompt_vcs+=" <$behind"
  (( ahead )) && _prompt_vcs+=" >$ahead"
  (( stash )) && _prompt_vcs+=" *$stash"
  (( conflict )) && _prompt_vcs+=" %F{1}~$conflict"
  (( staged )) && _prompt_vcs+=" %F{3}+$staged"
  (( changed )) && _prompt_vcs+=" %F{3}!$changed"
  (( new )) && _prompt_vcs+=" %F{4}?$new"
  return 0
}

_prompt_preexec() {
  _prompt_start=$EPOCHREALTIME
  print -n '\e]133;C;\a'
}

_prompt_precmd() {
  local code=$? dir=${(%):-%~}
  _prompt_time=
  if [[ -n $_prompt_start ]]; then
    print -n "\e]133;D;$code\a"
    local -i s=$(( EPOCHREALTIME - _prompt_start ))
    if (( s >= 3 )); then
      (( s >= 3600 )) && _prompt_time+="$(( s / 3600 ))h "
      (( s >= 60 )) && _prompt_time+="$(( s / 60 % 60 ))m "
      _prompt_time+="$(( s % 60 ))s"
    fi
    _prompt_start=
  fi
  _prompt_dir="%F{4}${${dir%${dir##*/}}//\%/%%}%B${${dir##*/}//\%/%%}%b"
  _prompt_git
}

add-zsh-hook preexec _prompt_preexec
add-zsh-hook precmd _prompt_precmd
PROMPT=$'%{\e]133;A\a%}${_prompt_dir}${_prompt_vcs} %(?.%F{2}.%F{1})>%f %{\e]133;B\a%}'
RPROMPT='%F{8}%(1j.&%j .)${_prompt_time}%f'

# Tab title: the folder, or the command while it runs. The terminal also gets
# the full path, to open new tabs in the same folder.
_title() {
  [[ $TERM == dumb ]] || print -rn -- $'\e]1;'"${(V)1}"$'\a\e]2;'"${(V)2}"$'\a'
}
_title_preexec() {
  setopt local_options extended_glob
  _title "${1[(wr)^(*=*|sudo|ssh|-*)]}" "${2[1,100]}"
}
_title_precmd() {
  setopt local_options extended_glob no_multibyte
  local url=${PWD//(#m)[^a-zA-Z0-9\/._~-]/%${(l:2::0:)$(( [##16] #MATCH ))}}
  [[ $TERM == dumb ]] || print -rn -- $'\e]7;file://'"$HOST$url"$'\e\\'
  setopt multibyte
  _title "${(%):-%15<..<%~%<<}" "${(%):-%n@%m:%~}"
}
add-zsh-hook preexec _title_preexec
add-zsh-hook precmd _title_precmd

export PATH="$HOME/.local/bin:$PATH"

export KUBECONFIG=$HOME/.kube/config:$HOME/.kube/vps-k3s.yaml

export PATH="$PATH:$(go env GOBIN)"


# edgeemu shell completion
command -v edgeemu >/dev/null && command -v compdef >/dev/null && source <(edgeemu completion zsh)


# Added by Antigravity CLI installer
export PATH="/Users/adzpm/.local/bin:$PATH"

# Suggestions from the history and syntax colours, both from Homebrew.
# Keep them last: they wrap the keys set above.
for _plugin in zsh-autosuggestions zsh-syntax-highlighting; do
  [[ -r /opt/homebrew/share/$_plugin/$_plugin.zsh ]] && source /opt/homebrew/share/$_plugin/$_plugin.zsh
done
unset _plugin
