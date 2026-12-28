#!/bin/bash

#===============================================================
#   AI Code Assistant - Build de Pasta e Instalador para macOS
#   Equivalente macOS de CREATE_INSTALLER.BAT (Windows) e build.sh (Linux)
#   Versao: v0.4.11-rev1.2.17-s64 | homologacao
#   Developer: @S.V.S - Try Technology
#
#   Modos de uso:
#     ./create_installer_mac.sh            -> Gera .app (via Mac/build_macos.sh) + .dmg (ou .zip)
#     ./create_installer_mac.sh --portable -> Gera pasta portavel leve (sem PyInstaller) + .zip
#     ./create_installer_mac.sh --zip-only -> Gera .app + .zip (pula criacao de .dmg)
#===============================================================

set -e

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Variaveis
VERSION="0.4.11"
REV="1.2.17-s64"
BUILD_DATE="271226"
APP_NAME="AI_Code_Assistant"
DISPLAY_NAME="AI Code Assistant"
BUILD_DIR="Mac/build_macos_v${VERSION}-rev${REV}"
INSTALLER_DIR="Mac/installer_macos_v${VERSION}-rev${REV}"
APP_BUNDLE="${BUILD_DIR}/${APP_NAME}_v${VERSION}.app"
DMG_PATH="${INSTALLER_DIR}/${APP_NAME}_v${VERSION}-rev${REV}_macOS.dmg"
ZIP_PATH="${INSTALLER_DIR}/${APP_NAME}_v${VERSION}-rev${REV}_macOS.zip"
PORTABLE_ZIP_PATH="${INSTALLER_DIR}/${APP_NAME}_v${VERSION}-rev${REV}_macOS_portable.zip"
STAGING_DIR="build/macos_dmg_staging"

MODE="app"
FORCE_ZIP=0
for arg in "$@"; do
    case "$arg" in
        --portable) MODE="portable" ;;
        --zip-only) FORCE_ZIP=1 ;;
        -h|--help)
            echo "Uso: ./create_installer_mac.sh [--portable | --zip-only]"
            exit 0
            ;;
        *)
            echo -e "${RED}[ERRO] Opcao desconhecida: $arg${NC}"
            echo "Uso: ./create_installer_mac.sh [--portable | --zip-only]"
            exit 1
            ;;
    esac
done

# Ir para a raiz do projeto
cd "$(dirname "$0")" || exit 1
ROOT_DIR="$(pwd)"

echo -e "${BLUE}===============================================================${NC}"
echo -e "${BLUE}   AI Code Assistant - Pasta e Instalador para macOS${NC}"
echo -e "${BLUE}   Versao: v${VERSION}-rev${REV}-${BUILD_DATE} | homologacao${NC}"
echo -e "${BLUE}   Modo: ${MODE}${NC}"
echo -e "${BLUE}   Developer: @S.V.S - Try Technology${NC}"
echo -e "${BLUE}===============================================================${NC}"
echo

write_instructions() {
    local target_dir="$1"
    local mode_label="$2"
    cat > "${target_dir}/INSTRUCOES_MAC.txt" << EOF
AI Code Assistant - macOS (${mode_label})
Versao: v${VERSION}-rev${REV}-${BUILD_DATE}

COMO EXECUTAR:
  - Modo .app (compilado): abra ${APP_NAME}_v${VERSION}.app
  - Modo portavel (leve): clique duas vezes em Abrir_AI_Code_Assistant.command

Se o macOS exibir aviso de seguranca na primeira abertura:
  Clique com o botao direito no arquivo -> Abrir -> Abrir.

RECURSOS INCLUIDOS:
  - config/            Configuracoes e dados da Richie AI
  - docs/              Documentacao do projeto
  - models/            Modelos personalizados
  - templates-modelos/ Templates de IA
  - VERSION.txt        Identificacao da build e revisao
EOF
}

copy_common_resources() {
    local target_dir="$1"
    if [ -d "config" ]; then
        cp -r config "${target_dir}/"
        echo "   [OK] config/"
    fi
    if [ -d "docs" ]; then
        cp -r docs "${target_dir}/"
        echo "   [OK] docs/"
    fi
    if [ -d "models" ]; then
        cp -r models "${target_dir}/"
        echo "   [OK] models/"
    fi
    if [ -d "templates-modelos" ]; then
        cp -r templates-modelos "${target_dir}/"
    else
        mkdir -p "${target_dir}/templates-modelos"
    fi
    echo "   [OK] templates-modelos/"
    if [ -f "README.md" ]; then
        cp README.md "${target_dir}/"
        echo "   [OK] README.md"
    fi
    if [ -f ".env.example" ]; then
        cp .env.example "${target_dir}/"
        echo "   [OK] .env.example"
    fi
}

