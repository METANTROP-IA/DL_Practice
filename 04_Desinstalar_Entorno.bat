@echo off
setlocal

REM Guarda la página de códigos actual y cambia a UTF-8 para que se vean los acentos
for /f "tokens=2 delims=:." %%a in ('chcp') do set "CP_ORIGINAL=%%a"
chcp 65001 >nul

title Desinstalar entorno - HCIA-AI Deep Learning

REM ===================================================================
REM  DESINSTALAR ENTORNO - HCIA-AI DEEP LEARNING
REM  1. Detiene Jupyter Notebook si está en ejecución.
REM  2. Borra el entorno entorno_hcia_dl (pide confirmación).
REM
REM  No desinstala Miniforge ni toca tus otros entornos, por ejemplo
REM  el de ML_Practice.
REM ===================================================================

REM Nombre del entorno
set "ENV_NAME=entorno_hcia_dl"

echo.
echo  Este programa borra el entorno %ENV_NAME%.
echo  Antes de borrarlo te pedirá confirmación.

REM -------------------------------------------------------------------
REM  Buscar Miniforge y activar conda en esta ventana
REM  Si Miniforge no está instalado, no hay nada que borrar.
REM -------------------------------------------------------------------
set "MF="
if defined CONDA_EXE for %%i in ("%CONDA_EXE%") do for %%j in ("%%~dpi..") do if exist "%%~fj\Scripts\activate.bat" set "MF=%%~fj"
for %%d in ("%USERPROFILE%\miniforge3" "%LOCALAPPDATA%\miniforge3" "%ProgramData%\miniforge3" "%SystemDrive%\miniforge3") do (
    if not defined MF if exist "%%~d\Scripts\activate.bat" set "MF=%%~d"
)
if not defined MF (
    echo.
    echo No se encontró Miniforge. No hay nada que borrar.
    goto :fin
)
call "%MF%\Scripts\activate.bat" "%MF%"
if errorlevel 1 goto :error

call conda env list | findstr /I /R /C:"^%ENV_NAME% " >nul
if errorlevel 1 (
    echo.
    echo El entorno %ENV_NAME% no existe. No hay nada que borrar.
    goto :fin
)

REM -------------------------------------------------------------------
REM  Paso 1. Detener Jupyter Notebook
REM  Si Jupyter sigue abierto, el entorno no se puede borrar.
REM -------------------------------------------------------------------
echo.
echo ===== Paso 1. Detener Jupyter Notebook =====
call conda activate %ENV_NAME%
python -c "from jupyter_server.serverapp import list_running_servers as l, shutdown_server as d; s = list(l()); r = [d(x) for x in s]; [print('  ', x['url'], 'detenido' if ok else 'no respondio') for x, ok in zip(s, r)]; raise SystemExit(3 if not s else (0 if all(r) else 4))"
if errorlevel 4 (
    echo Algún Jupyter no respondió. Ciérralo desde su ventana con Ctrl + C
    echo y vuelve a ejecutar este archivo.
    goto :error
)
if errorlevel 3 echo No había ningún Jupyter Notebook en ejecución.
call conda deactivate

REM -------------------------------------------------------------------
REM  Paso 2. Borrar el entorno del laboratorio
REM -------------------------------------------------------------------
echo.
echo ===== Paso 2. Borrar el entorno %ENV_NAME% =====
choice /C SN /M "¿Borrar el entorno %ENV_NAME%"
if errorlevel 2 goto :fin
call conda env remove -n %ENV_NAME% -y
if errorlevel 1 goto :error
echo Entorno %ENV_NAME% borrado.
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
