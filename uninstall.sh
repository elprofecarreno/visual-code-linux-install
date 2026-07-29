#!/bin/sh

echo "UNINSTALL VSCODE"

if [ -d "$HOME/code" ]; then
    rm -rf "$HOME/code"
    echo "Removed $HOME/code"
fi

if [ -f "$HOME/.local/share/applications/code.desktop" ]; then
    rm -f "$HOME/.local/share/applications/code.desktop"
    echo "Removed desktop launcher"
fi

if [ -f "$HOME/.bashrc" ]; then
    tmp_file=$(mktemp)
    sed '/^# VS Code$/d;/^export PATH="\$HOME\/code\/bin:\$PATH"$/d' "$HOME/.bashrc" > "$tmp_file"
    mv "$tmp_file" "$HOME/.bashrc"
    echo "Cleaned PATH entry from .bashrc"
fi

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$HOME/.local/share/applications/"
fi

echo "Uninstall finished"