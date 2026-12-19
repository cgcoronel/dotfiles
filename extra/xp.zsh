# Cargar con source desde la terminal o desde ~/.zshrc.
xp() {
  emulate -L zsh
  local root="${XEPELIN_ROOT:-$HOME/projects/xepelin}"
  local repo child name shown row
  local -a pending choices

  if ! command -v fzf >/dev/null; then
    print -u2 'xp necesita fzf.'
    return 1
  fi
  if [[ ! -d "$root" ]]; then
    print -ru2 -- "No existe la carpeta de proyectos: $root"
    return 1
  fi
  root=${root:A}

  pending=("$root")
  while (( ${#pending} )); do
    repo=$pending[-1]
    pending[-1]=()

    if [[ -d "$repo/.git" || -f "$repo/.git" ]]; then
      # fzf recibe campos separados por tab, uno por línea.
      if [[ "$repo" != *$'\t'* && "$repo" != *$'\n'* ]]; then
        name=${repo:t}
        # Worktrees de Claude: mostrar "repo ⎇ worktree".
        [[ "$repo" == */.claude/worktrees/* ]] && name="${repo:h:h:h:t} ⎇ ${repo:t}"
        shown=${repo/#"$HOME"/\~}
        printf -v row '%s\t%-38s  %s' "$repo" "$name" "$shown"
        choices+=("$row")
      fi
      # Los repos se muestran como unidades. No recorrer su código,
      # salvo sus worktrees de Claude (carpeta oculta .claude/worktrees).
      if [[ "$repo" != "$root" ]]; then
        pending+=("$repo"/.claude/worktrees/*(N/))
        continue
      fi
    fi

    for child in "$repo"/*(N/); do
      case ${child:t} in
        node_modules) continue ;;
      esac
      pending+=("$child")
    done
  done

  if (( ! ${#choices} )); then
    print -ru2 -- "No encontré repositorios Git en $root"
    return 1
  fi

  row=$(printf '%s\n' "${(@o)choices}" | FZF_DEFAULT_OPTS= FZF_DEFAULT_OPTS_FILE= command fzf \
    --height=70% --layout=reverse --border=rounded \
    --border-label=' Github Projects ' --prompt=' › ' \
    --header='↑↓ elegir   Enter abrir   Esc cancelar' \
    --delimiter=$'\t' --with-nth=2.. --no-multi \
    --pointer='▸' --color='bg+:#292d38,fg+:#ffd6cc,hl:#ff9e89,hl+:#ff9e89,border:#536273,pointer:#ff826e,prompt:#ff826e,info:#a2afc0' \
    --query="$*") || return 0

  repo=${row%%$'\t'*}
  builtin cd -- "$repo" && print -r -- "$PWD"
}

