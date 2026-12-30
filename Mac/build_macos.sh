#!/bin/bash
# Script de Build do AI Code Assistant para macOS (Intel / Apple Silicon)
# Versao: v0.4.11-rev1.2.17-s64 | homologacao (evolucao futura para .app / instalador)

VERSION="0.4.11"
REV="1.2.17-s64"
BUILD_DATE="271226"
APP_NAME="AI_Code_Assistant"
OUTPUT_DIR="Mac/build_macos_v${VERSION}-rev${REV}"

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}===============================================================${NC}"
echo -e "${BLUE}   AI Code Assistant - Build para macOS (Intel/Apple Silicon)${NC}"
echo -e "${BLUE}   Versao: v${VERSION}-rev${REV}-${BUILD_DATE} | homologacao${NC}"
echo -e "${BLUE}   Saida: ${OUTPUT_DIR}${NC}"
echo -e "${BLUE}   Developer: @S.V.S - Try Technology${NC}"
echo -e "${BLUE}===============================================================${NC}"
echo ""

# Ir para a raiz do projeto
cd "$(dirname "$0")/.." || exit 1
ROOT_DIR="$(pwd)"
echo "Diretorio raiz: $ROOT_DIR"

echo -e "${YELLOW}[1/7] Verificando Python 3 funcional no macOS...${NC}"
PYTHON_SYS=""
for candidate in \
    "$HOME/.local/bin/python3.11" \
    "$HOME/.local/bin/python3.12" \
    "$HOME/.local/bin/python3" \
    "/opt/homebrew/bin/python3" \
    "/usr/local/bin/python3" \
    "/Library/Frameworks/Python.framework/Versions/Current/bin/python3" \
    "$(command -v python3 2>/dev/null)"; do
    if [ -n "$candidate" ] && [ -x "$candidate" ]; then
        if "$candidate" -c "import sys; assert sys.version_info >= (3, 9)" >/dev/null 2>&1; then
            PYTHON_SYS="$candidate"
            break
        fi
    fi
done

if [ -z "$PYTHON_SYS" ]; then
    echo -e "${RED}[ERRO] Python 3.9+ funcional nao encontrado.${NC}"
    echo -e "${RED}Instale via python.org ou Homebrew: brew install python@3.11${NC}"
    exit 1
fi
"$PYTHON_SYS" --version

echo -e "${YELLOW}[2/7] Preparando ambiente virtual nativo (.venv_mac)...${NC}"
if [ ! -x "$ROOT_DIR/.venv_mac/bin/python" ]; then
    "$PYTHON_SYS" -m venv "$ROOT_DIR/.venv_mac" || exit 1
fi
VENV_PY="$ROOT_DIR/.venv_mac/bin/python"

"$VENV_PY" -m pip install --upgrade pip --quiet
"$VENV_PY" -m pip install PyQt6 requests pyyaml pygments pyinstaller --quiet

# Verificacao explicita de dependencias criticas
"$VENV_PY" -c "import PyQt6, requests; print('[OK] PyQt6 e requests verificados')"
if [ $? -ne 0 ]; then
    echo -e "${RED}[ERRO CRITICO] PyQt6 ou requests nao encontrados em .venv_mac!${NC}"
    exit 1
fi

echo -e "${YELLOW}[3/7] Limpando build macOS anterior em ${OUTPUT_DIR}...${NC}"
rm -rf "$OUTPUT_DIR" "build/macos_temp"
mkdir -p "build/macos_temp" "$OUTPUT_DIR"

echo -e "${YELLOW}[4/7] Montando argumentos PyInstaller (--onedir .app, menor RAM)...${NC}"
ICON_ARG=()
if [ -f "assets/icon.icns" ]; then
    ICON_ARG=(--icon="assets/icon.icns")
fi

echo -e "${BLUE}===============================================================${NC}"
echo -e "${YELLOW}[5/7] Executando PyInstaller (modo .app onedir)...${NC}"
echo -e "${BLUE}===============================================================${NC}"

