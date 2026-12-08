#!/usr/bin/env bash
# install.sh — symlink dotfiles into $HOME, backing up anything in the way.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
FILES=(.bashrc .vimrc)

mkdir -p "$BACKUP_DIR" "$HOME/.vim/undodir"

for file in "${FILES[@]}"; do
    src="$DOTFILES_DIR/$file"
    dst="$HOME/$file"

    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        echo "Backing up existing $dst"
        mv "$dst" "$BACKUP_DIR/"
    fi

    ln -sfn "$src" "$dst"
    echo "Linked $dst -> $src"
done

echo
echo "Done. Restart your shell or run: source ~/.bashrc"
