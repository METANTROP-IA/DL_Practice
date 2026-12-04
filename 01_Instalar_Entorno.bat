@echo off
setlocal

REM Guarda la página de códigos actual y cambia a UTF-8 para que se vean los acentos
for /f "tokens=2 delims=:." %%a in ('chcp') do set "CP_ORIGINAL=%%a"
chcp 65001 >nul

title Instalación del entorno de Deep Learning - HCIA-AI

REM ===================================================================
REM  INSTALACIÓN DEL ENTORNO DE DEEP LEARNING - HCIA-AI
REM  Requisito: Miniforge ya instalado.
REM
REM  1. Crea el entorno entorno_hcia_dl con Python 3.12
REM  2. Instala PyTorch: pip3 install torch torchvision
REM  3. Comprueba PyTorch e instala easydict
REM     (HCIA-AI V4.0 Environment Setup Guide, pasos 1.3.1 y 1.3.2)
REM  4. Instala las librerías de la guía de Deep Learning, Jupyter y las
REM     del lienzo para dibujar dígitos (sección 1.4 del cuaderno)
REM  5. Abre DL.ipynb en Jupyter Notebook
REM
REM  Uso: deja este archivo junto a DL.ipynb y la carpeta MNIST, y haz
REM  doble clic. Después, para trabajar usa 03_Iniciar_Jupyter.bat y
REM  02_Detener_Jupyter.bat.
REM ===================================================================

REM Nombre del entorno y versión de Python
set "ENV_NAME=entorno_hcia_dl"
set "PY_VERSION=3.12"

REM -------------------------------------------------------------------
REM  Buscar Miniforge y activar conda en esta ventana
REM  Equivale a abrir "Miniforge Prompt" desde Inicio.
REM -------------------------------------------------------------------
echo.
echo ===== Buscar Miniforge =====
set "MF="
REM Si este archivo se ejecuta desde Miniforge Prompt, se usa esa instalación
if defined CONDA_EXE for %%i in ("%CONDA_EXE%") do for %%j in ("%%~dpi..") do if exist "%%~fj\Scripts\activate.bat" set "MF=%%~fj"
REM Si no, se busca en las carpetas de instalación habituales
for %%d in ("%USERPROFILE%\miniforge3" "%LOCALAPPDATA%\miniforge3" "%ProgramData%\miniforge3" "%SystemDrive%\miniforge3") do (
    if not defined MF if exist "%%~d\Scripts\activate.bat" set "MF=%%~d"
)
if not defined MF (
    echo ERROR: no se encontró Miniforge.
    echo Instálalo con este comando y vuelve a ejecutar este archivo:
    echo     winget install -e --id CondaForge.Miniforge3
    goto :error
)
echo Miniforge: %MF%
call "%MF%\Scripts\activate.bat" "%MF%"
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Crear un entorno con Python 3.12
REM  Si el entorno ya existe con Python 3.12, se usa el que está.
REM  Si existe con otra versión, pregunta si se borra para crearlo
REM  de nuevo.
REM -------------------------------------------------------------------
echo.
echo ===== Crear el entorno %ENV_NAME% con Python %PY_VERSION% =====
call conda env list | findstr /I /R /C:"^%ENV_NAME% " >nul
if errorlevel 1 goto :crear_entorno

call conda run -n %ENV_NAME% python --version | findstr /L /C:"Python %PY_VERSION%." >nul
if not errorlevel 1 (
    echo El entorno %ENV_NAME% ya existe con Python %PY_VERSION%. Se usará el que está.
    goto :entorno_listo
)

echo El entorno %ENV_NAME% ya existe, pero tiene otra versión de Python.
choice /C SN /M "¿Borrarlo y crearlo de nuevo con Python %PY_VERSION%"
if errorlevel 2 goto :cancelado
call conda env remove -n %ENV_NAME% -y
if errorlevel 1 goto :error

:crear_entorno
call conda create -n %ENV_NAME% python=%PY_VERSION% -y
if errorlevel 1 goto :error

:entorno_listo

REM -------------------------------------------------------------------
REM  Ver todos los entornos
REM -------------------------------------------------------------------
echo.
echo ===== Entornos disponibles =====
call conda env list

