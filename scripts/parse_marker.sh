#!/bin/bash
# Script para processar PDFs usando Marker

set -e

INPUT_DIR="$HOME/pdf-to-llm-pipeline/input"
OUTPUT_DIR="$HOME/pdf-to-llm-pipeline/output/marker"

# Verificar se Marker está instalado
if ! command -v marker &> /dev/null; then
    echo "❌ Marker não encontrado. Instale com:"
    echo "pip install marker-pdf"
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

        # Executar Marker
        marker_single "$pdf" \
            "$pdf_output_dir" \
            --output_format markdown \
            --max_pages None

        echo "✅ Concluído: $filename"
    fi
done

echo "🎉 Processamento finalizado!"
