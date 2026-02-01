#!/bin/bash
acum=0
while read linea
do
    nombre=`echo $linea | awk '{print $1}'`
    unidades=`echo $linea | awk '{print $2}'`
    precio=`echo $linea | awk '{print $3}'`

    if [ $unidades -lt 10 ]; then
        echo "Quedan poc@s $nombre"
    fi
    acum=$((acum+(unidades*precio)))
done < stock.txt
echo $acum