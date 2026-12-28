"""
Utilitarios multiplataforma (Windows, Linux e macOS)
Fonte unica de verdade para caminhos, shells, fontes e abertura de arquivos.
"""

from pathlib import Path
import os
import sys


def get_app_base_dir(anchor_file: str = None) -> Path:
    """
    Retorna o diretorio base de dados/persistencia da aplicacao.

    - Em dev (script Python): raiz do projeto (2 niveis acima de src/core/).
    - Em build PyInstaller Windows/Linux: pasta do executavel.
    - Em build PyInstaller macOS (.app bundle): pasta onde o .app esta localizado,
      evitando gravar config/models dentro de Contents/MacOS/.
    """
    if getattr(sys, "frozen", False):
        exe_path = Path(sys.executable).resolve()
        if sys.platform == "darwin":
            # Estrutura tipica: <pasta>/App.app/Contents/MacOS/App
            for parent in exe_path.parents:
                if parent.suffix == ".app":
                    return parent.parent
        return exe_path.parent

    if anchor_file:
        return Path(anchor_file).resolve().parent
    return Path(__file__).resolve().parent.parent.parent


def get_executable_suffix() -> str:
    """Sufixo de executavel nativo (.exe no Windows, vazio no macOS/Linux)."""
    return ".exe" if sys.platform == "win32" else ""


def get_cd_command(directory: str) -> str:
    """Comando de troca de diretorio compativel com o SO atual."""
    if sys.platform == "win32":
        return f'cd /d "{directory}"'
    return f'cd "{directory}"'


def get_open_path_command(target_path: str) -> str:
    """Comando shell para abrir um arquivo (ex.: HTML/CSS) no app padrao do SO."""
    if sys.platform == "win32":
        escaped = target_path.replace("'", "\\'")
        return f'"{sys.executable}" -c "import os; os.startfile(r\'{escaped}\')"'
    if sys.platform == "darwin":
        return f'open "{target_path}"'
    return f'xdg-open "{target_path}"'


def get_default_shell_list() -> list:
    """Lista de shells exibida no combo do terminal conforme o SO."""
    if sys.platform == "win32":
        return ["cmd", "powershell", "bash", "node", "python"]
    if sys.platform == "darwin":
        return ["zsh", "bash", "node", "python"]
    return ["bash", "sh", "node", "python"]


def get_default_shell() -> str:
    """Shell padrao conforme o SO."""
    return get_default_shell_list()[0]


def get_ui_font_stack() -> str:
    """Pilha de fontes de interface nativa com fallback multiplataforma."""
    return "'-apple-system', 'SF Pro Text', 'Segoe UI', 'Inter', 'Roboto', sans-serif"


def get_mono_font_stack() -> str:
    """Pilha de fontes monoespacadas com fallback multiplataforma."""
    return "'Menlo', 'Monaco', 'Consolas', 'DejaVu Sans Mono', monospace"


def providers_disabled_by_env() -> bool:
    """Retorna True quando o modo de teste/visual desativa provedores externos."""
    return os.getenv("AICA_DISABLE_PROVIDERS", "0").strip().lower() in ("1", "true", "yes", "on")
