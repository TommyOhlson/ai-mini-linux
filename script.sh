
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
echo "[*] --- Användare med aktivt shell ---"
cat /etc/passwd | grep sh$

printf "\n"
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

echo "[*] --- Datorn du kör på enligt inxi ---"
echo "Om inxi inte är installerat på din Debian-dator kan jag att göra det åt dig (du kommer behöva SUDO-password)"

if ! command -v inxi >/dev/null 2>&1; then #om inxi ej hittas > till dev/null. std err 2 skickas också dit med 2>&1 = ej utskrift
    echo "inxi är inte installerat."
   
    read -rp "Ska vi installera det åt dig? Y/N " answer
    
 	if [[ "${answer,,}" == "y" ]]; then 
        	echo "Jag installerar"
       		sudo apt update
        	sudo apt install -y inxi
 	else 
		echo  "Jag installerar inte"
 	fi
     
fi

if command -v inxi >/dev/null 2>&1; then
    echo "Vi kör inxi "
    inxi -F
fi 

printf "\n"
printf "\n"
echo "[*] --- Komputerliebe enligt hostnamectl "
printf "\n"
hostnamectl
printf "\n"
printf "\n"

echo "Lite IP-information:"
ip -br address #-br = brief
printf "\n"
printf "\n"

echo "Nu får du lite koll på ditt diskutrymme: (df -h)"
df -h

printf "\n"
printf "\n"

echo "Du kanske vill se vilka resurser som är igång med hjälp av top (som körs en gång)? Här är de 10 som kör tar mest cpu-tid:"
top -b -n 1 -o %CPU | head -n 17


printf "\n"
printf "\n"
echo "Såhär länge har systemet varit igång (uptime)"
uptime
printf "\n"
printf "\n"
echo "[*] --- Inloggade användare ---"
w

printf "\n"
printf "\n"
echo "[*] --- TOP 10 RAM-processer ---"
ps aux --sort=-%mem | head -n 11
printf "\n"
printf "\n"

echo "[*] --- Tjänster som har misslyckats ---"
systemctl --failed

printf "\n"
printf "\n"

echo "[*] --- Medlemmar i sudo-gruppen ---"
getent group sudo

printf "\n"
printf "\n"

echo "I den här katalogen står du:"
pwd

printf "\n"
printf "\n"

echo "De här filerna och katalogerna finns där"
ls -la

echo "Nu är jag trött. Jag går hem"
cd $HOME
exec bash #Startar en ny bash-session från ~ skriv exit så kommer du tillbaka till den gamla
