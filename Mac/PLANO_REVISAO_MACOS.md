# Plano de Revisao e Compatibilidade macOS — AI Code Assistant

- **Versao alvo:** `v0.4.11-rev1.2.17-s64`
- **Data da revisao:** `2026-12-27`
- **Plataformas cobertas (scripts unificados):** Windows, Linux e macOS (`x86_64` e `arm64`)
- **Modo de execucao atual (teste):** Opcao 2 — duplo clique em `Abrir_AI_Code_Assistant.command` (executa `iniciar_mac.py` com Python nativo e baixa RAM)
- **Evolucao futura:** Build `.app` (`--onedir`) via `Mac/build_macos.sh` e empacotamento em instalador (`.dmg` + assinatura `codesign`)

---

## 1. Estrutura de Pastas no macOS

```text
Ai_Code_Assistant_v0.4.11-rev1.2.17-s64/
├── Abrir_AI_Code_Assistant.command      # Duplo clique no Finder (macOS)
├── iniciar_mac.py                       # Launcher leve multiplataforma (modo teste)
├── Mac/
│   ├── PLANO_REVISAO_MACOS.md           # Este documento tecnico
│   ├── build_macos.sh                   # Script de build .app (--onedir) -> Mac/build_macos_v0.4.11-rev1.2.17-s64/
│   ├── build_macos_v0.4.11-rev1.2.17-s64/  # Pasta reservada para a build de teste macOS
│   └── revisao_macos/
│       ├── APONTAMENTOS.md              # Indice rapido de arquivos novos/modificados
│       └── manifesto_revisao.json       # Manifesto estruturado para scripts e IAs
└── src/                                 # Codigo-fonte unico e multiplataforma
```

### Convencao unificada de saida de builds

Cada sistema operacional deve apontar sua build de teste para dentro da propria pasta de sistema, com versao e revisao:

- **macOS:** `Mac/build_macos_v${VERSION}-rev${REV}/` (configurado em `Mac/build_macos.sh`)
- **Windows:** `Windows/build_windows_v%VERSION%-rev%REV%/` (configurado em `Windows/build_windows2.bat`, incluindo `cd /d "%~dp0.."` para a raiz)
- **Linux:** `Linux/build_linux_v${VERSION}-rev${REV}/` (configurado em `Linux/build_linux.sh`)

> Todo o codigo alterado em `src/` e compartilhado entre os tres SOs via `src/core/platform_utils.py`, e os tres scripts de build incluem `--hidden-import=src.core.platform_utils`.

---

## 2. Estado do Ambiente macOS Detectado

- **SO:** macOS `26.7.5` (`x86_64`)
- **Python do sistema:** `/usr/bin/python3` e apenas o stub da Apple (exige Xcode CLT). Nao ha Python em `/opt/homebrew/bin`, `/usr/local/bin` ou `/Library/Frameworks/Python.framework`.
- **`.venv/` existente:** foi copiada do Linux (`/home/usuario/Downloads/Ai_C_A_v0.4.7/.venv`, Python `3.11.2`). **Nao e executavel no macOS.**
- **Solucao adotada:** instalado Python `3.11.18` via `uv` (`~/.local/share/uv/python/cpython-3.11.18-macos-x86_64-none`) sem precisar de Homebrew ou Xcode CLT, e criada a `.venv_mac/` nativa com apenas as dependencias leves (`PyQt6`, `requests`, `pyyaml`, `pygments`).

### Correcoes extras identificadas durante a validacao real
1. **`ChatHistoryPanel.__init__`** (`src/gui/main_window.py`): fallback para `tempfile.gettempdir()` se `AppDataLocation` falhar com `PermissionError`/`OSError`.
2. **`_project_root` explicito** (`src/gui/main_window.py`): no PyQt6/macOS, `QFileSystemModel().rootPath()` nao inicializado retorna `'.'` (nao `''`). Agora o estado de "nenhum projeto aberto" usa `self._project_root = None`.
3. **`_check_startup_dependencies`** (`src/gui/main_window.py`): usa `open` (macOS) / `xdg-open` (Linux) / `cmd` (Windows) para `HTML Preview` e `CSS Preview`, e reporta `sys.executable` real para `Python`.
4. **Detecção de Python do `uv`** (`Abrir_AI_Code_Assistant.command` e `Mac/build_macos.sh`): inclui `$HOME/.local/bin/python3.11` / `python3.12` / `python3`.

---

## 3. Arquivos Criados

