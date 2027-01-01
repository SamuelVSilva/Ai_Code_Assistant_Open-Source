# 🤖 AI Code Assistant — Open Source

<p align="center">
  <a href="README.md"><strong>🇧🇷 Português (BR)</strong></a>
  &nbsp;·&nbsp;
  <a href="README.en.md">🇺🇸 English</a>
  &nbsp;·&nbsp;
  <a href="README.es.md">🇪🇸 Español</a>
</p>

---
![Version](https://img.shields.io/badge/version-v0.4.11--rev1.2.17--s64-blue)
![License](https://img.shields.io/badge/license-CC%20BY--NC%204.0-green)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%7C%20macOS%20%7C%20Mobile%20(roadmap)-lightgrey)
![Python](https://img.shields.io/badge/python-3.10%2B-yellow)
![PyQt6](https://img.shields.io/badge/GUI-PyQt6-purple)
![Status](https://img.shields.io/badge/status-homologação-orange)

> **IDE inteligente com IA nativa embarcada** — Editor de código profissional com assistente de IA integrado (Richie AI), terminal interativo, BotForge Studio visual e suporte a múltiplos providers de IA.

---

## 📋 Sobre o Projeto

O **AI Code Assistant** é uma IDE desktop completa desenvolvida em Python + PyQt6, projetada para integrar inteligência artificial diretamente no fluxo de trabalho do desenvolvedor.

### ✨ Funcionalidades Principais

| Recurso | Descrição |
|---------|-----------|
| 🤖 **Richie AI** | IA nativa offline com chat funcional, NLP e detecção de intenções |
| 🧠 **BotForge Studio** | Editor visual de fluxos de IA (nodes & connections) estilo n8n |
| 🖥️ **Terminal Interativo** | ComboBox com bash/cmd/powershell/node/python |
| 📋 **Sessões de Chat** | Histórico persistente com múltiplas conversas |
| 🔐 **Permissões** | Sistema de aprovação para ações na máquina |
| 📊 **Planos de Atuação** | Richie propõe planos antes de executar ações |
| 🧩 **Loja de Extensões** | Instalação de linguagens com benchmarks |
| 💾 **Modificações** | Indicador * de alterações não salvas |
| 🔍 **Startup Check** | Verificação automática de 18+ linguagens |
| 🌐 **Multi-Provider** | Suporte a OpenAI, Anthropic, DeepSeek, Groq |
| 🎨 **Syntax Highlighting** | Pygments para destaque de código |
| 📁 **Explorer** | Navegador de arquivos integrado |

---

## 🖥️ Demo Windows

<p align="center">
  <img src="interface screenshots/interface_v0.4.11-1.0.1.png" alt="AI Code Assistant v0.4.11 - Windows" width="800"/>
</p>

### Download & Execução (Windows)

```powershell
# 1. Clonar o repositório
git clone https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source.git
cd Ai_Code_Assistant_Open-Source

# 2. Criar ambiente virtual
python -m venv .venv
.venv\Scripts\activate

# 3. Instalar dependências
pip install -r requirements.txt

# 4. Executar
python src/main.py

# OU compilar executável:
cd Windows
build_windows2.bat
```

**Binário pronto (release):** [build_windows_v0.4.11_27645.zip](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/releases/download/v0.4.11-rev1.2.17-s64-multiplatform/build_windows_v0.4.11_27645.zip)

---

## 🐧 Demo Linux

### Download & Execução (Linux/Ubuntu)

```bash
# 1. Clonar o repositório
git clone https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source.git
cd Ai_Code_Assistant_Open-Source

# 2. Instalar dependências do sistema
sudo apt install python3 python3-pip python3-venv

# 3. Criar ambiente e instalar libs
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

# 4. Executar
python3 src/main.py

# OU compilar executável:
cd Linux
chmod +x build_linux.sh
./build_linux.sh
```

**Binário pronto (release):** [AI_Code_Assistant_v0.4.11-rev1.2.17-s64_Linux.zip](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/releases/download/v0.4.11-rev1.2.17-s64-multiplatform/AI_Code_Assistant_v0.4.11-rev1.2.17-s64_Linux.zip)

---

## 🍎 Demo macOS

### Modo portátil (homologação Tahoe)

```bash
# Extrair o ZIP da release e:
# 1. Python 3.9+ + pip install PyQt6 requests pyyaml pygments
# 2. Duplo clique em Abrir_AI_Code_Assistant.command
```

**Pacote portátil:** [macOS portable](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/releases/download/v0.4.11-rev1.2.17-s64-multiplatform/AI_Code_Assistant_v0.4.11-rev1.2.17-s64_macOS_portable.zip)

Build `.app` / DMG: `Mac/build_macos.sh` e `create_installer_mac.sh` (ver [PLANO_REVISAO_MACOS.md](Mac/PLANO_REVISAO_MACOS.md)).

---


## 🖼️ Telas da interface (versão atual)

Documentação visual da UI na linha **v0.4.11** (homologação). A sidebar esquerda concentra a navegação principal.

### Sidebar — ícones de navegação

| Ícone | Área | Status |
|-------|------|--------|
| 📁 **Pasta** | Explorer — pastas do local ativo; clique no ícone recolhe/expande o painel | ✅ Ativo |
| 🧩 **Quebra-cabeça** | Extensões — linguagens, frameworks e instalação de recursos | ✅ Ativo |
| 💬 **Balão** | Listagem de conversas (navegar / nova conversa) | 🔮 Futuro |
| 🐞 **Joaninha** | Debug e rastreio automático de problemas nos arquivos | 🔮 Futuro |
| ⚗️ **Ampola** | Pesquisa e isolamento de testes | 🔮 Futuro |
| 🤖 **Robô** | Escolha de modelo e configurações do modelo | 🔮 Futuro |
| ⚙️ **Engrenagem** | Atalho para **Configurações** (mesmo fluxo do botão superior) | ✅ Ativo |

### Janela principal e Sobre

<p align="center">
  <img src="interface%20screenshots/ui/01_main_window.png" alt="Janela principal" width="800"/>
</p>

*Tela inicial ao abrir o app: Explorer, editor multi-aba, terminal integrado e painel Richie.*

<p align="center">
  <img src="interface%20screenshots/ui/02_about_dialog.png" alt="Diálogo Sobre" width="700"/>
</p>

*Botão **Sobre** (barra superior): versão, desenvolvedor e novidades da revisão.*

### Chat Richie — permissões e criação de arquivos

Quando a demanda exige gravar ou executar algo na máquina, o Richie pede confirmação (Salvar / Visualizar / Descartar):

| Chat com permissão | Criação de arquivo no editor |
|--------------------|------------------------------|
| ![Chat permissão](interface%20screenshots/ui/03_chat_permission.png) | ![Criar arquivo](interface%20screenshots/ui/04_chat_create_file.png) |

### Extensões (ícone quebra-cabeça)

Loja e atalhos de linguagens para Hello World e instalação de runtimes:

| Lista rápida de linguagens | Loja de extensões |
|----------------------------|-------------------|
| ![Linguagens](interface%20screenshots/ui/05_ext_languages.png) | ![Loja](interface%20screenshots/ui/06_ext_store_list.png) |

| Instalação em progresso | Instalado com sucesso |
|-------------------------|------------------------|
| ![Instalando](interface%20screenshots/ui/07_ext_installing.png) | ![Sucesso](interface%20screenshots/ui/08_ext_installed_success.png) |

### Configurações

Abre pelo botão **Configurações** (topo) ou pela **engrenagem** da sidebar. Guias: **Opções · Ferramentas · Atalhos · Suas IAs · Conexões IA (Provedores)**.

#### Suas IAs — gestão de modelos

| Lista de modelos | Confirmação de exclusão |
|------------------|-------------------------|
| ![Suas IAs](interface%20screenshots/ui/09_settings_suas_ias.png) | ![Excluir](interface%20screenshots/ui/10_settings_delete_confirm.png) |

#### BotForge — importação e versionamento

| Importação JSON bem-sucedida | Repositório de versões |
|------------------------------|------------------------|
| ![Import OK](interface%20screenshots/ui/11_botforge_import_ok.png) | ![Versões](interface%20screenshots/ui/12_botforge_versions.png) |

#### BotForge Studio — ramos neurais e nodes

<p align="center">
  <img src="interface%20screenshots/ui/13_botforge_neural_grid.png" alt="Grid de ramos neurais" width="800"/>
</p>

*Canvas visual com ramos (Principal, Análise, Execução, Linguístico, etc.) e conexões entre nodes.*

| Configuração de node | Gerar código | Menu adicionar node |
|----------------------|--------------|---------------------|
| ![Node](interface%20screenshots/ui/14_botforge_node_config.png) | ![Gerar](interface%20screenshots/ui/15_botforge_node_generate.png) | ![Menu](interface%20screenshots/ui/16_botforge_add_node_menu.png) |

#### Node NLP — intenções e multilíngue

| Rotas de intenção | Multilíngue (pt_BR / en_US / es_ES) | Prompt de sistema |
|-------------------|--------------------------------------|-------------------|
| ![NLP intents](interface%20screenshots/ui/17_nlp_node_intents.png) | ![Multilang](interface%20screenshots/ui/18_nlp_multilang_routes.png) | ![Prompt](interface%20screenshots/ui/19_nlp_system_prompt.png) |

---

## 📸 Evolução Visual

A interface evoluiu significativamente desde a primeira versão:

| Versão | Screenshot |
|--------|-----------|
| **v0.0.2 (Inicial)** | <img src="https://github.com/user-attachments/assets/5e3c8c2e-bf2a-46b2-a5e4-aff6bebcaeeb" width="400" /> |
| **v0.1.0** | <img src="https://github.com/user-attachments/assets/10c6d3c1-7f83-43af-89f5-703cd30f7b84" width="400" /> |
| **v0.3.5-alpha** | ![v0.3.5](interface%20screenshots/interface_v0.3.5.png) |
| **v0.3.6** | ![v0.3.6](interface%20screenshots/interface_v0.3.6.png) |
| **v0.4.8** | ![v0.4.8](interface%20screenshots/interface_v0.4.8.png) |
| **v0.4.8-rev22** | ![v0.4.8-rev22](interface%20screenshots/interface_v0.4.8-22.0.9.png) |
| **v0.4.11 (atual)** | ![v0.4.11](interface%20screenshots/interface_v0.4.11-1.0.1.png) |

---

## 🐛 Bugs Identificados (v0.4.11-rev1.2.17)

A tabela abaixo documenta os bugs conhecidos nesta versão (issues no GitHub: [BUG-001 … BUG-006](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/issues?q=is%3Aissue+label%3Atype%3Abug)):

| # | Bug | Imagem | Status |
|---|-----|--------|--------|
| 1 | Dados persistentes — rastros de modelos na guia "Suas IAs" | ![bug_01](docs/bugs/bug_01.png) | 🔴 Aberto |
| 3 | Layout / sobreposição visual | ![bug_03](docs/bugs/bug_03.png) | 🔴 Aberto |
| 4 | Comportamento inconsistente no explorer | ![bug_04](docs/bugs/bug_04.png) | 🔴 Aberto |
| 5 | Botões de exclusão não funcionam | ![bug_05](docs/bugs/bug_05.png) | 🔴 Aberto |
| 6 | Redimensionamento do campo de input do chat | ![bug_06](docs/bugs/bug_06.png) | 🔴 Aberto |
| 7 | Versionamento travado na atualização | ![bug_07](docs/bugs/bug_07.png) | 🔴 Aberto |

---

## 📱 Visão Mobile (Roadmap)

Além do desktop (Windows, Linux e macOS), o **AI Code Assistant** tem visão de app **Android** e **iOS**, com a mesma proposta: editor, terminal, Richie AI e BotForge Studio no bolso.

### Mockups de homologação

| Plataforma | Editor | BotForge Studio |
|------------|--------|-----------------|
| **Android** (Material 3) | ![Android Editor](interface%20screenshots/mobile/mobile_android_editor.png) | ![Android BotForge](interface%20screenshots/mobile/mobile_android_botforge.png) |
| **iOS** (Apple HIG) | ![iOS Editor](interface%20screenshots/mobile/mobile_ios_editor.png) | ![iOS BotForge](interface%20screenshots/mobile/mobile_ios_botforge.png) |

### O que entra no mobile

| Recurso | Android | iOS |
|---------|---------|-----|
| Editor multi-aba (Python, JS, Lua, …) | ✅ planejado | ✅ planejado |
| Terminal embutido | ✅ planejado | ✅ planejado |
| Richie AI (analisar / chat) | ✅ planejado | ✅ planejado |
| BotForge Studio (nós + canvas) | ✅ planejado | ✅ planejado |
| Bottom nav: Editor · Arquivos · Bots · Extensões · Config | ✅ | ✅ |
| **Bridge QR** (teste Windows/Mac ↔ iPhone) | — | ✅ planejado |

### Bridge QR (iOS + Mac)

No desktop (Windows ou Mac), gerar um **QR Code** de sessão de teste; no iPhone/iPad (ou outro Mac) escanear e abrir o mesmo projeto/bot em homologação — útil para QA sem depender só de TestFlight a cada build.

Issues de acompanhamento:
- [FEAT-013: App mobile Android](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/issues/31)
- [FEAT-014: App mobile iOS + bridge QR](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/issues/32)

---

## 📦 Estrutura do Projeto

```
AI_Code_Assistant/
├── src/
│   ├── main.py                          # Entry point
│   ├── core/
│   │   ├── platform_utils.py            # Paths/shells multiplataforma
│   │   ├── richie_ai.py                 # Motor IA Richie (offline NLP)
│   │   ├── json_flow_engine.py          # Motor de execução BotForge
│   │   ├── ai_manager.py                # Gerenciador de providers
│   │   ├── custom_ai_manager.py         # CRUD de modelos customizados
│   │   ├── training_manager.py          # Treinamento e fine-tuning
│   │   ├── token_optimizer.py           # Otimização de contexto
│   │   └── response_cache.py            # Cache de respostas
│   ├── gui/
│   │   ├── main_window.py               # Interface principal
│   │   └── dialogs/
│   │       ├── create_ai_dialog.py      # BotForge Studio visual
│   │       ├── extension_store_sidebar.py
│   │       ├── extension_store_view.py
│   │       ├── settings_window.py
│   │       └── training_dialog.py
│   └── providers/                       # OpenAI, Anthropic, DeepSeek (lazy load)
├── config/
│   ├── providers.yaml
│   └── settings.yaml
├── templates-modelos/
├── docs/
├── Linux/                               # build_linux.sh
├── Windows/                             # build_windows2.bat
├── Mac/                                 # build_macos.sh + revisão Tahoe
├── iniciar_mac.py                       # Launcher leve macOS
├── Abrir_AI_Code_Assistant.command
├── create_installer_mac.sh
├── requirements.txt
├── LICENSE                              # CC BY-NC 4.0
├── README.md                            # Português (BR)
└── README.en.md                         # English
```

---

## 📊 Versão Atual & Acompanhamento do Projeto

<table>
<tr>
<td width="50%" valign="top">

### Versão Atual

| Campo | Valor |
|-------|-------|
| **Versão** | `v0.4.11-rev1.2.17-s64` *(release pública)* |
| **Em homologação local** | `v0.4.12-rev1.3.x` → alvo `v0.5.0` *(sprints 41–42, ainda não no GitHub)* |
| **Richie AI** | `Rev 1.2.11-Gemini` *(local: v1.6.2-rev_2.1.1 → alvo v1.8.0)* |
| **Python** | `3.10+` |
| **GUI** | `PyQt6` *(piloto Blood em #39 / #33)* |
| **Ambiente** | `homologação` |

</td>
<td width="50%" valign="top">

### Acompanhamento do Projeto

| Marco | Data |
|-------|------|
| **Início do projeto** | **11–14/01/2026** · 08:58 |
| | Primeira IDE funcional (IA Manus): editor, correções e opções de tela |
| **Última atualização geral** | **24/06/2026** · 13:22 |
| | Sprint 41 (demanda em teste; ainda não publicada no GitHub) |
| **Última atualização da IDE** | **22/04/2026** · 15:41 |
| | Revisão do ambiente de extensões e terminal |
| **Última atualização do Editor de Modelos** | **16/07/2026** · 09:35 |
| | BotForge Studio: remoção do painel "Detalhes para Novo Node" na tela de fluxo |

</td>
</tr>
</table>

> **Nota:** a release no GitHub permanece em `v0.4.11-rev1.2.17-s64`. Os sprints **41** (Telegram no BotForge, fluxo conversacional, barra de contexto de arquivo, integrations.json) e **42** (evolução Richie v2.0 — intents, memória de turno, 10 ramos neurais macro) estão em homologação local e serão documentados na próxima publicação.


## 🛠️ Requisitos

```txt
PyQt6>=6.5.0
requests>=2.31.0
openai>=1.0.0
anthropic>=0.18.0
pyyaml>=6.0
watchdog>=3.0.0
pygments>=2.17.0
tiktoken>=0.5.0
aiofiles>=23.0.0
```

---

## 👨‍💻 Desenvolvedor

**Samuel V. Silva** (@S.V.S)  
**Try Technology**

- GitHub: [@SamuelVSilva](https://github.com/SamuelVSilva)

---

## 📜 Licença

Este projeto está licenciado sob **Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0)**.

- ✅ **Permitido**: Uso pessoal, educacional e distribuição gratuita
- ✅ **Permitido**: Comercialização de bots/IAs criados na plataforma BotForge
- ❌ **Proibido**: Venda ou redistribuição comercial do software em si
- ❌ **Proibido**: Comercialização do modelo Richie AI nativo

Veja o arquivo [LICENSE](LICENSE) para detalhes completos.

---

<p align="center">
  <sub>© 2026 Samuel V. Silva (@S.V.S) — Try Technology. Todos os direitos reservados.</sub>
</p>
