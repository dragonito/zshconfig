# Homebrew completions
if [[ -d /opt/homebrew/share/zsh/site-functions ]]; then
  fpath=(${fpath:#/opt/homebrew/share/zsh/site-functions})
  fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
fi

# compinit: Sicherheits-/Aktualitätscheck nur 1x pro Tag, sonst gecachten Dump nutzen (-C)
autoload -Uz compinit
mkdir -p ~/.cache/zsh
() {
  local dump=~/.cache/zsh/zcompdump
  local -a stale=($dump(N.mh+24))
  if [[ ! -e $dump ]] || (( $#stale )); then
    compinit -d $dump
  else
    compinit -C -d $dump
  fi
}
