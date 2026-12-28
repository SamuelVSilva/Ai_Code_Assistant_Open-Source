# Apontamentos de Revisao — macOS (`v0.4.11-rev1.2.17-s64`)

Esta pasta serve **apenas para apontamento** (sem duplicar arquivos de `src/`).
Use este indice e o `manifesto_revisao.json` para localizar rapidamente o que foi criado ou revisado nesta rodada.

Documentacao tecnica completa: [../PLANO_REVISAO_MACOS.md](../PLANO_REVISAO_MACOS.md)

## Novos arquivos
- `src/core/platform_utils.py`
- `iniciar_mac.py`
- `Abrir_AI_Code_Assistant.command`
- `Mac/PLANO_REVISAO_MACOS.md`
- `Mac/revisao_macos/APONTAMENTOS.md`
- `Mac/revisao_macos/manifesto_revisao.json`

## Arquivos modificados
- `src/providers/__init__.py`
- `src/core/ai_manager.py`
- `src/core/response_cache.py`
- `src/core/richie_ai.py`
- `src/core/custom_ai_manager.py`
- `src/gui/dialogs/extension_store_view.py`
- `src/gui/main_window.py`
- `Mac/build_macos.sh`
- `Linux/build_linux.sh`
- `Windows/build_windows2.bat`

## Pastas de build por sistema operacional
- `Mac/build_macos_v0.4.11-rev1.2.17-s64/`
- `Linux/build_linux_v0.4.11-rev1.2.17-s64/` (gerada ao rodar `Linux/build_linux.sh`)
- `Windows/build_windows_v0.4.11-rev1.2.17-s64/` (gerada ao rodar `Windows/build_windows2.bat`)

## Atualizacao — Script de Pasta e Instalador macOS (`2026-12-27`)
- Novo arquivo: `create_installer_mac.sh` (equivalente macOS de `CREATE_INSTALLER.BAT` e `build.sh` / `create_installer.sh`)
- Nova pasta de instalador/pacote: `Mac/installer_macos_v0.4.11-rev1.2.17-s64/`
- Modos suportados: padrao (`.app` + `.dmg` via `hdiutil` com fallback `.zip`), `--portable` (pasta leve + `.zip` sem PyInstaller) e `--zip-only`
- Documentacao atualizada (somente adicoes): `Mac/PLANO_REVISAO_MACOS.md`, `Mac/revisao_macos/APONTAMENTOS.md`, `Mac/revisao_macos/manifesto_revisao.json`
- Validacao previa registrada: `MainWindowV3` abriu no macOS sem erros (`78.5 MB` RSS, `AICA_DISABLE_PROVIDERS=1`, `.venv_mac` com Python `3.11.18`)
