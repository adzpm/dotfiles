export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="" # the prompt is below

plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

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

export PATH="$HOME/.local/bin:$PATH"

export KUBECONFIG=$HOME/.kube/config:$HOME/.kube/vps-k3s.yaml

export PATH="$PATH:$(go env GOBIN)"


# edgeemu shell completion
command -v edgeemu >/dev/null && command -v compdef >/dev/null && source <(edgeemu completion zsh)


# Added by Antigravity CLI installer
export PATH="/Users/adzpm/.local/bin:$PATH"
