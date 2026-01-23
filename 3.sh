#!/bin/bash

if [[ ! -f "precipitaciones.txt" ]]; then
    echo "Error: El fichero precipitaciones.txt no existe."
    exit 1
fi

awk '
{
    suma += $2;    
    contador++;     
}
END {
    if (contador > 0) {
        media = suma / contador;
        printf "La media de precipitaciones es de %.2f litros.\n", media
    } else {
        print "El archivo está vacío."
    }
}' precipitaciones.txt