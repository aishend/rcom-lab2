#!/bin/bash
# Captura pacotes como o Wireshark, mas pelo terminal (da para fazer por ssh)
# Uso: sudo bash captura.sh <nome> [segundos] [interface] [bytes por pacote]
#   ex.: sudo bash captura.sh exp3_ping_tux13 30
#        sudo bash captura.sh exp3_tux14_e2 30 if_e2
#        sudo bash captura.sh exp6_grande_tux13 40 if_e1 128   (so os cabecalhos, para downloads grandes)

cd "$(dirname "$0")"

if [ -z "$1" ]; then
    echo "Usage: $0 <name> [seconds] [interface]"
    exit 1
fi

NOME=$1
SEGUNDOS=${2:-20}
IFACE=${3:-if_e1}
# se der o 4o argumento so guardamos os primeiros bytes de cada pacote (os cabecalhos)
BYTES=${4:+-s $4}

# o dumpcap e o programa que o Wireshark usa por baixo para capturar
# escrevemos para o stdout (-w -) e e o bash que cria o ficheiro, porque o dumpcap
# nao tinha permissao para o criar na pasta
dumpcap -q -i $IFACE $BYTES -a duration:$SEGUNDOS -w - > $NOME.pcapng

echo "Saved $NOME.pcapng"
