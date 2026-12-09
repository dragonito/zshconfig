#!/usr/bin/env bash
# bootstrap.sh – richtet einen (neuen) Mac mit dieser Config ein.
#
#   git clone https://github.com/dragonito/zshconfig.git ~/zshconfig && ~/zshconfig/bootstrap.sh
#
# Idempotent: kann beliebig oft laufen.
# Löscht und deinstalliert NICHTS:
#   - Homebrew-Pakete werden nur installiert (brew bundle install --no-upgrade, nie cleanup)
#   - vorhandene ~/.zshrc / ~/.zshrc.d werden nach *.backup-<datum> verschoben
#   - Git-Einstellungen werden nur gesetzt, wenn sie noch nicht existieren
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd -P)"
TS="$(date +%Y%m%d-%H%M%S)"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m  %s\n' "$*"; }

# --- 1. Homebrew ---------------------------------------------------------
if ! command -v brew >/dev/null 2>&1 && [ ! -x /opt/homebrew/bin/brew ]; then
  info "Homebrew installieren"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
BREW="$(command -v brew || echo /opt/homebrew/bin/brew)"
eval "$("$BREW" shellenv)"

# --- 2. Pakete (nur installieren) ----------------------------------------
info "Pakete aus dem Brewfile installieren (fehlende werden ergänzt, nichts wird entfernt)"
if ! brew bundle install --no-upgrade --file="$REPO/Brewfile"; then
  warn "Einzelne Pakete sind fehlgeschlagen (siehe oben) – der Rest ist installiert."
fi

# --- 3. Symlinks ---------------------------------------------------------
link() { # link <ziel> <linkpfad>
  local target="$1" path="$2"
  if [ -L "$path" ] && [ "$path" -ef "$target" ]; then
    info "$path zeigt bereits auf $target"
    return
  fi
  if [ -e "$path" ] || [ -L "$path" ]; then
    mv "$path" "$path.backup-$TS"
    warn "$path existierte – gesichert als $path.backup-$TS"
  fi
  ln -s "$target" "$path"
  info "$path → $target"
}
link "$REPO/zshrc" "$HOME/.zshrc"
link "$REPO"       "$HOME/.zshrc.d"

# --- 4. Git-Defaults (nur wenn nicht gesetzt) ----------------------------
gitset() {
  if git config --global --get "$1" >/dev/null 2>&1; then
    info "git $1 bereits gesetzt ($(git config --global --get "$1")) – unverändert"
  else
    git config --global "$1" "$2"
    info "git $1 = $2"
  fi
}
gitset fetch.prune true
if command -v delta >/dev/null 2>&1; then
  gitset core.pager delta
  gitset interactive.diffFilter "delta --color-only"
  gitset delta.navigate true
  gitset delta.line-numbers true
  gitset merge.conflictStyle zdiff3
fi

# --- 5. Kleinkram --------------------------------------------------------
command -v tldr >/dev/null 2>&1 && { tldr --update >/dev/null 2>&1 || true; }
mkdir -p "$HOME/.cache/zsh"

info "Fertig. Neue Shell starten mit: exec zsh   – danach: zhelp / zcheat"
