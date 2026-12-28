#!/bin/sh
# Pruebas deterministas de generar-factura: no llaman a ningún modelo.
# Uso:  sh evals/generar-factura/00-scripts.sh [resultados.json]
cd "$(dirname "$0")/../.." || exit 1
SCRIPT=.claude/skills/generar-factura/scripts/datos.sh
N=200

# A. El script solo: formato, fecha y seriales sin repetir
out=$(i=0; while [ $i -lt $N ]; do sh $SCRIPT || exit 1; i=$((i+1)); done) || { echo "FAIL: el script terminó con error"; exit 1; }
fechas=$(printf '%s\n' "$out" | grep -cE '^FECHA=[0-9]{2}/[0-9]{2}/[0-9]{4}$')
series=$(printf '%s\n' "$out" | grep -cE '^SERIAL=FAC-[0-9]{8}-[0-9A-F]{8}$')
repetidos=$(printf '%s\n' "$out" | grep '^SERIAL=' | sort | uniq -d | wc -l | tr -d ' ')
[ "$fechas" -eq $N ] && [ "$series" -eq $N ] && [ "$repetidos" -eq 0 ] ||
  { echo "FAIL script: fechas $fechas/$N, seriales $series/$N, repetidos $repetidos"; exit 1; }
echo "PASS script: $N ejecuciones, formato correcto, 0 seriales repetidos"

# C. Entre ejecuciones de un modelo (solo si se pasa un JSON de resultados)
[ -z "$1" ] && exit 0
case $1 in /*) f=$1 ;; *) f=./$1 ;; esac
node -e '
const r=require(process.argv[1]).results.results;
const v=r.flatMap(x=>String(x.response?.output).match(/FAC-\d{8}-[0-9A-F]{8}/g)||[]);
const rep=v.length-new Set(v).size;
const ok=v.length>0&&rep===0;
console.log((ok?"PASS":"FAIL")+" resultados: "+v.length+" seriales, "+rep+" repetidos");
process.exit(ok?0:1)' "$(cd "$(dirname "$f")" && pwd)/$(basename "$f")"
