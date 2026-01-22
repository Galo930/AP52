#!/bin/bash
Pares=0
Impares=0
while read numero; do
    div=$(( numero % 2 )) 
    if (( div == 0 ));then
        (( Pares++ ))
    else
        (( Impares++ ))
    fi
done < numeros.txt
echo "Los pares son $Pares"
echo "Los impares son $Impares"