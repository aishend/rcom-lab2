#!/bin/bash
# Captura pacotes como o Wireshark, mas pelo terminal (da para fazer por ssh)
# Uso: sudo bash captura.sh <nome> [segundos] [interface]
#   ex.: sudo bash captura.sh exp3_ping_tux13 30
#        sudo bash captura.sh exp3_tux14_e2 30 if_e2

cd "$(dirname "$0")"

if [ -z "$1" ]; then
    echo "Usage: $0 <name> [seconds] [interface]"
    exit 1
fi

NOME=$1
SEGUNDOS=${2:-20}
IFACE=${3:-if_e1}

# o dumpcap e o programa que o Wireshark usa por baixo para capturar
# escrevemos para o stdout (-w -) e e o bash que cria o ficheiro, porque o dumpcap
# nao tinha permissao para o criar na pasta
dumpcap -q -i $IFACE -a duration:$SEGUNDOS -w - > $NOME.pcapng

echo "Saved $NOME.pcapng"
