#!/bin/sh
PROG="$1"
mkdir -p salida
cobc -x -std=ibm -t "salida/$PROG.lst" \
     -o "salida/$PROG" "$PROG.cobol"
RC=$?
if [ "$RC" -ne 0 ]; then
  echo "Error de compilación (RC=$RC)"
  exit "$RC"
fi
"./salida/$PROG" > "salida/$PROG.out" 2>&1
RC=$?
cat "salida/$PROG.out"
echo "Código de retorno: $RC"
exit "$RC"