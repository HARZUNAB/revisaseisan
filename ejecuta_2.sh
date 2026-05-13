#!/usr/bin/bash
echo -e "\n***** Comenzando la revisión *****"
python3 /home/hriquelmez/Revision_Local/revisaselect_2.py
python3 /home/hriquelmez/Revision_Local/revisacollect_2.py

archivo="excluidos.txt"
# Verifica si el archivo NO está vacío
if [[ -s "$archivo" ]]; then
    echo -e "\n***** Revisando excluidos *****"
    python3 /home/hriquelmez/Revision_Local/revisaexcluidos_2.py
    nombre_archivo="excluidos.txt"
    salida="excluidos.csv"
    python3 /home/hriquelmez/Revision_Local/repetidosexclu_2.py excluidos.csv salida_collect.csv
    echo $archivo
else
    #echo "El archivo '$archivo' no existe."
    rm excluidos.txt
    rm excluidostmp1.txt
    echo -e "\n¡¡¡ No se excluyeron eventos del select.out !!!"
fi
echo -e "\n***** Revisando repetidos *****"
python3 /home/hriquelmez/Revision_Local/repetidos_2.py salida_collect.csv
echo -e "\n***** Procesando archivo .csv *****"
python3 /home/hriquelmez/Revision_Local/generajson_2.py salida_collect.csv seisan
rm newcollect.txt
rm cabeceras.txt

respuesta=""
while [ "$respuesta" != "S" -a "$respuesta" != "s" -a "$respuesta" != "N" -a "$respuesta" != "n" ]
do
    read -p "¿Desea plotear eventos? S/N : " -n1 respuesta
    if [ "$respuesta" != "S" -a "$respuesta" != "s" -a "$respuesta" != "N" -a "$respuesta" != "n" ]; then
        echo -e "\n¡¡¡ Ingrese opcion valida !!!"
        respuesta=""
    fi
done
if [ "$respuesta" = "S" -o "$respuesta" = "s" ]; then
    echo -e "\n***** Se mostrarán mapas de perfil y planta *****"
    ls file*.json > listado.txt
    while IFS= read -r linea
    do
        python3 /home/hriquelmez/Revision_Local/plotear_2.py "$linea" seisan
    done < listado.txt
    rm listado.txt
    echo -e "\nHemos terminado"
elif [ "$respuesta" = "N" -o "$respuesta" = "n" ]; then
    echo -e "\nHasta pronto"
fi
