
#!/bin/bash

#Detta script visar lite kul systeminformation.
#Author: Tommy Olsson, CS26, Frns Schartau
#Last update: 2026-12-08

set -o pipefail #bättre felhantering i pipelines
clear

echo "********************************"
echo "*******SYSTEMINFO - LINUX*******"
echo "*********Hacka på bara*********"
echo "********************************"
printf "\n"
echo "Datorns system,kernel, namn, modell etc (uname -a)"

uname -a
printf  "\n"
printf "\n"
echo "CPU enligt lscpu"
lscpu | grep "Model name" | sed 's/Model name:[[:space:]]*/CPU: /'
printf  "\n"
printf "\n"
echo "Fritt och totalt minne:"
free -h | awk '/^Mem:/{printf "RAM: %s av totalt: %s\n", $3, $2}' 
printf "\n"
printf "\n"

echo "---------------MITT SKIT--------------"

echo "[*] --- inxi ---"

if command -v inxi >/dev/null 2>&1; then
    inxi -F
else
    echo "inxi is unavailable."
fi

printf "\n"
printf "\n"
echo "Nu får du lite koll på ditt diskutrymme: (df -h)"
df -h

printf "\n"
printf "\n"

echo "Aggregate system activity (vmstat):"
vmstat


printf "\n"
printf "\n"
echo "Såhär länge har systemet varit igång (uptime)"
uptime
printf "\n"
printf "\n"

echo "[*] --- Tjänster som har misslyckats ---"
systemctl --failed

printf "\n"
printf "\n"