| Arquivo | Funcao | Escopo |
|---|---|---|
| `src/core/platform_utils.py` | Fonte unica de helpers multiplataforma (`get_app_base_dir`, `get_default_shell_list`, `get_default_shell`, `get_executable_suffix`, `get_cd_command`, `get_open_path_command`, `providers_disabled_by_env`) | Windows, Linux, macOS |
| `iniciar_mac.py` | Entry point leve para modo teste: fixa `cwd` e `sys.path`, define `AICA_DISABLE_PROVIDERS=1`, `PYTHONDONTWRITEBYTECODE=1`, `QT_AUTO_SCREEN_SCALE_FACTOR=1` e chama `src.main.main()` | Multiplataforma (foco macOS) |
| `Abrir_AI_Code_Assistant.command` | Launcher executavel (`chmod +x`) para duplo clique no Finder. Detecta Python `>= 3.9` (`.venv_mac` -> `.venv` -> Homebrew -> python.org -> `PATH`), valida `PyQt6`/`requests` e executa `iniciar_mac.py` com `-B` | macOS |
| `Mac/build_macos_v0.4.11-rev1.2.17-s64/` | Diretorio de destino da build macOS | macOS |
| `Mac/revisao_macos/APONTAMENTOS.md` | Apontamento rapido para rastreio de revisoes | Time / IAs |
| `Mac/revisao_macos/manifesto_revisao.json` | Lista estruturada em JSON dos arquivos alterados/criados | Automacao / IAs |

---

## 4. Arquivos Modificados (Motivo Tecnico)

| Arquivo | Alteracao realizada | Impacto |
|---|---|---|
| `src/providers/__init__.py` | Trocados imports ansiosos de `OpenAIProvider`, `AnthropicProvider` e `DeepSeekProvider` por lazy loading (`importlib` em `get_provider()` e `__getattr__`) | Impede carregar `openai`/`httpx`/`pydantic` na abertura (economia de RAM) |
| `src/core/ai_manager.py` | Adicionado suporte a `enable_providers` e env `AICA_DISABLE_PROVIDERS=1` | Na versao de teste, provedores ficam apenas visuais na UI (zero instancias/SDKs) |
| `src/core/response_cache.py` | Parametro `preload: bool = False` (padrao agora carrega entradas do disco sob demanda em `get()`) | Evita carregar ate 1000 arquivos JSON para a RAM no boot |
| `src/core/richie_ai.py` | `self.base_dir` passa a usar `get_app_base_dir()` | No macOS `.app`, salva `config/richie/` ao lado do `.app` (nao dentro de `Contents/MacOS/`) |
| `src/core/custom_ai_manager.py` | `_get_app_dir()` passa a usar `get_app_base_dir()` | Mesmo comportamento correto de persistencia para `models/custom/` e `templates-modelos/` |
| `src/gui/dialogs/extension_store_view.py` | `InstalledLibsManager` passa a usar `get_app_base_dir()` | Persistencia correta de `config/installed_libs.json` em `.app` |
| `src/gui/main_window.py` | (1) Explorer inicia **vazio** ate o usuario abrir uma pasta (`_set_project_root`, guards em refresh/context menu/save/new file/new folder); (2) `term_combo` e `shell_indicator` usam `get_default_shell_list()`; (3) corrigido escaping de aspas no `QProcess` usando `.start(shell, ["-c", cmd])` e suporte a `zsh`/`sh`; (4) F5 usa `get_open_path_command()`, `get_cd_command()` e `get_executable_suffix()`; (5) terminal limitado a `3000` blocos (`setMaximumBlockCount`) e leitura por linha em `ExecutionThread`; (6) fallback de fontes `-apple-system`/`Menlo`/`Monaco` | Corrige incompatibilidades macOS/Linux, reduz uso de RAM e mantem paridade Windows |
| `Mac/build_macos.sh` | Atualizado para `v0.4.11-rev1.2.17-s64`, saida em `Mac/build_macos_v0.4.11-rev1.2.17-s64/`, usa `.venv_mac`, modo `--onedir` `.app`, exclui `openai`/`anthropic`/`tiktoken` na build leve, inclui `src.core.platform_utils`, `chmod +x` | Alinha o script Mac para evolucao futura (`.app` / `.dmg`) |
| `Linux/build_linux.sh` | `OUTPUT_DIR` alterado para `Linux/build_linux_v${VERSION}-rev${REV}` e adicionado `--hidden-import=src.core.platform_utils` | Build Linux sai dentro de `Linux/` com revisao e novo modulo incluido |
| `Windows/build_windows2.bat` | Atualizado para `v0.4.11-rev1.2.17-s64`, `cd /d "%~dp0.."` para raiz, `OUTPUT_DIR=Windows\build_windows_v%VERSION%-rev%REV%` e adicionado `--hidden-import=src.core.platform_utils` | Build Windows sai dentro de `Windows/` com revisao e corrige diretorio base |

