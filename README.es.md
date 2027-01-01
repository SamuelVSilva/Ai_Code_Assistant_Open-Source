# 🤖 AI Code Assistant — Open Source

<p align="center">
  <a href="README.md">🇧🇷 Português (BR)</a>
  &nbsp;·&nbsp;
  <a href="README.en.md">🇺🇸 English</a>
  &nbsp;·&nbsp;
  <a href="README.es.md"><strong>🇪🇸 Español</strong></a>
</p>

---

![Version](https://img.shields.io/badge/version-v0.4.11--rev1.2.17--s64-blue)
![License](https://img.shields.io/badge/license-CC%20BY--NC%204.0-green)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%7C%20macOS%20%7C%20Mobile%20(roadmap)-lightgrey)
![Python](https://img.shields.io/badge/python-3.10%2B-yellow)
![PyQt6](https://img.shields.io/badge/GUI-PyQt6-purple)
![Status](https://img.shields.io/badge/status-homologación-orange)

> **IDE inteligente con IA nativa integrada** — Editor de código profesional con asistente de IA (Richie AI), terminal interactivo, BotForge Studio visual y soporte a múltiples proveedores de IA.

---

## 📋 Sobre el Proyecto

**AI Code Assistant** es un IDE de escritorio completo desarrollado en Python + PyQt6, diseñado para integrar inteligencia artificial directamente en el flujo de trabajo del desarrollador.

### ✨ Funcionalidades Principales

| Recurso | Descripción |
|---------|-------------|
| 🤖 **Richie AI** | IA nativa offline con chat funcional, NLP y detección de intenciones |
| 🧠 **BotForge Studio** | Editor visual de flujos de IA (nodos y conexiones) estilo n8n |
| 🖥️ **Terminal Interactivo** | ComboBox con bash/cmd/powershell/node/python |
| 📋 **Sesiones de Chat** | Historial persistente con múltiples conversaciones |
| 🔐 **Permisos** | Sistema de aprobación para acciones en la máquina |
| 📊 **Planes de Acción** | Richie propone planes antes de ejecutar acciones |
| 🧩 **Tienda de Extensiones** | Instalación de lenguajes con benchmarks |
| 💾 **Modificaciones** | Indicador * de cambios no guardados |
| 🔍 **Startup Check** | Verificación automática de 18+ lenguajes |
| 🌐 **Multi-Provider** | Soporte a OpenAI, Anthropic, DeepSeek, Groq |
| 🎨 **Syntax Highlighting** | Resaltado de código con Pygments |
| 📁 **Explorer** | Explorador de archivos integrado |

---

## 🖥️ Demo Windows

<p align="center">
  <img src="interface screenshots/interface_v0.4.11-1.0.1.png" alt="AI Code Assistant v0.4.11 - Windows" width="800"/>
</p>

### Descarga y ejecución (Windows)

```powershell
# 1. Clonar el repositorio
git clone https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source.git
cd Ai_Code_Assistant_Open-Source

# 2. Crear entorno virtual
python -m venv .venv
.venv\Scripts\activate

# 3. Instalar dependencias
pip install -r requirements.txt

# 4. Ejecutar
python src/main.py

# O compilar ejecutable:
cd Windows
build_windows2.bat
```

**Binario listo (release):** [build_windows_v0.4.11_27645.zip](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/releases/download/v0.4.11-rev1.2.17-s64-multiplatform/build_windows_v0.4.11_27645.zip)

---

## 🐧 Demo Linux

### Descarga y ejecución (Linux/Ubuntu)

```bash
# 1. Clonar el repositorio
git clone https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source.git
cd Ai_Code_Assistant_Open-Source

# 2. Dependencias del sistema
sudo apt install python3 python3-pip python3-venv

# 3. Entorno e instalación
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

# 4. Ejecutar
python3 src/main.py

# O compilar ejecutable:
cd Linux
chmod +x build_linux.sh
./build_linux.sh
```

**Binario listo (release):** [AI_Code_Assistant_v0.4.11-rev1.2.17-s64_Linux.zip](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/releases/download/v0.4.11-rev1.2.17-s64-multiplatform/AI_Code_Assistant_v0.4.11-rev1.2.17-s64_Linux.zip)

---

## 🍎 Demo macOS

### Modo portátil (homologación Tahoe)

```bash
# Extraer el ZIP de la release y luego:
# 1. Python 3.9+ + pip install PyQt6 requests pyyaml pygments
# 2. Doble clic en Abrir_AI_Code_Assistant.command
```

**Paquete portátil:** [macOS portable](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/releases/download/v0.4.11-rev1.2.17-s64-multiplatform/AI_Code_Assistant_v0.4.11-rev1.2.17-s64_macOS_portable.zip)

Build `.app` / DMG: `Mac/build_macos.sh` y `create_installer_mac.sh` (ver [PLANO_REVISAO_MACOS.md](Mac/PLANO_REVISAO_MACOS.md)).

---


## 🖼️ Pantallas de la interfaz (versión actual)

Documentación visual de la UI en la línea **v0.4.11** (homologación). La barra lateral izquierda concentra la navegación principal.

### Sidebar — iconos de navegación

| Icono | Área | Estado |
|-------|------|--------|
| 📁 **Carpeta** | Explorer — carpetas del local activo; clic colapsa/expande el panel | ✅ Activo |
| 🧩 **Rompecabezas** | Extensiones — lenguajes, frameworks e instalación de recursos | ✅ Activo |
| 💬 **Globo** | Listado de conversaciones (navegar / nueva conversación) | 🔮 Futuro |
| 🐞 **Mariquita** | Debug y rastreo automático de problemas en archivos | 🔮 Futuro |
| ⚗️ **Ampolla** | Investigación y aislamiento de pruebas | 🔮 Futuro |
| 🤖 **Robot** | Elección de modelo y ajustes del modelo | 🔮 Futuro |
| ⚙️ **Engranaje** | Atajo a **Configuración** (mismo flujo del botón superior) | ✅ Activo |

### Ventana principal y Acerca de

<p align="center">
  <img src="interface%20screenshots/ui/01_main_window.png" alt="Ventana principal" width="800"/>
</p>

*Pantalla inicial al abrir la app: Explorer, editor multi-pestaña, terminal integrado y panel Richie.*

<p align="center">
  <img src="interface%20screenshots/ui/02_about_dialog.png" alt="Diálogo Acerca de" width="700"/>
</p>

*Botón **Sobre** (barra superior): versión, desarrollador y novedades de la revisión.*

### Chat Richie — permisos y creación de archivos

Cuando la demanda requiere grabar o ejecutar algo en la máquina, Richie pide confirmación (Guardar / Visualizar / Descartar):

| Chat con permiso | Creación de archivo en el editor |
|------------------|----------------------------------|
| ![Chat permiso](interface%20screenshots/ui/03_chat_permission.png) | ![Crear archivo](interface%20screenshots/ui/04_chat_create_file.png) |

### Extensiones (icono rompecabezas)

Tienda y atajos de lenguajes para Hello World e instalación de runtimes:

| Lista rápida de lenguajes | Tienda de extensiones |
|---------------------------|------------------------|
| ![Lenguajes](interface%20screenshots/ui/05_ext_languages.png) | ![Tienda](interface%20screenshots/ui/06_ext_store_list.png) |

| Instalación en progreso | Instalado con éxito |
|-------------------------|---------------------|
| ![Instalando](interface%20screenshots/ui/07_ext_installing.png) | ![Éxito](interface%20screenshots/ui/08_ext_installed_success.png) |

### Configuración

Se abre con el botón **Configurações** (arriba) o el **engranaje** de la sidebar. Pestañas: **Opciones · Herramientas · Atajos · Tus IAs · Conexiones IA (Proveedores)**.

#### Tus IAs — gestión de modelos

| Lista de modelos | Confirmación de eliminación |
|------------------|------------------------------|
| ![Tus IAs](interface%20screenshots/ui/09_settings_suas_ias.png) | ![Eliminar](interface%20screenshots/ui/10_settings_delete_confirm.png) |

#### BotForge — importación y versionado

| Importación JSON exitosa | Repositorio de versiones |
|--------------------------|---------------------------|
| ![Import OK](interface%20screenshots/ui/11_botforge_import_ok.png) | ![Versiones](interface%20screenshots/ui/12_botforge_versions.png) |

#### BotForge Studio — ramas neurales y nodes

<p align="center">
  <img src="interface%20screenshots/ui/13_botforge_neural_grid.png" alt="Grid de ramas neurales" width="800"/>
</p>

*Canvas visual con ramas (Principal, Análisis, Ejecución, Lingüístico, etc.) y conexiones entre nodes.*

| Configuración de node | Generar código | Menú añadir node |
|-----------------------|----------------|------------------|
| ![Node](interface%20screenshots/ui/14_botforge_node_config.png) | ![Generar](interface%20screenshots/ui/15_botforge_node_generate.png) | ![Menú](interface%20screenshots/ui/16_botforge_add_node_menu.png) |

#### Node NLP — intenciones y multilingüe

| Rutas de intención | Multilingüe (pt_BR / en_US / es_ES) | Prompt de sistema |
|--------------------|--------------------------------------|-------------------|
| ![NLP intents](interface%20screenshots/ui/17_nlp_node_intents.png) | ![Multilang](interface%20screenshots/ui/18_nlp_multilang_routes.png) | ![Prompt](interface%20screenshots/ui/19_nlp_system_prompt.png) |

---

## 📸 Evolución Visual

La interfaz ha evolucionado de forma notable desde la primera versión:

| Versión | Screenshot |
|--------|-----------|
| **v0.0.2 (Inicial)** | <img src="https://github.com/user-attachments/assets/5e3c8c2e-bf2a-46b2-a5e4-aff6bebcaeeb" width="400" /> |
| **v0.1.0** | <img src="https://github.com/user-attachments/assets/10c6d3c1-7f83-43af-89f5-703cd30f7b84" width="400" /> |
| **v0.3.5-alpha** | ![v0.3.5](interface%20screenshots/interface_v0.3.5.png) |
| **v0.3.6** | ![v0.3.6](interface%20screenshots/interface_v0.3.6.png) |
| **v0.4.8** | ![v0.4.8](interface%20screenshots/interface_v0.4.8.png) |
| **v0.4.8-rev22** | ![v0.4.8-rev22](interface%20screenshots/interface_v0.4.8-22.0.9.png) |
| **v0.4.11 (actual)** | ![v0.4.11](interface%20screenshots/interface_v0.4.11-1.0.1.png) |

---

## 🐛 Bugs Identificados (v0.4.11-rev1.2.17)

Bugs conocidos en esta versión (issues en GitHub: [BUG-001 … BUG-006](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/issues?q=is%3Aissue+label%3Atype%3Abug)):

| # | Bug | Imagen | Estado |
|---|-----|--------|--------|
| 1 | Datos persistentes — rastros de modelos en "Tus IAs" | ![bug_01](docs/bugs/bug_01.png) | 🔴 Abierto |
| 3 | Layout / superposición visual | ![bug_03](docs/bugs/bug_03.png) | 🔴 Abierto |
| 4 | Comportamiento inconsistente del explorer | ![bug_04](docs/bugs/bug_04.png) | 🔴 Abierto |
| 5 | Botones de eliminación no funcionan | ![bug_05](docs/bugs/bug_05.png) | 🔴 Abierto |
| 6 | Redimensionado del campo de input del chat | ![bug_06](docs/bugs/bug_06.png) | 🔴 Abierto |
| 7 | Versionado bloqueado en la actualización | ![bug_07](docs/bugs/bug_07.png) | 🔴 Abierto |

---

## 📱 Visión Mobile (Roadmap)

Además del escritorio (Windows, Linux y macOS), **AI Code Assistant** apunta a apps **Android** e **iOS** con la misma propuesta: editor, terminal, Richie AI y BotForge Studio en el bolsillo.

### Mockups de homologación

| Plataforma | Editor | BotForge Studio |
|------------|--------|-----------------|
| **Android** (Material 3) | ![Android Editor](interface%20screenshots/mobile/mobile_android_editor.png) | ![Android BotForge](interface%20screenshots/mobile/mobile_android_botforge.png) |
| **iOS** (Apple HIG) | ![iOS Editor](interface%20screenshots/mobile/mobile_ios_editor.png) | ![iOS BotForge](interface%20screenshots/mobile/mobile_ios_botforge.png) |

### Qué entra en mobile

| Recurso | Android | iOS |
|---------|---------|-----|
| Editor multi-pestaña (Python, JS, Lua, …) | ✅ planificado | ✅ planificado |
| Terminal integrado | ✅ planificado | ✅ planificado |
| Richie AI (analizar / chat) | ✅ planificado | ✅ planificado |
| BotForge Studio (nodos + canvas) | ✅ planificado | ✅ planificado |
| Bottom nav: Editor · Archivos · Bots · Extensiones · Config | ✅ | ✅ |
| **Bridge QR** (prueba Windows/Mac ↔ iPhone) | — | ✅ planificado |

### Bridge QR (iOS + Mac)

En el escritorio (Windows o Mac), generar un **código QR** de sesión de prueba; en el iPhone/iPad (u otro Mac) escanearlo y abrir el mismo proyecto/bot en homologación — útil para QA sin depender solo de TestFlight en cada build.

Issues de seguimiento:
- [FEAT-013: App mobile Android](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/issues/31)
- [FEAT-014: App mobile iOS + bridge QR](https://github.com/SamuelVSilva/Ai_Code_Assistant_Open-Source/issues/32)

---

## 📦 Estructura del Proyecto

```
AI_Code_Assistant/
├── src/
│   ├── main.py                          # Entry point
│   ├── core/
│   │   ├── platform_utils.py            # Paths/shells multiplataforma
│   │   ├── richie_ai.py                 # Motor IA Richie (NLP offline)
│   │   ├── json_flow_engine.py          # Motor de ejecución BotForge
│   │   ├── ai_manager.py                # Gestor de providers
│   │   ├── custom_ai_manager.py         # CRUD de modelos custom
│   │   ├── training_manager.py          # Entrenamiento / fine-tuning
│   │   ├── token_optimizer.py           # Optimización de contexto
│   │   └── response_cache.py            # Caché de respuestas
│   ├── gui/
│   │   ├── main_window.py               # Interfaz principal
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
├── Mac/                                 # build_macos.sh + revisión Tahoe
├── iniciar_mac.py                       # Launcher ligero macOS
├── Abrir_AI_Code_Assistant.command
├── create_installer_mac.sh
├── requirements.txt
├── LICENSE                              # CC BY-NC 4.0
├── README.md                            # Português (BR)
├── README.en.md                         # English
└── README.es.md                         # Español
```

---

## 📊 Versión Actual & Seguimiento del Proyecto

<table>
<tr>
<td width="50%" valign="top">

### Versión Actual

| Campo | Valor |
|-------|-------|
| **Versión** | `v0.4.11-rev1.2.17-s64` *(release pública)* |
| **En homologación local** | `v0.4.12-rev1.3.x` → objetivo `v0.5.0` *(sprints 41–42, aún no en GitHub)* |
| **Richie AI** | `Rev 1.2.11-Gemini` *(local: v1.6.2-rev_2.1.1 → objetivo v1.8.0)* |
| **Python** | `3.10+` |
| **GUI** | `PyQt6` *(piloto Blood en #39 / #33)* |
| **Entorno** | `homologación` |

</td>
<td width="50%" valign="top">

### Seguimiento del Proyecto

| Hito | Fecha |
|------|-------|
| **Inicio del proyecto** | **11–14/01/2026** · 08:58 |
| | Primera IDE funcional (IA Manus): editor, correcciones y opciones de pantalla |
| **Última actualización general** | **24/06/2026** · 13:22 |
| | Sprint 41 (en prueba; aún no publicada en GitHub) |
| **Última actualización de la IDE** | **22/04/2026** · 15:41 |
| | Revisión del entorno de extensiones y terminal |
| **Última actualización del Editor de Modelos** | **16/07/2026** · 09:35 |
| | BotForge Studio: eliminación del panel "Detalles para Nuevo Node" en la pantalla de flujo |

</td>
</tr>
</table>

> **Nota:** el release en GitHub permanece en `v0.4.11-rev1.2.17-s64`. Los sprints **41** (Telegram en BotForge, flujo conversacional, barra de contexto de archivo, integrations.json) y **42** (evolución Richie v2.0 — intents, memoria de turno, 10 ramas neurales macro) están en homologación local y se documentarán en la próxima publicación.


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

## 👨‍💻 Desarrollador

**Samuel V. Silva** (@S.V.S)  
**Try Technology**

- GitHub: [@SamuelVSilva](https://github.com/SamuelVSilva)

---

## 📜 Licencia

Este proyecto está licenciado bajo **Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0)**.

- ✅ **Permitido**: Uso personal, educativo y distribución gratuita
- ✅ **Permitido**: Comercialización de bots/IAs creados en la plataforma BotForge
- ❌ **Prohibido**: Venta o redistribución comercial del software en sí
- ❌ **Prohibido**: Comercialización del modelo nativo Richie AI

Consulta el archivo [LICENSE](LICENSE) para los detalles completos.

---

<p align="center">
  <sub>© 2026 Samuel V. Silva (@S.V.S) — Try Technology. Todos los derechos reservados.</sub>
</p>
