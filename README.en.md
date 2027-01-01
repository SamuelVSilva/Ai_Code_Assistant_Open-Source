# 🤖 AI Code Assistant — Open Source

<p align="center">
  <a href="README.md">🇧🇷 Português (BR)</a>
  &nbsp;·&nbsp;
  <a href="README.en.md"><strong>🇺🇸 English</strong></a>
  &nbsp;·&nbsp;
  <a href="README.es.md">🇪🇸 Español</a>
</p>

---
![Version](https://img.shields.io/badge/version-v0.4.11--rev1.2.17--s64-blue)
![License](https://img.shields.io/badge/license-CC%20BY--NC%204.0-green)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%7C%20macOS%20%7C%20Mobile%20(roadmap)-lightgrey)
![Python](https://img.shields.io/badge/python-3.10%2B-yellow)
![PyQt6](https://img.shields.io/badge/GUI-PyQt6-purple)
![Status](https://img.shields.io/badge/status-homologation-orange)

> **Smart IDE with embedded native AI** — Professional code editor with integrated AI assistant (Richie AI), interactive terminal, visual BotForge Studio, and multi-provider AI support.

---

## 📋 About the Project

**AI Code Assistant** is a full desktop IDE built with Python + PyQt6, designed to bring artificial intelligence directly into the developer workflow.

### ✨ Main Features

| Feature | Description |
|---------|-------------|
| 🤖 **Richie AI** | Native offline AI with functional chat, NLP, and intent detection |
| 🧠 **BotForge Studio** | Visual AI flow editor (nodes & connections), n8n-style |
| 🖥️ **Interactive Terminal** | ComboBox with bash/cmd/powershell/node/python |
| 📋 **Chat Sessions** | Persistent history with multiple conversations |
| 🔐 **Permissions** | Approval system for actions on the machine |
| 📊 **Action Plans** | Richie proposes plans before executing actions |
| 🧩 **Extension Store** | Language installation with benchmarks |
| 💾 **Unsaved Changes** | `*` indicator for modified files |
| 🔍 **Startup Check** | Automatic check for 18+ languages |
| 🌐 **Multi-Provider** | OpenAI, Anthropic, DeepSeek, Groq support |
| 🎨 **Syntax Highlighting** | Pygments-based code highlighting |
| 📁 **Explorer** | Integrated file browser |

---

## 🖥️ Windows Demo

<p align="center">
  <img src="interface screenshots/interface_v0.4.11-1.0.1.png" alt="AI Code Assistant v0.4.11 - Windows" width="800"/>
</p>

### Download & Run (Windows)

```powershell
# 1. Clone the repository
git clone https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source.git
cd Ai_Code_Assistant_Open-Source

# 2. Create virtual environment
python -m venv .venv
.venv\Scripts\activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Run
python src/main.py

# OR build executable:
cd Windows
build_windows2.bat
```

**Ready binary (release):** [build_windows_v0.4.11_27645.zip](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/releases/download/v0.4.11-rev1.2.17-s64-multiplatform/build_windows_v0.4.11_27645.zip)

---

## 🐧 Linux Demo

### Download & Run (Linux/Ubuntu)

```bash
# 1. Clone the repository
git clone https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source.git
cd Ai_Code_Assistant_Open-Source

# 2. System packages
sudo apt install python3 python3-pip python3-venv

# 3. Virtualenv + deps
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

# 4. Run
python3 src/main.py

# OR build executable:
cd Linux
chmod +x build_linux.sh
./build_linux.sh
```

**Ready binary (release):** [AI_Code_Assistant_v0.4.11-rev1.2.17-s64_Linux.zip](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/releases/download/v0.4.11-rev1.2.17-s64-multiplatform/AI_Code_Assistant_v0.4.11-rev1.2.17-s64_Linux.zip)

---

## 🍎 macOS Demo

### Portable mode (Tahoe homologation)

```bash
# Extract the release ZIP, then:
# 1. Python 3.9+ + pip install PyQt6 requests pyyaml pygments
# 2. Double-click Abrir_AI_Code_Assistant.command
```

**Portable package:** [macOS portable](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/releases/download/v0.4.11-rev1.2.17-s64-multiplatform/AI_Code_Assistant_v0.4.11-rev1.2.17-s64_macOS_portable.zip)

`.app` / DMG build: `Mac/build_macos.sh` and `create_installer_mac.sh` (see [PLANO_REVISAO_MACOS.md](Mac/PLANO_REVISAO_MACOS.md)).

---


## 🖼️ Interface screens (current version)

Visual documentation of the UI on the **v0.4.11** line (homologation). The left sidebar holds the main navigation.

### Sidebar — navigation icons

| Icon | Area | Status |
|------|------|--------|
| 📁 **Folder** | Explorer — folders of the active location; click collapses/expands the panel | ✅ Active |
| 🧩 **Puzzle** | Extensions — languages, frameworks, and resource installation | ✅ Active |
| 💬 **Chat bubble** | Conversation list (browse / new chat) | 🔮 Future |
| 🐞 **Ladybug** | Debug and automatic issue tracking in files | 🔮 Future |
| ⚗️ **Flask** | Research and isolated tests | 🔮 Future |
| 🤖 **Robot** | Model picker and model settings | 🔮 Future |
| ⚙️ **Gear** | Shortcut to **Settings** (same as the top button) | ✅ Active |

### Main window and About

<p align="center">
  <img src="interface%20screenshots/ui/01_main_window.png" alt="Main window" width="800"/>
</p>

*Startup screen: Explorer, multi-tab editor, integrated terminal, and Richie panel.*

<p align="center">
  <img src="interface%20screenshots/ui/02_about_dialog.png" alt="About dialog" width="700"/>
</p>

***About** button (top bar): version, developer, and revision highlights.*

### Richie chat — permissions and file creation

When a request needs to write or run something on the machine, Richie asks for confirmation (Save / Preview / Discard):

| Chat with permission | File created in the editor |
|----------------------|----------------------------|
| ![Chat permission](interface%20screenshots/ui/03_chat_permission.png) | ![Create file](interface%20screenshots/ui/04_chat_create_file.png) |

### Extensions (puzzle icon)

Store and language shortcuts for Hello World and runtime installs:

| Quick language list | Extension store |
|---------------------|-----------------|
| ![Languages](interface%20screenshots/ui/05_ext_languages.png) | ![Store](interface%20screenshots/ui/06_ext_store_list.png) |

| Install in progress | Installed successfully |
|---------------------|------------------------|
| ![Installing](interface%20screenshots/ui/07_ext_installing.png) | ![Success](interface%20screenshots/ui/08_ext_installed_success.png) |

### Settings

Opens from the **Settings** button (top) or the sidebar **gear**. Tabs: **Options · Tools · Shortcuts · Your AIs · AI Connections (Providers)**.

#### Your AIs — model management

| Model list | Delete confirmation |
|------------|---------------------|
| ![Your AIs](interface%20screenshots/ui/09_settings_suas_ias.png) | ![Delete](interface%20screenshots/ui/10_settings_delete_confirm.png) |

#### BotForge — import and versioning

| Successful JSON import | Version repository |
|------------------------|--------------------|
| ![Import OK](interface%20screenshots/ui/11_botforge_import_ok.png) | ![Versions](interface%20screenshots/ui/12_botforge_versions.png) |

#### BotForge Studio — neural branches and nodes

<p align="center">
  <img src="interface%20screenshots/ui/13_botforge_neural_grid.png" alt="Neural branch grid" width="800"/>
</p>

*Visual canvas with branches (Main, Analysis, Execution, Linguistic, etc.) and node connections.*

| Node configuration | Generate code | Add-node menu |
|--------------------|---------------|---------------|
| ![Node](interface%20screenshots/ui/14_botforge_node_config.png) | ![Generate](interface%20screenshots/ui/15_botforge_node_generate.png) | ![Menu](interface%20screenshots/ui/16_botforge_add_node_menu.png) |

#### NLP node — intents and multilingual

| Intent routes | Multilingual (pt_BR / en_US / es_ES) | System prompt |
|---------------|--------------------------------------|---------------|
| ![NLP intents](interface%20screenshots/ui/17_nlp_node_intents.png) | ![Multilang](interface%20screenshots/ui/18_nlp_multilang_routes.png) | ![Prompt](interface%20screenshots/ui/19_nlp_system_prompt.png) |

---

## 📸 Visual Evolution

The UI has evolved significantly since the first version:

| Version | Screenshot |
|--------|-----------|
| **v0.0.2 (Initial)** | <img src="https://github.com/user-attachments/assets/5e3c8c2e-bf2a-46b2-a5e4-aff6bebcaeeb" width="400" /> |
| **v0.1.0** | <img src="https://github.com/user-attachments/assets/10c6d3c1-7f83-43af-89f5-703cd30f7b84" width="400" /> |
| **v0.3.5-alpha** | ![v0.3.5](interface%20screenshots/interface_v0.3.5.png) |
| **v0.3.6** | ![v0.3.6](interface%20screenshots/interface_v0.3.6.png) |
| **v0.4.8** | ![v0.4.8](interface%20screenshots/interface_v0.4.8.png) |
| **v0.4.8-rev22** | ![v0.4.8-rev22](interface%20screenshots/interface_v0.4.8-22.0.9.png) |
| **v0.4.11 (current)** | ![v0.4.11](interface%20screenshots/interface_v0.4.11-1.0.1.png) |

---

## 🐛 Known Bugs (v0.4.11-rev1.2.17)

Known issues in this version (GitHub issues: [BUG-001 … BUG-006](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/issues?q=is%3Aissue+label%3Atype%3Abug)):

| # | Bug | Image | Status |
|---|-----|--------|--------|
| 1 | Persistent data — leftover models under "Your AIs" | ![bug_01](docs/bugs/bug_01.png) | 🔴 Open |
| 3 | Layout / visual overlap | ![bug_03](docs/bugs/bug_03.png) | 🔴 Open |
| 4 | Inconsistent explorer behavior | ![bug_04](docs/bugs/bug_04.png) | 🔴 Open |
| 5 | Delete buttons not working | ![bug_05](docs/bugs/bug_05.png) | 🔴 Open |
| 6 | Chat input field resize | ![bug_06](docs/bugs/bug_06.png) | 🔴 Open |
| 7 | Versioning stuck on update | ![bug_07](docs/bugs/bug_07.png) | 🔴 Open |

---

## 📱 Mobile Vision (Roadmap)

Beyond desktop (Windows, Linux, and macOS), **AI Code Assistant** targets **Android** and **iOS** apps with the same pitch: editor, terminal, Richie AI, and BotForge Studio in your pocket.

### Homologation mockups

| Platform | Editor | BotForge Studio |
|------------|--------|-----------------|
| **Android** (Material 3) | ![Android Editor](interface%20screenshots/mobile/mobile_android_editor.png) | ![Android BotForge](interface%20screenshots/mobile/mobile_android_botforge.png) |
| **iOS** (Apple HIG) | ![iOS Editor](interface%20screenshots/mobile/mobile_ios_editor.png) | ![iOS BotForge](interface%20screenshots/mobile/mobile_ios_botforge.png) |

### Mobile scope

| Feature | Android | iOS |
|---------|---------|-----|
| Multi-tab editor (Python, JS, Lua, …) | ✅ planned | ✅ planned |
| Embedded terminal | ✅ planned | ✅ planned |
| Richie AI (analyze / chat) | ✅ planned | ✅ planned |
| BotForge Studio (nodes + canvas) | ✅ planned | ✅ planned |
| Bottom nav: Editor · Files · Bots · Extensions · Settings | ✅ | ✅ |
| **QR Bridge** (Windows/Mac ↔ iPhone testing) | — | ✅ planned |

### QR Bridge (iOS + Mac)

On desktop (Windows or Mac), generate a **test-session QR Code**; on iPhone/iPad (or another Mac) scan it to open the same project/bot in homologation — useful for QA without relying only on TestFlight for every build.

Tracking issues:
- [FEAT-013: Android mobile app](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/issues/31)
- [FEAT-014: iOS mobile app + QR bridge](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/issues/32)

---

## 📦 Project Structure

```
AI_Code_Assistant/
├── src/
│   ├── main.py                          # Entry point
│   ├── core/
│   │   ├── platform_utils.py            # Cross-platform paths/shells
│   │   ├── richie_ai.py                 # Richie AI engine (offline NLP)
│   │   ├── json_flow_engine.py          # BotForge execution engine
│   │   ├── ai_manager.py                # Provider manager
│   │   ├── custom_ai_manager.py         # Custom model CRUD
│   │   ├── training_manager.py          # Training / fine-tuning
│   │   ├── token_optimizer.py           # Context optimization
│   │   └── response_cache.py            # Response cache
│   ├── gui/
│   │   ├── main_window.py               # Main UI
│   │   └── dialogs/
│   │       ├── create_ai_dialog.py      # Visual BotForge Studio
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
├── Mac/                                 # build_macos.sh + Tahoe notes
├── iniciar_mac.py                       # Lightweight macOS launcher
├── Abrir_AI_Code_Assistant.command
├── create_installer_mac.sh
├── requirements.txt
├── LICENSE                              # CC BY-NC 4.0
├── README.md                            # Portuguese (BR)
└── README.en.md                         # English
```

---

## 📊 Current Version & Project Tracking

<table>
<tr>
<td width="50%" valign="top">

### Current Version

| Field | Value |
|-------|-------|
| **Version** | `v0.4.11-rev1.2.17-s64` *(public release)* |
| **Local homologation** | `v0.4.12-rev1.3.x` → target `v0.5.0` *(sprints 41–42, not on GitHub yet)* |
| **Richie AI** | `Rev 1.2.11-Gemini` *(local: v1.6.2-rev_2.1.1 → target v1.8.0)* |
| **Python** | `3.10+` |
| **GUI** | `PyQt6` *(Blood pilot in #39 / #33)* |
| **Environment** | `homologation` |

</td>
<td width="50%" valign="top">

### Project Tracking

| Milestone | Date |
|-----------|------|
| **Project start** | **11–14 Jan 2026** · 08:58 |
| | First functional IDE (Manus AI): editor, fixes and screen options |
| **Last general update** | **24 Jun 2026** · 13:22 |
| | Sprint 41 (in testing; not published to GitHub yet) |
| **Last IDE update** | **22 Apr 2026** · 15:41 |
| | Extensions environment and terminal review |
| **Last Model Editor update** | **16 Jul 2026** · 09:35 |
| | BotForge Studio: removed "New Node Details" panel from the flow screen |

</td>
</tr>
</table>

> **Note:** the GitHub release remains `v0.4.11-rev1.2.17-s64`. Sprints **41** (Telegram in BotForge, conversational flow, file context bar, integrations.json) and **42** (Richie v2.0 — intents, turn memory, 10 macro neural branches) are in local homologation and will be documented on the next publish.


## 🛠️ Requirements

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

## 👨‍💻 Developer

**Samuel V. Silva** (@S.V.S)  
**Try Technology**

- GitHub: [@SamuelVSilva](https://github.com/SamuelVSilva)

---

## 📜 License

This project is licensed under **Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0)**.

- ✅ **Allowed**: Personal use, education, and free distribution
- ✅ **Allowed**: Commercialization of bots/AIs created on the BotForge platform
- ❌ **Not allowed**: Sale or commercial redistribution of the software itself
- ❌ **Not allowed**: Commercialization of the native Richie AI model

See the [LICENSE](LICENSE) file for full details.

---

<p align="center">
  <sub>© 2026 Samuel V. Silva (@S.V.S) — Try Technology. All rights reserved.</sub>
</p>
