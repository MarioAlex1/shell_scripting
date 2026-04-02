#!/bin/bash

LOG="monitoramento.log"

CPU=$(LC_ALL=C awk '/^cpu / {usage=($2+$4)*100/($2+$4+$5)} END {print usage}' /proc/stat)
MEM=$(free | awk '/Mem/ {print ($3/$2) * 100.0}' | sed 's/,/./g')
DISCO=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

echo "----- $(date) -----" >> $LOG
echo "CPU: $CPU%" >> $LOG
echo "Memoria: $MEM%" >> $LOG
echo "Disco: $DISCO%" >> $LOG

if (( $(echo "$CPU > 80" | bc -l) )); then
    echo "ALERTA: CPU alta!" >> $LOG
fi

if (( $(echo "$MEM > 80" | bc -l) )); then
    echo "ALERTA: Memoria alta!" >> $LOG
fi

if [ $DISCO -gt 80 ]; then
    echo "ALERTA: Disco cheio!" >> $LOG
fi
