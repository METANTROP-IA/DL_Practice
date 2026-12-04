# DL Practice: Laboratorio de Deep Learning (HCIA-AI)

Cuaderno de Jupyter en español con el experimento 3 de la guía *Deep Learning Lab Guide* de Huawei **HCIA-AI V4.0**: una red neuronal totalmente conectada hecha desde cero con NumPy, entrenada con el dataset MNIST y comparando los optimizadores SGD, Momentum, AdaGrad y Adam. El cuaderno sigue las secciones de la guía, con el texto y los comentarios del código traducidos.

Además, la sección **1.4** (que no está en la guía) usa la red entrenada para reconocer dígitos escritos a mano: mide su precisión con el conjunto de prueba, muestra sus aciertos y errores, reconoce un dígito que dibujas con el mouse y lee un número escrito a mano en una foto.

Incluye el código, los datos, fotos de ejemplo y scripts `.bat` para instalar el entorno en Windows con doble clic.

## Instalación (Windows 10/11)

Requisito: tener **Miniforge** instalado. Si no lo tienes:

```
winget install -e --id CondaForge.Miniforge3
```

1. Instala Git, abre una terminal nueva y clona el repositorio:

   ```
   winget install -e --id Git.Git
   git clone https://github.com/METANTROP-IA/DL_Practice.git
   ```

2. Haz doble clic en `01_Instalar_Entorno.bat`. Crea el entorno `entorno_hcia_dl` con Python 3.12, instala PyTorch, comprueba la instalación, instala las librerías de la guía y las del lienzo para dibujar dígitos, y abre `DL.ipynb` en Jupyter Notebook.

3. En Jupyter, ejecuta las celdas en orden (menú *Run → Run All Cells*). Todo el cuaderno tarda alrededor de un minuto. La primera vez, `load_mnist` convierte los archivos `.gz` en `mnist.pkl`; después ya no hace falta.

## Uso

| Archivo | Qué hace |
|---|---|
| `01_Instalar_Entorno.bat` | Crea el entorno, instala todo y abre `DL.ipynb` en Jupyter Notebook |
| `03_Iniciar_Jupyter.bat` | Abre `DL.ipynb` en Jupyter Notebook |
| `02_Detener_Jupyter.bat` | Cierra Jupyter Notebook (guarda tus cuadernos antes) |
| `04_Desinstalar_Entorno.bat` | Borra el entorno `entorno_hcia_dl`. No toca Miniforge ni tus otros entornos |

Mantén los `.bat`, `DL.ipynb` y las carpetas `MNIST` y `ejemplos` juntos: el cuaderno carga el código y los datos de `MNIST/` y las fotos de `ejemplos/`.

## Contenido

```
DL_Practice/
├── 01_Instalar_Entorno.bat       Scripts de Windows (ver "Uso")
├── 02_Detener_Jupyter.bat
├── 03_Iniciar_Jupyter.bat
├── 04_Desinstalar_Entorno.bat
├── DL.ipynb                      Cuaderno en español: secciones 1 a 1.3 de la guía y 1.4 de aplicación
├── README.md
├── ejemplos/
│   ├── codigo_postal.jpg         Foto de ejemplo: un código postal escrito a mano
│   └── digitos_0_a_9.jpg         Foto de ejemplo: los dígitos del 0 al 9 escritos a mano
└── MNIST/
    ├── train_mnist.py            Programa principal (la misma práctica, como script)
    ├── load_mnist.py             Carga del dataset
    ├── multi_layer_net.py        Red neuronal multicapa
    ├── layers.py                 Capas: Affine, ReLU, Sigmoid, SoftmaxWithLoss...
    ├── optimizer.py              SGD, Momentum, Nesterov, AdaGrad, RMSprop, Adam
    ├── gradient.py               Gradiente numérico
    ├── functions.py              Funciones de activación y de pérdida
    ├── util.py                   Suavizado de curvas y utilidades
    ├── *-ubyte.gz                Dataset MNIST (60 000 imágenes de entrenamiento, 10 000 de prueba)
    ├── mnist.pkl                 Se crea solo la primera vez que se cargan los datos (no se sube a GitHub)
    └── modelo_mnist.npz          Red entrenada que guarda la sección 1.4.4 (no se sube a GitHub)
```

## Comandos de los scripts (instalación manual)

Estos son los comandos que ejecuta cada `.bat`, en el mismo orden. Puedes escribirlos tú mismo en **Miniforge Prompt** (Windows) o en una terminal (Linux, macOS), desde la carpeta del repositorio.

### `01_Instalar_Entorno.bat`: instalar el entorno

#### Instalar Miniforge (solo si no lo tienes; el script no lo instala)
```
winget install -e --id CondaForge.Miniforge3
```

