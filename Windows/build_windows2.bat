@echo off
chcp 65001 >nul 2>&1
setlocal EnableDelayedExpansion
title Build AI Code Assistant v0.4.11 - Windows

echo ===============================================================
echo    AI Code Assistant - Build para Windows
echo    Versao: v0.4.11-rev1.2.17-s64-271226 ^| homologacao
echo    Developer: @S.V.S - Try Technology
echo ===============================================================
echo.
REM Limpar builds com nomes zumbis que ficaram travados no sistema de arquivos
for /d %%D in (build_windows_v*) do (
    rmdir /s /q "%%D" 2>nul
)

REM Definir variaveis de versao limpas
set VERSION=0.4.11
set REV=1.2.17-s64
set BUILD_DATE=271226
set APP_NAME=AI_Code_Assistant
set OUTPUT_DIR=Windows\build_windows_v%VERSION%-rev%REV%

cd /d "%~dp0.."
echo Diretorio: %cd%
echo.

REM Fechar processos do app que possam estar rodando para evitar File Lock
echo [0/8] Encerrando processos abertos do AI Code Assistant...
taskkill /F /IM "%APP_NAME%_v%VERSION%.exe" /T 2>nul
taskkill /F /IM "%APP_NAME%.exe" /T 2>nul
REM Espera 2 segundos para o SO liberar handles e arquivos
timeout /t 2 /nobreak >nul
echo.


REM Verificar Python
set PY_BUILD=py
echo [1/8] Verificando Python...
%PY_BUILD% --version
if %errorlevel% neq 0 (
    set PY_BUILD=python
    %PY_BUILD% --version
    if !errorlevel! neq 0 (
        echo [ERRO] Python nao encontrado. Instale Python 3.11+.
        pause
        exit /b 1
    )
)
echo [OK] Python encontrado.
echo.

REM Instalar/Atualizar dependencias
echo [2/8] Verificando e instalando dependencias...
%PY_BUILD% -m pip install --upgrade pip --quiet
%PY_BUILD% -m pip install -r requirements.txt pyinstaller --quiet
if %errorlevel% neq 0 (
    echo [AVISO] Algumas dependencias podem nao ter sido instaladas.
)
REM Remover pacote obsoleto 'pathlib' (backport incompativel com PyInstaller no Python 3.4+)
%PY_BUILD% -m pip show pathlib >nul 2>&1
if %errorlevel% equ 0 (
    echo [AVISO] Removendo pacote obsoleto 'pathlib' ^(incompativel com PyInstaller^)...
    %PY_BUILD% -m pip uninstall -y pathlib --quiet
)
REM Verificacao explicita de dependencias criticas
%PY_BUILD% -c "import PyQt6; import requests; print('[OK] PyQt6 e requests verificados')"
if %errorlevel% neq 0 (
    echo [ERRO CRITICO] PyQt6 ou requests nao encontrados no ambiente!
    echo Verifique se voce esta no ambiente Python correto.
    echo Tente: pip install PyQt6 requests
    pause
    exit /b 1
)
echo [OK] Dependencias verificadas.
echo.

REM Limpar builds anteriores
echo [3/8] Limpando builds anteriores...
rmdir /s /q %OUTPUT_DIR% 2>nul
rmdir /s /q build 2>nul
rmdir /s /q dist 2>nul
del *.spec 2>nul
echo [OK] Limpeza concluida.
echo.

REM Criar diretorios
echo [4/8] Criando estrutura de diretorios...
mkdir build 2>nul
mkdir build\temp 2>nul
mkdir %OUTPUT_DIR% 2>nul
echo [OK] Diretorios criados.
echo.

echo ===============================================================
echo [5/8] Executando PyInstaller...
echo Aguarde, pode levar alguns minutos...
echo ===============================================================
echo.

