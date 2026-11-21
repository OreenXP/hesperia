#!/usr/bin/env bash
# Link Hesperia into the Quickshell config directory so `qs -c hesperia` works.
set -euo pipefail

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
config_root="${XDG_CONFIG_HOME:-$HOME/.config}/quickshell"
dest="$config_root/hesperia"

if [[ -e "$config_root/shell.qml" ]]; then
  echo "Aviso: existe $config_root/shell.qml."
  echo "Quickshell usará esa configuración 'default' e ignorará los subdirectorios."
  echo "Renómbrala o bórrala si quieres usar Hesperia con 'qs -c hesperia'."
  exit 1
fi

mkdir -p "$config_root"
ln -sfn "$src" "$dest"

echo "Hesperia enlazado en $dest"
echo
echo "Arranca la shell con:"
echo "  qs -c hesperia -d"
echo
echo "Y añade a Hyprland:"
echo "  exec-once = qs -c hesperia -d"
echo "  bind = SUPER, Space, exec, qs ipc call launcher toggle"
