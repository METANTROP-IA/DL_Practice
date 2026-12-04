@echo off
setlocal

REM Guarda la página de códigos actual y cambia a UTF-8 para que se vean los acentos
for /f "tokens=2 delims=:." %%a in ('chcp') do set "CP_ORIGINAL=%%a"
chcp 65001 >nul

title Detener Jupyter Notebook - HCIA-AI Deep Learning

REM ===================================================================
REM  DETENER JUPYTER NOTEBOOK - HCIA-AI DEEP LEARNING
REM  Detiene Jupyter Notebook iniciado con 03_Iniciar_Jupyter.bat,
REM  incluidos los cuadernos que estén ejecutándose. Si hay varios
REM  Jupyter abiertos (también los de otros entornos), los detiene todos.
REM
REM  Guarda tus cuadernos antes de ejecutarlo.
REM ===================================================================

REM Nombre del entorno
set "ENV_NAME=entorno_hcia_dl"

REM -------------------------------------------------------------------
REM  Buscar Miniforge y activar conda en esta ventana
REM  Equivale a abrir "Miniforge Prompt" desde Inicio.
REM -------------------------------------------------------------------
set "MF="
if defined CONDA_EXE for %%i in ("%CONDA_EXE%") do for %%j in ("%%~dpi..") do if exist "%%~fj\Scripts\activate.bat" set "MF=%%~fj"
for %%d in ("%USERPROFILE%\miniforge3" "%LOCALAPPDATA%\miniforge3" "%ProgramData%\miniforge3" "%SystemDrive%\miniforge3") do (
    if not defined MF if exist "%%~d\Scripts\activate.bat" set "MF=%%~d"
)
if not defined MF (
    echo No se encontró Miniforge. Instálalo y ejecuta primero 01_Instalar_Entorno.bat.
    goto :error
)
call "%MF%\Scripts\activate.bat" "%MF%"
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Verificar que el entorno exista
REM -------------------------------------------------------------------
call conda env list | findstr /I /R /C:"^%ENV_NAME% " >nul
if errorlevel 1 (
    echo No existe el entorno %ENV_NAME%. Ejecuta primero 01_Instalar_Entorno.bat.
    goto :error
)

REM -------------------------------------------------------------------
REM  Activar el entorno
REM -------------------------------------------------------------------
call conda activate %ENV_NAME%
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Detener los servidores de Jupyter en ejecución
REM  Busca los servidores activos y les pide que se apaguen.
REM -------------------------------------------------------------------
echo.
echo ===== Detener Jupyter Notebook =====
python -c "from jupyter_server.serverapp import list_running_servers as l, shutdown_server as d; s = list(l()); r = [d(x) for x in s]; [print('  ', x['url'], 'detenido' if ok else 'no respondio') for x, ok in zip(s, r)]; raise SystemExit(3 if not s else (0 if all(r) else 4))"
if errorlevel 4 (
    echo Algún Jupyter no respondió. Ciérralo desde su ventana con Ctrl + C.
    goto :error
)
if errorlevel 3 (
    echo No había ningún Jupyter Notebook en ejecución.
    goto :desactivar
)
if errorlevel 1 goto :error
echo Jupyter Notebook se detuvo.

:desactivar
REM Desactivar el entorno
call conda deactivate
goto :fin

REM -------------------------------------------------------------------
REM  Mensajes de salida
REM -------------------------------------------------------------------
:error
echo.
echo *******************************************************
echo  Ocurrió un error. Revisa los mensajes de arriba.
echo *******************************************************
set "CODIGO=1"
goto :salir

:fin
set "CODIGO=0"

:salir
echo.
echo Presiona cualquier tecla para cerrar . . .
pause >nul
REM Restaura la página de códigos original de la consola
chcp %CP_ORIGINAL% >nul
exit /b %CODIGO%
