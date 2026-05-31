#!/bin/bash

echo "Instalando BatBanner..."
INSTALL_DIR="$HOME/.batbanner"

# Crear carpeta oculta en el HOME del usuario y copiar archivos
mkdir -p "$INSTALL_DIR"
cp batman.txt "$INSTALL_DIR/"
cp batbanner.sh "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/batbanner.sh"

# Detectar la terminal (Zsh o Bash) y agregar el comando al archivo correcto
if [ -n "$ZSH_VERSION" ] || [ -f "$HOME/.zshrc" ]; then
    CONF_FILE="$HOME/.zshrc"
else
    CONF_FILE="$HOME/.bashrc"
fi

# Evitar duplicados si ya está instalado
if ! grep -q ".batbanner/batbanner.sh" "$CONF_FILE"; then
    echo "" >> "$CONF_FILE"
    echo "# BatBanner Logo" >> "$CONF_FILE"
    echo "$INSTALL_DIR/batbanner.sh" >> "$CONF_FILE"
    echo "¡Instalación completada con éxito! Reinicia tu terminal."
else
    echo "BatBanner ya estaba instalado."
fi
