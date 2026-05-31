#!/bin/bash

# Ruta automática al archivo de texto (funciona si están en la misma carpeta)
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FILE="$DIR/batman.txt"

# Códigos de color ANSI (Amarillo para Batman queda genial)
YELLOW='\033[1;33m'
NC='\033[0m' # Sin Color / Reset

if [ -f "$FILE" ]; then
    echo -e "${YELLOW}"
    cat "$FILE"
    echo -e "${NC}"
else
    echo "Error: No se encontró el logo de Batman en $FILE"
fi
