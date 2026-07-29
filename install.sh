#!/bin/sh
if ! command -v curl >/dev/null 2>&1; then
    echo "Error: curl no está instalado." >&2
    echo "Instálalo e intenta nuevamente." >&2
    exit 1
fi

echo "INSTALL VSCODE"
VS_CODE=https://vscode.download.prss.microsoft.com/dbazure/download/stable/1b6a188127eeaf9194f945eb6eb89a657e93c54c/code-stable-x64-1784734420.tar.gz
FILE=VSCode-linux-x64
rm -rf $FILE $FILE.tar.gz
curl -o $FILE.tar.gz $VS_CODE
tar -xvf $FILE.tar.gz
rm -rf $HOME/code
mkdir -p $HOME/code
mv $FILE/* $HOME/code/
rm -rf $FILE $FILE.tar.gz

if ! grep -q 'export PATH="$HOME/code/bin:$PATH"' "$HOME/.bashrc"; then
    echo '' >> "$HOME/.bashrc"
    echo '# VS Code' >> "$HOME/.bashrc"
    echo 'export PATH="$HOME/code/bin:$PATH"' >> "$HOME/.bashrc"
fi

echo "CREATE ICON"
mkdir -p "$HOME/.local/share/applications"
cp code.desktop.template code.desktop
sed -i "s|\$HOME|$HOME|g" code.desktop
mv code.desktop "$HOME/.local/share/applications/"

echo "PERMISSION ICON"
chmod +x "$HOME/.local/share/applications/code.desktop"

echo "UPDATE DESKTOP ICON"
update-desktop-database "$HOME/.local/share/applications/"
