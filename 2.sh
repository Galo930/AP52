#!/bin/bash

if [[ ! -f "listado.txt" ]]; then
    echo "Error: El archivo listado.txt no existe."
    exit 1
fi

echo "Procesando datos..."
echo "-------------------------------"

awk '
{
    if ($2 == "Linux") {
        user_linux++
        proc_linux += $3
    } else if ($2 == "Windows") {
        user_windows++
        proc_windows += $3
    }
}
END {
    printf "Usuarios Linux: %d - Total procesos: %d\n", user_linux, proc_linux
    printf "Usuarios Windows: %d - Total procesos: %d\n", user_windows, proc_windows
}' listado.txt