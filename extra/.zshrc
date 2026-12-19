# Homebrew: static output of `brew shellenv` (saves spawning brew on every shell).
# It goes before Cure so compinit sees Homebrew's completions.
export HOMEBREW_PREFIX="/opt/homebrew" HOMEBREW_CELLAR="/opt/homebrew/Cellar" HOMEBREW_REPOSITORY="/opt/homebrew"
fpath[1,0]="/opt/homebrew/share/zsh/site-functions"
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin${PATH+:$PATH}"
export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}"

CURE_HOME=${ZDOTDIR:-${HOME}}/.cure

if [ ! -d "$CURE_HOME" ]; then
  git clone https://github.com/cgcoronel/cure "$CURE_HOME"
fi

source ${CURE_HOME}/init.zsh

export PATH=$PATH:/usr/local/bin:/usr/local/go/bin
##export PATH=$PATH:/usr/local/bin:/opt/homebrew/bin/

alias vim='nvim' 
alias ca=cursor-agent
alias python=python3

alias config='cd /Users/Cristian/.config/nvim'
alias config-cursor='cd /Users/Cristian/.config/nvim-cursor'
alias clean='sh /Users/Cristian/.config/nvim/extra/clean.sh'

alias x='cd /Users/Cristian/projects/xepelin'
alias cc='sh /Users/Cristian/.config/nvim/extra/clean.sh'
alias fu='nvim -c G'

# fnm para setear la version de node: fnm use
export PATH="/Users/Cristian/Library/Application Support/fnm:$PATH"
#eval "`fnm env`"
eval "$(fnm env --use-on-cd)"

#test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/Cristian/projects/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/Cristian/projects/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/Cristian/projects/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/Cristian/projects/google-cloud-sdk/completion.zsh.inc'; fi

alias save-branch='git rev-parse --abbrev-ref HEAD | pbcopy && echo "Branch actual copiada al portapapeles: $(pbpaste)"'


alias gco='sh /Users/Cristian/.config/nvim/extra/smart-commit.sh'
alias gb='sh /Users/Cristian/.config/nvim/extra/smart-branch.sh'
source '/Users/Cristian/.config/nvim/extra/xp.zsh'
alias gpu='git push'
alias gck='git checkout'

alias actions='gh run watch'

export PATH="$HOME/.local/bin:$PATH"

last-commit() {
    git log --oneline -1
    local ID=$(git rev-parse --short HEAD)
    echo
    echo "ID: $ID"
    echo -n $ID | pbcopy
}
alias last-commit='last-commit'

ga() {
  local repoRoot
  local file
  repoRoot="$(git rev-parse --show-toplevel 2>/dev/null)" || return 1
  file=$(
    {
      git -C "$repoRoot" diff --cached --name-only
      git -C "$repoRoot" diff --name-only
    } | sed -n "${1}p"
  )

  [ -n "$file" ] && git -C "$repoRoot" add "$file"
  gs
}

gu() {
  local repoRoot
  local file
  repoRoot="$(git rev-parse --show-toplevel 2>/dev/null)" || return 1
  file=$(
    {
      git -C "$repoRoot" diff --cached --name-only
      git -C "$repoRoot" diff --name-only
    } | sed -n "${1}p"
  )

  [ -n "$file" ] && git -C "$repoRoot" restore --staged "$file"
  gs
}


gs() {
  local reset green red
  reset=$(tput sgr0)
  green=$(tput setaf 2)
  red=$(tput setaf 1)

  echo "On branch $(git branch --show-current)"
  echo

  _gs_label() {
    case "$1" in
      M)  echo "modified:" ;;
      D)  echo "deleted:" ;;
      A)  echo "new file:" ;;
      R*) echo "renamed:" ;;
      *)  echo "$1:" ;;
    esac
  }

  local n=1
  local staged unstaged

  staged=$(git diff --cached --name-status)
  unstaged=$(git diff --name-status)

  if [[ -n "$staged" ]]; then
    echo "Changes to be committed:"
    while IFS=$'\t' read -r gst file; do
      printf "   %2d)    ${green}%-12s %s${reset}\n" "$n" "$(_gs_label "$gst")" "$file"
      (( n++ ))
    done < <(echo "$staged")
    echo
  fi

  if [[ -n "$unstaged" ]]; then
    echo "Changes not staged for commit:"
    while IFS=$'\t' read -r gst file; do
      printf "   %2d)    ${red}%-12s %s${reset}\n" "$n" "$(_gs_label "$gst")" "$file"
      (( n++ ))
    done < <(echo "$unstaged")
  fi
}


cwt() {
  local dir
  dir=$(git worktree list | fzf | awk '{print $1}')
  [[ -n "$dir" ]] && cursor "$dir"
}

# Added by the Postman CLI installer
export PATH='/Users/Cristian/.local/bin':"$PATH"


autoload -Uz add-zsh-hook

update_iterm_path() {
    printf '\033]1337;SetUserVar=shortPath=%s\007' \
        "$(print -rn -- "${(%):-%2~}" | base64)"
}

add-zsh-hook precmd update_iterm_path
