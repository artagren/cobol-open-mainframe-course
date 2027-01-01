# Enunciado:  Compara los dos programas cómo se definen las tablas (ASCENDING KEY), cómo se cargan desde ACCTREC y en qué se diferencian SEARCH y SEARCH ALL.

## Respuesta
- SRCHSER utiliza `SEARCH` haciendo que se recorra la tabla uno a uno.
- SRCHBIN usa `SEARCH ALL` haciendo una búsqueda binaria por `ACCT-NO`, con la tabla definida con _ASCENDING KEY_ estando ya ordenada.
- Ambos cargan la tabla igual, es decir, leyendo ACCTREC registro a registro.