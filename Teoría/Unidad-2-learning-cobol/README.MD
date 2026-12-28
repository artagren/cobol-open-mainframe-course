# Capítulo 2: COBOL Básico
---

## [Ejercicios del capítulo 2](../../Ejercicios/Unidad-2-learning-cobol/Capítulo%202/)
---

## Carácterísticas de COBOL
COBOL, es un lenguaje que se asemeja al inglés, consiguiendo así que sea más fácil de leer, entender y mantenener. Además es un estándar, es decir, **no pertenece a ninguna empresa u organización**.

Actualmente se llama "_Entreprise COBOL_" acumulando en décadas avances significativos cómo: 

- Funciones Nuevas
- Extensiones
- Mejoras de rendimiento
- Interfaces de progrmación de aplicaciones (**API**)
- Funcionamiento con técnologias modernas consiguiendo un soporte nativo con : 
    - _JSON_
    - _XML_
    - _Java_


## Sintaxis de Cobol
### Reglas de codificación y formato de referencia
COBOL, depende de las columnas por lo que las reglas de columnas deben aplicarse estrictamente. Cada ínea tiene cinco áreas, cada una con una columna de inicio y otra de fin.

El texte fuente COBOL **debe escribirse en el formato de referencia**, que consta de las áreas representadas

![](./img/formato_referencia.png)

- **Área de número de secuencia (Columnas del 1 al 6)**
Se suele dejar en blanco o se reserva para los números de secuencia de línea.

- **Área de indicador (Columna 7)**
Esta área tiene múltiples usos. Estos usos son : 
    - Línea de comentario (Con un *)
    - Línea de continuación (Con un -)
    - Línea de depuración (D o d)
    - Formato del listado fuente (Con una /)

- **Área A (Columnas del 8  al 11)**
En este área se debe empezar por alguno de los siguientes elementos : 
    - Indicadores de nivel
    - Declarativas
    - Cabeceras de división, sección y párrafo
    - Nombres de párrafo

    **IMPORTANTE:** La columna 8 es denominada como el margen A

- **Área B (Columnas del 12 al 72)**
Al igual que en el área A, este área B se debe comenzar por alguno de los siguientes elementos : 
    - Entradas, frase, sentencias y cláusulas
    - Lineas de continuación

    **IMPORTANTE:** La columna 12 es denominada como el margen B

- **Área de indetificación (Columnas del 73 al 80)**
Esta área es ignorada por el compilador, pudiendo utilizarse para aquello que el programador desee. 


### Estructura de COBOL
COBOL tiene una estructura jerárquica, funcionando de arriba abajo. Esta estructura esta formada por : 
- Divisiones
- Secciones
- Párrafos
- Frases (`sentences`)
- Sentencias (`statements`)

### Palabras reservadas de COBOL
COBOL dispone de una gran cantdad de palabras con un significado especifico para el compilador, llamadas _palabras reservadas_. Estas palabras reservadas **no pueden usarse** como nombre de variables ni tipos de datos elegidos por el programador. 

Alguna de estas palabras son : 
- `PERFORM`
- `MOVE`
- `COMPUTE`
- `IF`
- `THEN`
- `ELSE`
- `EVALUATE`
- `PICTURE`


### Sentencia (`statement`) de COBOL
Una sentencia son una serie de palabras reservadas utilizadas para cambiar el flujo de ejecución según las condiciones del momento.

Únicamente existen en la "_PROCEDURE DIVISION_", es decir en la lógica de proceso del programa. 

**Ejemplos** de sentencias :
- `IF`
- `Evaluate`
- `Perform`


### Delimitador de ámbito
Un delimitador de ámbito (_scope terminator_) puede ser explícito o implícito. 

- Explícito : El explícito marca el final de ciertas sentencias de la _PROCEDURE DIVISION_ con la palabra reservada `END-`.

    **NOTA:** Todo verbo COBOL que sea siempre condicional (`IF`, `EVALUATE`) o tenga una cláusula condicila (`COMPUTE`, `PERFORM`, `READ`) **tiene su delimitador correspondiente**.

- Implícito : El implícto es un punto (.) qe cierra el ámbito de todas las sentencias anteriores aún abiertas. 


### Frase (`sentence`) de COBOL
Una frase de COBOL es una varias sentencias seguidas de un un punto (.) que actúa como delimitador de ámbito.


### Párrafo de COBOL
Un párrafo es un nobre definido por el usuario o predefinido seguido de un punto (.). Consta de cero o más frases y es la subdivisión de una sección o divsión. 

**Ejemplo:**
```cobol
*--------------------
* División
PROCEDURE DIVISION.
*--------------------
* Párrafo
OPEN-FILES.
    * Frases
    OPEN INPUT ACCT-REC.
    OPEN OUTPUT PRINT-LINE.
```

### Sección de COBOL
Una sección es un conjunto de párrafos. Su nombre puede ser definido por el usuario o predefinid, seguido de un punto, pudiendo constar de cero o más frases. 


### Compilación de COBOL
- Compilar a objeto
```bash
cobc -c prog.cbl
```
- Compilar y enlazar
```bash
cobc -x prog.cbl # Se puede sustituir el -x por-m para módulos
```

- Compilar, enlazar y ejecutar
```bash
cobc -xj prog.cbl
./prog
```

## Divisones de COBOL
### Estructura de las diviones
- Las divisiones se subdividen en secciones.
- Las seccciones se subdividen en párrafos.
- Los párrafos se subdividen en frases.
- Las frases constan de sentencias.
- Las sentencias comienzan con _palabras reservadas_ de COBOL y puede subdividirse en _locuciones_ (`phrases`).


### Las cuatro divisiones de COBOL
#### IDENTIFICATION DIVISION
Identifia e programa con un nombre y opcionalmente aporta otros datos, como el autor o la fecha de compilación.

#### ENVIRONMENT DIVISION
Describe los aspectos del programa que dependen de entorno informático, como la configuración del equipo y sus entradas y salidas.

#### DATA DIVISION
Aquí es donde se definen kas características de los datos en una de estas secciones : 

- FILE SECTION: Define los datos usados en operaciones de entrada y salida.

- LINKAGE SECTION: Describe datos procedentes de otro programa.

- LOCAL-STORAGE SECTION: El almacenamiento se asigna cada vez que se llama a un programa y se libera cuando termina.

#### PROCEDURE DIVISION
**Es donde se hace el trabajo del programa**. En ella se situan las sentencias, que son las acciones que debe realizar. **Es necesaria** para que el programa procese los datos. Esta e divide en : 

- **Sección**: Subdivisión lógica de la lógica de proceso. Tiene una cabecesera seguida opcionalmente de uno o dos parrafos. Puede ser objeto de una sentencia `PERFORM`. Un tipo de sección son las declarativas. Estas son un conjunto de una o más secciones de propósito especial, que puedn contener cosas omo la descripción de entradas y salidas. Las declarativas se escribel al prncipio de la _PROCEDURE DIVISION_; la primera va precedida de la palabra _DECLARATIVES_ y la última seguida de _END DECLARATIVE_

- **Párrafo**: Subdivisión de una sección, procedimiento o programa. También puede ser el objeto de un programa.

- **Frase**: Serie de una o más sentencias terminada en punto.

- **Sentencia**: Acción que debe realizar el programa como sumar dos números.

- **Locución**: Pequeña parte de una sentencia.
---