mkdir -p "$INSTALLER_DIR"

# ===============================================================
# MODO PORTAVEL LEVE (sem PyInstaller, menor RAM)
# ===============================================================
if [ "$MODE" = "portable" ]; then
    echo -e "${YELLOW}[1/4] Preparando pasta portavel em ${BUILD_DIR}...${NC}"
    rm -rf "$BUILD_DIR"
    mkdir -p "$BUILD_DIR"

    echo -e "${YELLOW}[2/4] Copiando codigo-fonte e executaveis de duplo clique...${NC}"
    cp -r src "$BUILD_DIR/"
    find "$BUILD_DIR/src" -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
    find "$BUILD_DIR/src" -name "*.bak*" -type f -delete 2>/dev/null || true
    cp iniciar_mac.py "$BUILD_DIR/"
    cp Abrir_AI_Code_Assistant.command "$BUILD_DIR/"
    cp requirements.txt "$BUILD_DIR/"
    chmod +x "$BUILD_DIR/iniciar_mac.py" "$BUILD_DIR/Abrir_AI_Code_Assistant.command"
    echo "   [OK] src/ (limpo, sem __pycache__ nem .bak)"
    echo "   [OK] iniciar_mac.py"
    echo "   [OK] Abrir_AI_Code_Assistant.command"

    copy_common_resources "$BUILD_DIR"
    echo "v${VERSION}-rev${REV}-${BUILD_DATE} | homologacao | MACOS_PORTABLE" > "$BUILD_DIR/VERSION.txt"
    echo "   [OK] VERSION.txt"
    write_instructions "$BUILD_DIR" "Portavel Leve"
    echo "   [OK] INSTRUCOES_MAC.txt"
    echo

    echo -e "${YELLOW}[3/4] Compactando pacote ZIP em ${PORTABLE_ZIP_PATH}...${NC}"
    rm -f "$PORTABLE_ZIP_PATH"
    ditto -c -k --sequesterRsrc --keepParent "$BUILD_DIR" "$PORTABLE_ZIP_PATH"
    echo

    if [ -f "$PORTABLE_ZIP_PATH" ]; then
        SIZE=$(du -h "$PORTABLE_ZIP_PATH" | cut -f1)
        echo -e "${GREEN}[4/4] PACOTE PORTAVEL MACOS CONCLUIDO COM SUCESSO!${NC}"
        echo
        echo "Pasta do aplicativo: ${BUILD_DIR}/"
        echo "Pacote distribuicao: ${PORTABLE_ZIP_PATH} (${SIZE})"
        echo
        ls -la "$BUILD_DIR/"
        echo
        echo "Para executar: clique duas vezes em ${BUILD_DIR}/Abrir_AI_Code_Assistant.command"
        echo "Nota: no computador destino, tenha Python 3.9+ e PyQt6/requests/pyyaml/pygments."
    else
        echo -e "${RED}[ERRO] Falha ao criar ZIP portavel.${NC}"
        exit 1
    fi
    exit 0
fi

# ===============================================================
# MODO COMPLETO (.app via Mac/build_macos.sh + .dmg / .zip)
# ===============================================================
echo -e "${YELLOW}[1/5] Verificando build .app em ${APP_BUNDLE}...${NC}"
if [ ! -d "$APP_BUNDLE" ]; then
    echo -e "${YELLOW}[INFO] Build .app nao encontrada. Executando ./Mac/build_macos.sh...${NC}"
    chmod +x "./Mac/build_macos.sh"
    ./Mac/build_macos.sh
fi

if [ ! -d "$APP_BUNDLE" ]; then
    echo -e "${RED}[ERRO] Aplicativo .app nao foi gerado em ${APP_BUNDLE}.${NC}"
    exit 1
fi
echo -e "${GREEN}[OK] Bundle encontrado: ${APP_BUNDLE}${NC}"
echo

