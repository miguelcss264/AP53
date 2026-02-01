#!/bin/bash

usuario=$1

while read linea
do
    nombre=`echo $linea | awk '{print $1}'`


done < accesos.txt
