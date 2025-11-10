#!/usr/bin/env bash
set -euo pipefail

SRC=ejemplo.py
OUT=out.ll

if [ -f pyast_llvmir.py ]; then
    echo "Usando pyast_llvmir.py para generar $OUT"
    python3 pyast_llvmir.py "$SRC" > "$OUT"
elif [ -f py2llvmlite.py ]; then
    echo "Usando py2llvmlite.py para generar $OUT"
    python3 py2llvmlite.py "$SRC" > "$OUT"
elif [ -f llvm.py ]; then
    echo "Usando llvm.py para generar $OUT"
    python3 llvm.py "$SRC" > "$OUT"
else
    echo "No se encontró generador de IR (pyast_llvmir.py, py2llvmlite.py o llvm.py)." >&2
    exit 1
fi

echo "Compilando $OUT con runtime.c..."
clang "$OUT" runtime.c -O2 -o prog

echo "Ejecutando ./prog"
./prog
