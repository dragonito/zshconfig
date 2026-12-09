### Dateien & Navigation

# 🎨 LS Replacement mit eza
if command -v eza >/dev/null 2>&1; then
  ## ls via eza, Ordner zuerst
  alias ls='eza --group-directories-first --color=auto'
  ## Lange Liste inkl. versteckter Dateien
  alias ll='eza -lah --group-directories-first --color=auto'
  ## Lange Liste mit Icons und Git-Status
  alias l='eza -la --icons --git --group-directories-first --color=auto'
else
  alias ll='ls -lah'
  alias l='ls -la'
fi

## Datei/Text in ItsyPad öffnen
alias pad='open -a "ItsyPad"'
## Datei in ItsyPad öffnen (wie pad)
alias edit='pad'

### Dev Shortcuts

## vim startet Veil
alias vim='veil'

## Ein Verzeichnis hoch
alias ..='command cd ..'

### Second Brain

# Path to the Second Brain: Google Drive on the Mac, ~/second-brain elsewhere
if [[ -d "$HOME/Library/CloudStorage/GoogleDrive-robin@rwillig.de/Meine Ablage/Second Brain" ]]; then
  typeset -g SECOND_BRAIN="$HOME/Library/CloudStorage/GoogleDrive-robin@rwillig.de/Meine Ablage/Second Brain"
else
  typeset -g SECOND_BRAIN="$HOME/second-brain"
fi

## Claude im aktuellen Ordner mit Second Brain starten (Argumente gehen an claude): sb [frage]
sb() {
  if [[ ! -d "$SECOND_BRAIN" ]]; then
    print -u2 "Second Brain nicht gefunden: $SECOND_BRAIN (läuft Google Drive?)"
    return 1
  fi
  # Work in the current directory; add the Second Brain and load its CLAUDE.md/AGENTS.md
  CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD=1 claude --add-dir "$SECOND_BRAIN" "$@"
}