echo -e "${YELLOW}[2/5] Garantindo arquivos complementares na pasta de build...${NC}"
if [ ! -d "${BUILD_DIR}/config" ] && [ -d "config" ]; then cp -r config "${BUILD_DIR}/"; fi
if [ ! -d "${BUILD_DIR}/docs" ] && [ -d "docs" ]; then cp -r docs "${BUILD_DIR}/"; fi
if [ ! -d "${BUILD_DIR}/models" ] && [ -d "models" ]; then cp -r models "${BUILD_DIR}/"; fi
if [ ! -d "${BUILD_DIR}/templates-modelos" ]; then mkdir -p "${BUILD_DIR}/templates-modelos"; fi
if [ ! -f "${BUILD_DIR}/README.md" ] && [ -f "README.md" ]; then cp README.md "${BUILD_DIR}/"; fi
if [ ! -f "${BUILD_DIR}/VERSION.txt" ]; then echo "v${VERSION}-rev${REV}-${BUILD_DATE} | homologacao | MACOS" > "${BUILD_DIR}/VERSION.txt"; fi
write_instructions "$BUILD_DIR" "Bundle .app"
echo -e "${GREEN}[OK] Pasta de build pronta: ${BUILD_DIR}/${NC}"
echo

# Criar DMG nativo (a menos que --zip-only)
DMG_OK=0
if [ "$FORCE_ZIP" -eq 0 ] && command -v hdiutil >/dev/null 2>&1; then
    echo -e "${YELLOW}[3/5] Preparando staging para imagem DMG...${NC}"
    rm -rf "$STAGING_DIR" "$DMG_PATH"
    mkdir -p "$STAGING_DIR"
    ditto "$APP_BUNDLE" "${STAGING_DIR}/${APP_NAME}_v${VERSION}.app"
    ln -s /Applications "${STAGING_DIR}/Applications"
    if [ -f "${BUILD_DIR}/INSTRUCOES_MAC.txt" ]; then cp "${BUILD_DIR}/INSTRUCOES_MAC.txt" "${STAGING_DIR}/"; fi
    if [ -f "${BUILD_DIR}/VERSION.txt" ]; then cp "${BUILD_DIR}/VERSION.txt" "${STAGING_DIR}/"; fi
    if [ -f "${BUILD_DIR}/README.md" ]; then cp "${BUILD_DIR}/README.md" "${STAGING_DIR}/"; fi

    echo -e "${YELLOW}[4/5] Gerando instalador DMG via hdiutil...${NC}"
    if hdiutil create -volname "$DISPLAY_NAME" \
        -srcfolder "$STAGING_DIR" \
        -ov -format UDZO \
        "$DMG_PATH"; then
        DMG_OK=1
    else
        echo -e "${YELLOW}[AVISO] Falha ao criar DMG. Usando fallback ZIP...${NC}"
    fi
    rm -rf "$STAGING_DIR"
else
    echo -e "${YELLOW}[3/5] Pulando criacao de DMG (--zip-only ou hdiutil indisponivel)...${NC}"
fi

if [ "$DMG_OK" -eq 1 ] && [ -f "$DMG_PATH" ]; then
    SIZE=$(du -h "$DMG_PATH" | cut -f1)
    echo
    echo -e "${GREEN}[5/5] INSTALADOR DMG MACOS CRIADO COM SUCESSO!${NC}"
    echo
    echo -e "${GREEN}===============================================================${NC}"
    echo "Pasta do aplicativo: ${BUILD_DIR}/"
    echo "Instalador DMG:      ${DMG_PATH} (${SIZE})"
    echo -e "${GREEN}===============================================================${NC}"
    echo
    echo "Para instalar: abra o .dmg e arraste ${APP_NAME}_v${VERSION}.app para Applications."
    echo "Observacao: para distribuicao publica, assine com 'codesign' antes de distribuir."
    exit 0
fi

# Fallback ZIP (preserva symlinks/permissoes do .app via ditto)
echo -e "${YELLOW}[4/5] Criando pacote ZIP alternativo...${NC}"
rm -f "$ZIP_PATH"
ditto -c -k --sequesterRsrc --keepParent "$BUILD_DIR" "$ZIP_PATH"

if [ -f "$ZIP_PATH" ]; then
    SIZE=$(du -h "$ZIP_PATH" | cut -f1)
    echo
    echo -e "${GREEN}[5/5] PACOTE ZIP MACOS CRIADO COM SUCESSO!${NC}"
    echo
    echo -e "${GREEN}===============================================================${NC}"
    echo "Pasta do aplicativo: ${BUILD_DIR}/"
    echo "Pacote ZIP:          ${ZIP_PATH} (${SIZE})"
    echo -e "${GREEN}===============================================================${NC}"
else
    echo -e "${RED}[ERRO] Falha ao criar pacote ZIP.${NC}"
    exit 1
fi
