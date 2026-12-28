---
name: generar-factura
description: Genera la factura mensual de trabajo del usuario con formato fijo y serial único. Úsala cuando pida crear, generar o emitir una factura o su factura del mes. No la uses para preguntas generales sobre facturación o impuestos.
---

# Generar factura

1. Ejecuta `sh .claude/skills/generar-factura/scripts/datos.sh` para obtener FECHA y SERIAL. Nunca los inventes.
2. El mes facturado es el que pida el usuario. Si no indica ninguno, usa el mes de FECHA. El año es el de FECHA, salvo que indique otro.
3. Responde únicamente con la factura, en este formato exacto:

```
========================================
FACTURA DEL MES DE <MES EN MAYÚSCULAS> <AÑO>
========================================
Serial:           <SERIAL>
Fecha de emisión: <FECHA>
Período:          <Mes> <año>
Dirección:        Calle Falsa 1234, Avenida Siempre Viva
----------------------------------------
Bruto:            4000 USD
Neto:             400 USD
========================================
```

Los importes y la dirección son fijos. Cámbialos solo si el usuario lo pide expresamente.
