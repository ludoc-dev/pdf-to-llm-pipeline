# PDF to LLM Pipeline

Sistema para processamento de PDFs ricos em imagens e layout para ingestão por LLMs.

## 🎯 Objetivo

Entregar PDFs ricos em imagens e layout para LLMs, garantindo a retenção integral de recursos visuais através de duas metodologias:

1. **Ingestão Multimodal Direta** - APIs Nativas (Gemini, Claude)
2. **Parsing Local** - Pipelines SOTA (Docling, Marker)

## 🏗️ Arquitetura

### 1. Ingestão Multimodal Direta (APIs Nativas)

LLMs multimodais processam PDFs como matriz de pixels e texto renderizado espacialmente.

**Mecanismo:** A API do provedor rasteriza cada página do PDF

**Vantagens:**
- Manutenção absoluta da topologia da página
- Gráficos e diagramas interpretados corretamente
- Proximidade texto-imagem preservada

**Limitações:**
- Operação "caixa-preta"
- Dependência de nuvem
- Limites estritos de taxa
- Custo elevado (tokens visuais massivos)

### 2. Conversão via Pipeline Local (Recomendado)

Dissociar o parsing do PDF da inferência do LLM usando Vision-Language Models locais.

**Ferramentas:**

- **Docling (IBM):** Segmentação de layout otimizada, exportação Markdown/JSON, extração de imagens e tabelas complexas (0.21-0.49s/página em GPU)

- **Marker:** Precisão em extração matemática e técnica. Isola blocos de código, formata equações em LaTeX ($$...$$), salva imagens localmente com tags de referência

- **MinerU:** Fidelidade estrutural massiva. Especializado em reconstrução de hierarquia de cabeçalhos e controle estrito sobre exportação de imagens/legendas

## 📊 Comparativo

| Métrica | APIs Multimodais | Pipelines Locais |
|---------|-----------------|------------------|
| **Custo** | Alto/recorrente (tokens visuais) | Zero (one-off local) |
| **Latência** | Overhead constante | Pico na pré-conversão |
| **Isolamento** | Envio para terceiros | 100% local |
| **Interpretabilidade** | Processo opaco | Controle cirúrgico |
| **Portabilidade** | Restrito à sessão | Serializável (Vector DBs) |

## 🚀 Instalação

```bash
# Clonar repositório
git clone <repo-url>
cd pdf-to-llm-pipeline

# Instalar dependências
./scripts/install.sh
```

## 📂 Estrutura

```
pdf-to-llm-pipeline/
├── input/              # PDFs originais
├── output/
│   ├── docling/       # Saída do Docling
│   └── marker/        # Saída do Marker
├── scripts/           # Scripts de processamento
└── README.md
```

## 💡 Uso

### 1. Adicionar PDFs

```bash
cp seu-pdf.pdf ~/pdf-to-llm-pipeline/input/
```

### 2. Processar (escolha um)

```bash
# Opção A: Docling (recomendado para layout complexo)
~/pdf-to-llm-pipeline/scripts/parse_docling.sh

# Opção B: Marker (recomendado para matemática/LaTeX)
~/pdf-to-llm-pipeline/scripts/parse_marker.sh
```

### 3. Resultado

```
output/
├── docling/
│   └── nome-pdf/
│       ├── output.md          # Markdown estruturado
│       └── images/            # Imagens extraídas
└── marker/
    └── nome-pdf/
        ├── nome-pdf.md        # Markdown com LaTeX
        └── images/            # Imagens isoladas
```

## 🔄 Fluxo Recomendado

1. **Pré-processar** PDF via Docling ou Marker
2. **Capturar** `output.md` + pasta `/images`
3. **Alimentar** LLM com Markdown leve
4. **Roteamento dinâmico** de imagens apenas quando necessário

## 🛠️ Scripts

- `install.sh` - Instala todas as dependências
- `parse_docling.sh` - Processa PDFs com Docling
- `parse_marker.sh` - Processa PDFs com Marker

## 📝 Exemplo de Saída

```markdown
# Computação Gráfica

## 1. Introdução

O pipeline gráfico consiste em várias etapas:

![Diagrama do pipeline](images/pipeline.png)

## 2. Transformações

A matriz de transformação é dada por:

$$
T = \begin{bmatrix}
\cos\theta & -\sin\theta & 0 \\
\sin\theta & \cos\theta & 0 \\
0 & 0 & 1
\end{bmatrix}
$$
```

## 📚 Casos de Uso

- Documentação técnica com diagramas (AutoCAD, engenharia)
- Artigos científicos com equações LaTeX
- Manuais com gráficos e tabelas complexas
- Material educacional rico em ilustrações

## 🤝 Contribuições

Contribuições são bem-vindas! Sinta-se à vontade para:

1. Fazer fork do projeto
2. Criar uma branch para sua feature
3. Commit suas mudanças
4. Push para a branch
5. Abrir um Pull Request

## 📄 Licença

MIT License - veja o arquivo LICENSE para detalhes

## 🙋 Suporte

Para questões e sugestões, por favor abra uma issue no repositório.

---

**Nota:** Este sistema foi projetado para processamento offline e isolado de dados, ideal para ambientes corporativos com restrições de segurança.
