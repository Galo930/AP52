#!/bin/bash

if [[ ! -f "precipitaciones.txt" ]]; then
    echo "Error: El fichero precipitaciones.txt no existe."
    exit 1
fi

dias=("Lunes" "Martes" "Miércoles" "Jueves" "Viernes" "Sábado" "Domingo")
indice=0

echo "Días que no llovió:"
echo "-------------------"


while read -r linea; do
    lluvia=$(echo $linea | awk '{print $2}')

    if [ "$lluvia" == "0" ]; then
    
        echo "${dias[$((indice % 7))]}"
    fi
    
    ((indice++))
done < precipitaciones.txt