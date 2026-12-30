#!/bin/bash
# ===============================================================
# AI Code Assistant - Launcher de Duplo Clique para macOS
# Versao: v0.4.11-rev1.2.17-s64 | Modo Teste Leve (baixa RAM)
# ===============================================================

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT_DIR" || exit 1

echo "==============================================================="
echo "  AI Code Assistant - macOS (Modo Teste Leve)"
echo "  Versao: v0.4.11-rev1.2.17-s64"
echo "==============================================================="
echo ""

# Localiza um interpretador Python 3 funcional no macOS
# (ignora .venv vinda do Linux e o stub /usr/bin/python3 sem CLT)
PYTHON_BIN=""

check_python() {
    local candidate="$1"
    if [ -n "$candidate" ] && [ -x "$candidate" ]; then
        if "$candidate" -c "import sys; assert sys.version_info >= (3, 9)" >/dev/null 2>&1; then
            PYTHON_BIN="$candidate"
            return 0
        fi
    fi
    return 1
}

# 1. Prioriza ambiente virtual nativo do macOS dentro do projeto e depois Pythons locais (uv / Homebrew / python.org)
check_python "$ROOT_DIR/.venv_mac/bin/python" \
    || check_python "$ROOT_DIR/.venv/bin/python" \
    || check_python "$HOME/.local/bin/python3.11" \
    || check_python "$HOME/.local/bin/python3.12" \
    || check_python "$HOME/.local/bin/python3" \
    || check_python "/opt/homebrew/bin/python3" \
    || check_python "/usr/local/bin/python3" \
    || check_python "/Library/Frameworks/Python.framework/Versions/Current/bin/python3" \
    || check_python "$(command -v python3 2>/dev/null)"

if [ -z "$PYTHON_BIN" ]; then
    echo "[ERRO] Nenhum Python 3.9+ funcional foi encontrado neste macOS."
    echo ""
    echo "Como resolver (escolha uma opcao):"
    echo "  1. Baixe o instalador oficial em: https://www.python.org/downloads/macos/"
    echo "  2. Ou via Homebrew: brew install python@3.11"
    echo ""
    echo "Depois de instalar, clique duas vezes neste arquivo novamente."
    echo ""
    read -r -p "Pressione ENTER para fechar..."
    exit 1
fi

echo "[OK] Python detectado: $PYTHON_BIN ($("$PYTHON_BIN" --version 2>&1))"

# Verifica se PyQt6 e requests estao disponiveis no Python escolhido
if ! "$PYTHON_BIN" -c "import PyQt6, requests" >/dev/null 2>&1; then
    echo "[AVISO] PyQt6 ou requests nao encontrados neste ambiente."
    echo "        Para instalar em uma venv nativa macOS leve (.venv_mac):"
    echo "        $PYTHON_BIN -m venv .venv_mac"
    echo "        .venv_mac/bin/pip install PyQt6 requests pyyaml pygments"
    echo ""
    read -r -p "Pressione ENTER para fechar..."
    exit 1
fi

echo "[OK] Iniciando AI Code Assistant (provedores em modo visual, baixa RAM)..."
export AICA_DISABLE_PROVIDERS=1
exec "$PYTHON_BIN" -B "$ROOT_DIR/iniciar_mac.py"
