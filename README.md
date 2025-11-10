Descripción

Este repositorio contiene un generador de LLVM IR (subconjunto didáctico), un runtime en C y un ejemplo de programa. El objetivo de la entrega es que el evaluador pueda reproducir la generación del IR, compilarlo con `clang` junto al runtime y ejecutar el binario.

Contenido del paquete

- runtime.c           — funciones de runtime llamadas desde el código generado.
- pyast_llvmir.py     — generador de LLVM IR basado en `llvmlite` (requiere `llvmlite` para ejecutarse).
- ejemplo.py          — programa de ejemplo que suma enteros y muestra salida.
- build.sh            — script auxiliar para generar `out.ll`, compilar y ejecutar.
- out.ll              — archivo LLVM IR de respaldo (permite compilar sin `llvmlite`).
- salida_full.txt     — captura de la verificación (salida del binario).
- entrega_compiladores.zip — paquete listo para entregar.

Requisitos mínimos para ejecutar

- Python 3
- clang (para compilar el .ll con `runtime.c`)

Instalación opcional de `llvmlite` (recomendado para regenerar `out.ll` desde `ejemplo.py`)

Es recomendable usar un entorno virtual para instalar `llvmlite`:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install llvmlite
```

Generar IR, compilar y ejecutar (pasos reproducibles)

1) (Opcional) Generar `out.ll` desde el ejemplo (requiere `llvmlite`):

```bash
python3 pyast_llvmir.py ejemplo.py > out.ll
```

2) Compilar con `clang` enlazando `runtime.c`:

```bash
clang out.ll runtime.c -O2 -o prog
```

3) Ejecutar el binario:

```bash
./prog
```

Salida esperada

El ejemplo incluido calcula la suma de 1..5 y debería imprimir:

```
Out: 15
```

Uso del script `build.sh`

Si prefiere un único comando, `build.sh` automatiza la generación, compilación y ejecución:

```bash
chmod +x build.sh
./build.sh
```


Instrucciones de verificación rápida para el evaluador

1) Descomprimir el paquete (si corresponde) y moverse al directorio:

```bash
unzip entrega_compiladores.zip -d entrega_dir
cd entrega_dir
```

2) Compilar y ejecutar (usa el `out.ll` incluido si no desea instalar dependencias):

```bash
clang out.ll runtime.c -O2 -o prog
./prog
```

3) Comprobar que la salida contiene `Out: 15`.

