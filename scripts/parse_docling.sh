#!/bin/bash
# Script para processar PDFs usando Docling

set -e

INPUT_DIR="$HOME/pdf-to-llm-pipeline/input"
OUTPUT_DIR="$HOME/pdf-to-llm-pipeline/output/docling"

# Verificar se Docling está instalado
if ! command -v docling &> /dev/null; then
    echo "❌ Docling não encontrado. Instale com:"
    echo "pip install docling"
    exit 1
fi

# Criar diretório de saída
mkdir -p "$OUTPUT_DIR"

# Processar cada PDF no diretório de input
for pdf in "$INPUT_DIR"/*.pdf; do
    if [ -f "$pdf" ]; then
        filename=$(basename "$pdf" .pdf)
        echo "📄 Processando: $filename"

        # Criar diretório específico para o PDF
        pdf_output_dir="$OUTPUT_DIR/$filename"
        mkdir -p "$pdf_output_dir"

        # Executar Docling
        docling "$pdf" \
            --output "$pdf_output_dir/output.md" \
            --image-export-path "$pdf_output_dir/images" \
            --export-type markdown

        echo "✅ Concluído: $filename"
    fi
done

echo "🎉 Processamento finalizado!"
