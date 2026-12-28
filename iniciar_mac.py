#!/usr/bin/env python3
"""
Launcher leve multiplataforma para testes (foco em baixo consumo de RAM no macOS).
Pode ser executado diretamente com Python 3 ou via Abrir_AI_Code_Assistant.command.

Configuracoes aplicadas no modo teste:
- AICA_DISABLE_PROVIDERS=1  -> Provedores externos permanecem apenas visuais (0 RAM de SDKs)
- Explorer inicia vazio     -> Nao indexa ~/Documents no boot
- ResponseCache sob demanda -> Nao pre-carrega JSONs em memoria
"""

import os
import sys
from pathlib import Path


def main():
    root_dir = Path(__file__).resolve().parent
    os.chdir(root_dir)
    if str(root_dir) not in sys.path:
        sys.path.insert(0, str(root_dir))

    # Modo teste leve: provedores apenas visuais por padrao
    os.environ.setdefault("AICA_DISABLE_PROVIDERS", "1")
    os.environ.setdefault("PYTHONDONTWRITEBYTECODE", "1")
    os.environ.setdefault("QT_AUTO_SCREEN_SCALE_FACTOR", "1")

    if sys.platform == "darwin":
        # Evita avisos desnecessarios no console e melhora integracao Qt no macOS
        os.environ.setdefault("QT_MAC_WANTS_LAYER", "1")

    from src.main import main as app_main

    app_main()


if __name__ == "__main__":
    main()