# No macOS: --onedir gera .app rapido para abrir e com menor uso de RAM/temp
# (nao inclui SDKs pesados como openai/anthropic/tiktoken na versao leve).
"$VENV_PY" -m PyInstaller \
    --name="${APP_NAME}_v${VERSION}" \
    --windowed \
    --onedir \
    --noconfirm \
    --distpath="$OUTPUT_DIR" \
    --workpath="build/macos_temp" \
    --specpath="build/macos_temp" \
    "${ICON_ARG[@]}" \
    --add-data "config:config" \
    --add-data "docs:docs" \
    --add-data "models:models" \
    --add-data "templates-modelos:templates-modelos" \
    --hidden-import=PyQt6 \
    --hidden-import=PyQt6.QtWidgets \
    --hidden-import=PyQt6.QtCore \
    --hidden-import=PyQt6.QtGui \
    --hidden-import=PyQt6.sip \
    --hidden-import=yaml \
    --hidden-import=pygments \
    --hidden-import=pygments.lexers \
    --hidden-import=pygments.formatters \
    --hidden-import=requests \
    --hidden-import=requests.adapters \
    --hidden-import=requests.models \
    --hidden-import=urllib3 \
    --hidden-import=charset_normalizer \
    --hidden-import=certifi \
    --hidden-import=idna \
    --hidden-import=src.core \
    --hidden-import=src.core.platform_utils \
    --hidden-import=src.core.richie_ai \
    --hidden-import=src.core.ai_manager \
    --hidden-import=src.core.custom_ai_manager \
    --hidden-import=src.core.training_manager \
    --hidden-import=src.core.token_optimizer \
    --hidden-import=src.core.response_cache \
    --hidden-import=src.core.project_manager \
    --hidden-import=src.gui \
    --hidden-import=src.gui.main_window \
    --hidden-import=src.gui.dialogs \
    --hidden-import=src.gui.dialogs.create_ai_dialog \
    --hidden-import=src.gui.dialogs.training_dialog \
    --hidden-import=src.gui.dialogs.settings_window \
    --hidden-import=src.gui.dialogs.extension_store_sidebar \
    --hidden-import=src.gui.dialogs.extension_store_view \
    --hidden-import=src.providers \
    --exclude-module=openai \
    --exclude-module=anthropic \
    --exclude-module=tiktoken \
    src/main.py

echo ""

APP_BUNDLE="$OUTPUT_DIR/${APP_NAME}_v${VERSION}.app"
if [ -d "$APP_BUNDLE" ]; then
    echo -e "${GREEN}===============================================================${NC}"
    echo -e "${GREEN}[6/7] BUILD MACOS CONCLUIDO COM SUCESSO!${NC}"
    echo -e "${GREEN}===============================================================${NC}"

    echo -e "${YELLOW}[7/7] Copiando recursos externos para ${OUTPUT_DIR}...${NC}"
    [ -d "config" ] && cp -r config "$OUTPUT_DIR/"
    [ -d "docs" ] && cp -r docs "$OUTPUT_DIR/"
    [ -d "models" ] && cp -r models "$OUTPUT_DIR/"
    [ -f "README.md" ] && cp README.md "$OUTPUT_DIR/"
    [ -f ".env.example" ] && cp .env.example "$OUTPUT_DIR/"
    mkdir -p "$OUTPUT_DIR/templates-modelos"

    echo "v${VERSION}-rev${REV}-${BUILD_DATE} | homologacao | MACOS" > "$OUTPUT_DIR/VERSION.txt"

    echo -e "${GREEN}Para abrir: open \"$APP_BUNDLE\"${NC}"
    echo "Observacao: Para distribuicao futura, assinar com 'codesign' e empacotar em .dmg."
else
    echo -e "${RED}[ERRO] A compilacao falhou.${NC}"
    exit 1
fi
