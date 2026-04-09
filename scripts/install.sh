#!/bin/bash
# Script de instalação das dependências

echo "🔧 Instalando dependências para PDF to LLM Pipeline..."

# Verificar Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 não encontrado. Instale primeiro."
    exit 1
fi

# Instalar Docling
echo "📦 Instalando Docling..."
pip install docling

# Instalar Marker
echo "📦 Instalando Marker..."
pip install marker-pdf

# Instalar dependências opcionais
echo "📦 Instalando dependências opcionais..."
pip install pillow PyYAML

echo "✅ Instalação concluída!"
echo ""
echo "📋 Próximos passos:"
echo "1. Coloque seus PDFs em: ~/pdf-to-llm-pipeline/input/"
echo "2. Execute: ~/pdf-to-llm-pipeline/scripts/parse_docling.sh"
echo "   ou: ~/pdf-to-llm-pipeline/scripts/parse_marker.sh"