REM Executar build com todos os imports necessarios
%PY_BUILD% -m PyInstaller ^
    --name=%APP_NAME%_v%VERSION% ^
    --windowed ^
    --onefile ^
    --noupx ^
    --distpath=%OUTPUT_DIR% ^
    --workpath=build\temp ^
    --add-data "config;config" ^
    --add-data "docs;docs" ^
    --add-data "models;models" ^
    --add-data "templates-modelos;templates-modelos" ^
    --hidden-import=PyQt6 ^
    --hidden-import=PyQt6.QtWidgets ^
    --hidden-import=PyQt6.QtCore ^
    --hidden-import=PyQt6.QtGui ^
    --hidden-import=PyQt6.sip ^
    --hidden-import=openai ^
    --hidden-import=anthropic ^
    --hidden-import=yaml ^
    --hidden-import=watchdog ^
    --hidden-import=pygments ^
    --hidden-import=pygments.lexers ^
    --hidden-import=pygments.formatters ^
    --hidden-import=tiktoken ^
    --hidden-import=aiofiles ^
    --hidden-import=requests ^
    --hidden-import=requests.adapters ^
    --hidden-import=requests.models ^
    --hidden-import=urllib3 ^
    --hidden-import=charset_normalizer ^
    --hidden-import=certifi ^
    --hidden-import=idna ^
    --hidden-import=src.core ^
    --hidden-import=src.core.platform_utils ^
    --hidden-import=src.core.richie_ai ^
    --hidden-import=src.core.ai_manager ^
    --hidden-import=src.core.custom_ai_manager ^
    --hidden-import=src.core.training_manager ^
    --hidden-import=src.core.token_optimizer ^
    --hidden-import=src.core.response_cache ^
    --hidden-import=src.core.project_manager ^
    --hidden-import=src.gui ^
    --hidden-import=src.gui.main_window ^
    --hidden-import=src.gui.dialogs ^
    --hidden-import=src.gui.dialogs.create_ai_dialog ^
    --hidden-import=src.gui.dialogs.training_dialog ^
    --hidden-import=src.gui.dialogs.settings_window ^
    --hidden-import=src.gui.dialogs.extension_store_sidebar ^
    --hidden-import=src.gui.dialogs.extension_store_view ^
    --hidden-import=src.providers ^
    src\main.py

if %errorlevel% neq 0 (
    echo.
    echo ===============================================================
    echo [ERRO FATAL] O PyInstaller encontrou um erro e nao conseguiu compilar.
    echo Certifique-se de que nenhum terminal ou aplicativo externo esteja
    echo bloqueando os arquivos da pasta '%OUTPUT_DIR%'.
    echo ===============================================================
    pause
    exit /b %errorlevel%
)

echo.

REM Verificar resultado
if exist "%OUTPUT_DIR%\%APP_NAME%_v%VERSION%.exe" (
    echo ===============================================================
    echo [6/8] BUILD CONCLUIDO COM SUCESSO!
    echo ===============================================================
    echo.
    
    for %%F in ("%OUTPUT_DIR%\%APP_NAME%_v%VERSION%.exe") do (
        set /a size_mb=%%~zF/1048576
        echo Executavel: %%~nxF
        echo Tamanho: !size_mb! MB
    )
    echo.
    
    REM Copiar recursos adicionais
    echo [7/8] Copiando recursos adicionais...
    
    if exist config ( xcopy /E /I /Y config %OUTPUT_DIR%\config >nul 2>&1 )
    if exist docs ( xcopy /E /I /Y docs %OUTPUT_DIR%\docs >nul 2>&1 )
    if exist models ( xcopy /E /I /Y models %OUTPUT_DIR%\models >nul 2>&1 )
    if exist README.md ( copy /Y README.md %OUTPUT_DIR%\ >nul 2>&1 )
    if exist .env.example ( copy /Y .env.example %OUTPUT_DIR%\ >nul 2>&1 )
    mkdir %OUTPUT_DIR%\templates-modelos 2>nul
    echo [OK] Pasta templates-modelos criada para persistencia de IAs.
    
    
    REM Criar arquivo de versao ( ^| evita interpretacao do pipe no CMD )
    echo v%VERSION%-rev%REV%-%BUILD_DATE% ^| homologacao > %OUTPUT_DIR%\VERSION.txt
    
    echo [8/8] Finalizacao.
    echo.
    echo ===============================================================
    echo APLICACAO PRONTA PARA DISTRIBUICAO!
    echo Pasta: %OUTPUT_DIR%\
    echo Versao: v%VERSION%-rev%REV%-%BUILD_DATE%
    echo ===============================================================
    echo.
) else (
    echo ===============================================================
    echo [ERRO] BUILD FALHOU
    echo ===============================================================
    echo.
)

pause
