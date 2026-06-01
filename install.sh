#!/bin/bash


INSTALL_DIR="$HOME/.batbanner"

mkdir -p "$INSTALL_DIR"
cp batman.txt "$INSTALL_DIR/"
cp batbanner.sh "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/batbanner.sh"

if [ -n "$ZSH_VERSION" ] || [ -f "$HOME/.zshrc" ]; then
    CONF_FILE="$HOME/.zshrc"
else
    CONF_FILE="$HOME/.bashrc"
fi

if ! grep -q ".batbanner/batbanner.sh" "$CONF_FILE"; then
    echo "" >> "$CONF_FILE"
    echo "# BatBanner Logo" >> "$CONF_FILE"
    echo "$INSTALL_DIR/batbanner.sh" >> "$CONF_FILE"
    echo "¡Instalación completada con éxito! Reinicia tu terminal."
else
    echo "BatBanner ya estaba instalado."
fi
