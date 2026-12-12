#!/bin/bash

# Recebe o tipo (item ou npc) e o nome
TYPE="$1"
TITLE="$2"

if [ -z "$TYPE" ] || [ -z "$TITLE" ]; then
    echo "Erro: Uso correto -> ./criar_carta.sh <item|npc> <Nome da Carta>"
    exit 1
fi

# Sanitiza o nome: tira acentos, troca espaços por underline e deixa minúsculo
SANITIZED=$(echo "$TITLE" | iconv -f utf-8 -t ascii//TRANSLIT | sed -e 's/[^a-zA-Z0-9]\+/_/g' -e 's/^_//' -e 's/_$//' | tr '[:upper:]' '[:lower:]')

# Define os caminhos baseados no tipo
TARGET_DIR="documentos/${TYPE}s/$SANITIZED" # Vai para documentos/itens ou documentos/npcs
TEMPLATE_FILE="templates/template_${TYPE}.tex"
OUTPUT_FILE="$TARGET_DIR/$SANITIZED.tex"

# Cria a pasta
mkdir -p "$TARGET_DIR"

# Verifica se o arquivo já existe para não sobrescrever
if [ -f "$OUTPUT_FILE" ]; then
    echo "⚠️ O arquivo $OUTPUT_FILE já existe. Operação cancelada."
    exit 1
fi

# Lê o template, substitui as variáveis e salva na nova pasta
sed -e "s/__TITLE__/$TITLE/g" "$TEMPLATE_FILE" > "$OUTPUT_FILE"

echo "$TYPE '$TITLE' criado com sucesso!"
echo "Pasta: $TARGET_DIR"
echo "Arquivo: $OUTPUT_FILE"