#### Activar conda
Abre **Miniforge Prompt** desde Inicio. El script hace lo mismo en su ventana con:
```
"%USERPROFILE%\miniforge3\Scripts\activate.bat" "%USERPROFILE%\miniforge3"
```

#### Ver si el entorno ya existe y con qué versión de Python
```
conda env list
conda run -n entorno_hcia_dl python --version
```

#### Borrar el entorno (solo si ya existe con otra versión de Python)
```
conda env remove -n entorno_hcia_dl -y
```

#### Crear un entorno con Python 3.12
```
conda create -n entorno_hcia_dl python=3.12 -y
```

#### Ver todos los entornos
```
conda env list
```

#### Activar el entorno
```
conda activate entorno_hcia_dl
```

#### Verificar la versión de Python
```
python --version
```

#### Instalar PyTorch
```
pip3 install torch torchvision
```

#### Verificar la instalación de PyTorch
```
python -c "import torch;print(torch.__version__)"
```
Si se muestra el número de versión (por ejemplo, `2.15.0+cpu`), la instalación es correcta.

#### Instalar easydict
```
pip install easydict
```

#### Instalar las librerías de la guía
```
pip install numpy
pip install matplotlib
```

#### Instalar Jupyter Notebook
```
pip install notebook
```

#### Instalar las librerías del lienzo para dibujar dígitos (sección 1.4.6)
```
pip install ipywidgets
pip install ipycanvas
```

#### Comprobar que las librerías se importan
```
python -c "import torch, torchvision, easydict, numpy, matplotlib, notebook, ipywidgets, ipycanvas; print('torch', torch.__version__); print('torchvision', torchvision.__version__); print('numpy', numpy.__version__); print('matplotlib', matplotlib.__version__); print('notebook', notebook.__version__); print('ipywidgets', ipywidgets.__version__); print('ipycanvas', ipycanvas.__version__)"
```

#### Comprobar que el código de la práctica se importa
```
cd MNIST
python -c "import load_mnist, multi_layer_net, optimizer, util; print('Codigo de la practica: OK')"
cd ..
```

#### Ejecutar Jupyter Notebook
```
jupyter notebook DL.ipynb
```

#### Desactivar el entorno (al cerrar Jupyter)
```
conda deactivate
```

### `03_Iniciar_Jupyter.bat`: abrir Jupyter Notebook
```
conda activate entorno_hcia_dl
jupyter notebook DL.ipynb
conda deactivate
```
El último comando se ejecuta cuando cierras Jupyter.

### `02_Detener_Jupyter.bat`: cerrar Jupyter Notebook
Presiona `Ctrl + C` en la ventana donde corre Jupyter, o ejecuta desde otra ventana:
```
conda activate entorno_hcia_dl
python -c "from jupyter_server.serverapp import list_running_servers as l, shutdown_server as d; s = list(l()); r = [d(x) for x in s]; [print('  ', x['url'], 'detenido' if ok else 'no respondio') for x, ok in zip(s, r)]; raise SystemExit(3 if not s else (0 if all(r) else 4))"
conda deactivate
```

### `04_Desinstalar_Entorno.bat`: borrar el entorno
Primero detén Jupyter (comandos del apartado anterior) y después:
```
conda env remove -n entorno_hcia_dl -y
```

### Ejecutar la práctica sin Jupyter
```
conda activate entorno_hcia_dl
cd MNIST
python train_mnist.py
```

## Notas

- En Windows, `pip3 install torch torchvision` instala la versión de PyTorch para CPU (la versión termina en `+cpu`), igual que en la guía. El experimento solo usa NumPy, así que no necesita GPU.
- En Linux, ese mismo comando descarga la versión con CUDA, que pesa varios GB. Para instalar la de CPU: `pip3 install torch torchvision --index-url https://download.pytorch.org/whl/cpu`
- Para usar una GPU NVIDIA, cambia el comando de PyTorch por el que indica [pytorch.org](https://pytorch.org/get-started/locally/) para tu versión de CUDA.
- `mnist.pkl` y `modelo_mnist.npz` no se suben al repositorio (están en `.gitignore`): el cuaderno los genera al ejecutarse.
- Las fotos de `ejemplos/` se generaron por computadora, imitando trazos a mano con plumón sobre papel; no son imágenes de MNIST. Para probar con tu propia letra, sigue las instrucciones del final de la sección 1.4.7 del cuaderno.
- Si el lienzo de la sección 1.4.6 no aparece, recarga la página del navegador y vuelve a ejecutar la celda.

## Créditos

El experimento, el código y la guía provienen de *HCIA-AI V4.0 Deep Learning Lab Guide* de Huawei Technologies Co., Ltd., a quien pertenecen los derechos de ese material. La traducción y la sección 1.4 son de este repositorio. El dataset MNIST es de Yann LeCun, Corinna Cortes y Christopher J. C. Burges.
