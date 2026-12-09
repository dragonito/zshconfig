# Shell-Optionen

# Verzeichnis ohne cd betreten: "..", "../..", "src/Controller"
setopt AUTO_CD

# History
HISTFILE=${HISTFILE:-$HOME/.zsh_history}
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY       # Zeitstempel + Dauer speichern
setopt INC_APPEND_HISTORY     # sofort schreiben, nicht erst beim Beenden
setopt HIST_IGNORE_ALL_DUPS   # ältere Duplikate entfernen
setopt HIST_IGNORE_SPACE      # Befehle mit führendem Leerzeichen nicht speichern (z.B. Secrets)
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY            # !!/!$ erst anzeigen statt direkt ausführen