---

## 5. Como Preparar e Executar no macOS (Teste Leve)

1. **Instalar Python 3.11+ no macOS:**
   - Opcao A: instalador oficial em `https://www.python.org/downloads/macos/`
   - Opcao B: Homebrew `brew install python@3.11`
2. **Criar a `.venv_mac` minima (baixa RAM):**
   ```bash
   cd /Users/silva/Downloads/Ai_Code_Assistant_v0.4.11-rev1.2.17-s64
   python3 -m venv .venv_mac
   .venv_mac/bin/pip install --upgrade pip
   .venv_mac/bin/pip install PyQt6 requests pyyaml pygments
   ```
3. **Executar com duplo clique:**
   - No Finder, abra `/Users/silva/Downloads/Ai_Code_Assistant_v0.4.11-rev1.2.17-s64` e clique duas vezes em **`Abrir_AI_Code_Assistant.command`**.
   - Se o macOS pedir permissao na primeira vez, clique com o botao direito -> **Abrir** -> **Abrir**.
4. **Build futura em `.app` (quando quiser empacotar):**
   ```bash
   ./Mac/build_macos.sh
   ```
   Saida: `Mac/build_macos_v0.4.11-rev1.2.17-s64/AI_Code_Assistant_v0.4.11.app`

---

## 6. Pendencias Futuras (Fora deste Ciclo)

- Criar icone nativo `assets/icon.icns` (macOS) e `assets/icon.ico` (Windows).
- Assinar o `.app` (`codesign`) e gerar instalador `.dmg` (macOS).
- Opcional: atualizar `src/gui/main_window.py` para usar `QKeySequence.StandardKey` (hoje `Ctrl+...` ja e mapeado para `Cmd+...` automaticamente pelo PyQt6 no macOS).
- Opcional: revisar pasta `backup_scripts_24012026/` (~804 MB) e builds antigos para reduzir tamanho do repositorio.

---

## 7. Script de Pasta e Instalador macOS (`create_installer_mac.sh`)

- **Data de adicao:** `2026-12-27`
- **Referencia de arquitetura:** espelha `CREATE_INSTALLER.BAT` (Windows: NSIS/ZIP) e `build.sh` / `create_installer.sh` (Linux: pasta de build + DEB/tar.gz).
- **Local:** `./create_installer_mac.sh` (raiz do projeto, permissao `+x`).

### Modos disponiveis

| Comando | O que gera | Saida |
|---|---|---|
| `./create_installer_mac.sh` | Executa `Mac/build_macos.sh` (se o `.app` ainda nao existir), completa a pasta de build e gera imagem `.dmg` nativa via `hdiutil` (com link para `/Applications` e fallback `.zip` via `ditto`) | `Mac/build_macos_v0.4.11-rev1.2.17-s64/` e `Mac/installer_macos_v0.4.11-rev1.2.17-s64/AI_Code_Assistant_v0.4.11-rev1.2.17-s64_macOS.dmg` |
| `./create_installer_mac.sh --portable` | Gera pasta portavel leve (sem PyInstaller): `src/` (limpo, sem `__pycache__` nem `.bak*`), `iniciar_mac.py`, `Abrir_AI_Code_Assistant.command`, `requirements.txt`, `config/`, `docs/`, `models/`, `templates-modelos/`, `README.md`, `VERSION.txt`, `INSTRUCOES_MAC.txt` + `.zip` | `Mac/build_macos_v0.4.11-rev1.2.17-s64/` e `Mac/installer_macos_v0.4.11-rev1.2.17-s64/AI_Code_Assistant_v0.4.11-rev1.2.17-s64_macOS_portable.zip` |
| `./create_installer_mac.sh --zip-only` | Gera/empacota o `.app` apenas em `.zip` via `ditto` (pula `hdiutil`) | `Mac/build_macos_v0.4.11-rev1.2.17-s64/` e `Mac/installer_macos_v0.4.11-rev1.2.17-s64/AI_Code_Assistant_v0.4.11-rev1.2.17-s64_macOS.zip` |

### Validacao ja realizada na sessao anterior (referencia)
- Python `3.11.18` instalado via `uv` (`~/.local/share/uv/python/cpython-3.11.18-macos-x86_64-none`) + `.venv_mac` com `PyQt6 6.12.2`, `requests 2.34.2`, `pyyaml 6.0.5`, `pygments 2.21.1`.
- `MainWindowV3` + `QProcess` (`zsh`) + `HTML/CSS Preview` (`/usr/bin/open`) validados sem erros com `AICA_DISABLE_PROVIDERS=1`, explorer vazio no boot, nenhum SDK pesado carregado e pico de RAM RSS de `78.5 MB`.
