#!/bin/bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

CONFIGS=(hypr noctalia kitty fastfetch)

mkdir -p "$BACKUP_DIR"

for dir in "${CONFIGS[@]}"; do
  target="$CONFIG_DIR/$dir"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "$BACKUP_DIR/"
  fi
  ln -sfn "$DOTFILES_DIR/$dir" "$target"
done

if [ -e "$HOME/scripts" ] && [ ! -L "$HOME/scripts" ]; then
  mv "$HOME/scripts" "$BACKUP_DIR/"
fi
ln -sfn "$DOTFILES_DIR/scripts" "$HOME/scripts"

chmod +x "$DOTFILES_DIR/scripts"/*.sh "$DOTFILES_DIR/scripts"/*.py 2>/dev/null

echo "==> Done. Backups saved at: $BACKUP_DIR"
echo "==> Run: sudo usermod -aG input \$USER (then reboot) for infinite desktop."