REM -------------------------------------------------------------------
REM  Activar el entorno
REM -------------------------------------------------------------------
echo.
echo ===== Activar el entorno %ENV_NAME% =====
call conda activate %ENV_NAME%
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Verificar la versión de Python
REM -------------------------------------------------------------------
echo.
echo ===== Versión de Python =====
python --version

REM -------------------------------------------------------------------
REM  Instalar PyTorch
REM  En Windows instala la versión para CPU, como en la guía.
REM  Para usar una GPU NVIDIA, cambia esta línea por el comando con
REM  CUDA que indica https://pytorch.org/get-started/locally/
REM -------------------------------------------------------------------
echo.
echo ===== Instalar PyTorch =====
echo Son varios cientos de MB: puede tardar unos minutos.
pip3 install torch torchvision
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Step 2. Check whether PyTorch is installed successfully
REM  Si se muestra el número de versión, la instalación es correcta.
REM -------------------------------------------------------------------
echo.
echo ===== Verificar la instalación de PyTorch =====
python -c "import torch;print(torch.__version__)"
if errorlevel 1 (
    echo PyTorch no se pudo importar.
    goto :error
)
echo Se mostró el número de versión: PyTorch se instaló correctamente.

REM -------------------------------------------------------------------
REM  1.3.2 Installing Other Tool Libraries
REM -------------------------------------------------------------------
echo.
echo ===== Instalar easydict =====
pip install easydict
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Instalar las librerías de la guía de Deep Learning
REM  La práctica de MNIST usa NumPy para la red y Matplotlib para
REM  dibujar la curva de pérdida.
REM -------------------------------------------------------------------
echo.
echo ===== Instalar las librerías de la guía =====
pip install numpy
if errorlevel 1 goto :error
pip install matplotlib
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Instalar Jupyter Notebook
REM  Se instala con pip, igual que lo demás, para no mezclar paquetes
REM  de conda y de pip en el mismo entorno.
REM -------------------------------------------------------------------
echo.
echo ===== Instalar Jupyter Notebook =====
pip install notebook
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Instalar las librerías del lienzo para dibujar dígitos
REM  Las usa la sección 1.4.6 del cuaderno, que no está en la guía.
REM -------------------------------------------------------------------
echo.
echo ===== Instalar ipywidgets e ipycanvas =====
pip install ipywidgets
if errorlevel 1 goto :error
pip install ipycanvas
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Comprobar que todo se importa, incluido el código de la práctica
REM -------------------------------------------------------------------
echo.
echo ===== Comprobar las librerías =====
python -c "import torch, torchvision, easydict, numpy, matplotlib, notebook, ipywidgets, ipycanvas; print('torch', torch.__version__); print('torchvision', torchvision.__version__); print('numpy', numpy.__version__); print('matplotlib', matplotlib.__version__); print('notebook', notebook.__version__); print('ipywidgets', ipywidgets.__version__); print('ipycanvas', ipycanvas.__version__)"
if errorlevel 1 goto :error

if not exist "%~dp0MNIST\multi_layer_net.py" (
    echo No se encontró la carpeta MNIST junto a este archivo. Se omite la prueba del código.
    goto :abrir_jupyter
)
pushd "%~dp0MNIST"
python -c "import load_mnist, multi_layer_net, optimizer, util; print('Codigo de la practica: OK')"
if errorlevel 1 (
    popd
    goto :error
)
popd

:abrir_jupyter
REM -------------------------------------------------------------------
REM  Ejecutar Jupyter Notebook
REM -------------------------------------------------------------------
echo.
echo ===== Ejecutar Jupyter Notebook =====
echo Se abrirá en el navegador. No cierres esta ventana mientras uses Jupyter.
echo Para detenerlo, ejecuta 02_Detener_Jupyter.bat o presiona Ctrl + C aquí.
echo Si Windows pregunta si quieres terminar el trabajo por lotes, contesta N.
cd /d "%~dp0"
if exist "DL.ipynb" (
    jupyter notebook DL.ipynb
) else (
    jupyter notebook
)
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

:cancelado
echo.
echo Instalación cancelada. El entorno no se modificó.
set "CODIGO=1"
goto :salir

:fin
REM Desactivar el entorno
call conda deactivate
echo.
echo Listo.
set "CODIGO=0"

:salir
echo.
echo Presiona cualquier tecla para cerrar . . .
pause >nul
REM Restaura la página de códigos original de la consola
chcp %CP_ORIGINAL% >nul
exit /b %CODIGO%
