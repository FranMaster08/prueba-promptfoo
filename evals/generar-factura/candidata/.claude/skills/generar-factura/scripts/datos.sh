#!/bin/sh
# Imprime la fecha de generación y un serial único.
printf 'FECHA=%s\n' "$(date +%d/%m/%Y)"
printf 'SERIAL=FAC-%s-%s\n' "$(date +%Y%m%d)" "$(od -An -N4 -tx1 /dev/urandom | tr -d ' \n' | tr 'a-f' 'A-F')"
