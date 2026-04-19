#!/bin/bash

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}========================================"
echo -e "   HERRAMIENTA DE RECONOCIMIENTO RED"
echo -e "========================================${NC}"

# 1. Obtener la IP local de forma más segura
# Usamos 'hostname -I' y tomamos solo la primera IP
LOCAL_IP=$(hostname -I | awk '{print $1}')

if [ -z "$LOCAL_IP" ]; then
    echo -e "${RED}[!] Error: No se detectó conexión a internet.${NC}"
    exit 1
fi

# 2. Construir el rango (ej: de 192.168.1.15 a 192.168.1.0/24)
IP_RANGE=$(echo $LOCAL_IP | cut -d. -f1-3)".0/24"

echo -e "${GREEN}[+] Tu IP local: $LOCAL_IP"
echo -e "[+] Escaneando rango: $IP_RANGE${NC}\n"

# 3. Escaneo de hosts activos
echo -e "${BLUE}[*] Buscando dispositivos... (esto puede tardar unos segundos)${NC}"
nmap -sn $IP_RANGE | grep "Nmap scan report" | awk '{print "ID: " $NF}'

# 4. Escaneo de puertos en esos hosts
echo -e "\n${RED}[!] Escaneando puertos abiertos en la red...${NC}"
# Escaneamos solo los 20 puertos más comunes para que sea rápido
nmap -F $IP_RANGE | grep -E "Nmap scan report|open"

echo -e "\n${BLUE}========================================${NC}"