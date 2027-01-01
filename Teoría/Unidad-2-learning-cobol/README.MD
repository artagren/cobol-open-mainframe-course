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

# Capítulo 3: División de datos (DATA DIVISION)
---

## [Ejercicio del capítulo 3](../../Ejercicios/Unidad-2-learning-cobol/Capítulo%203/)

---
## Variables / Elementos de datos
En COBOL una variable también llamada como _elemento de datos_ (data item), es un nombre elegido por el programador. 

### Cómo nombrar a una variable en COBOL
Las variables en COBOL están sujetas a una serie de restricciones o reglas. Estas son: 

- No puede ser una palabra reservada de COBOL
- No puede contener espacios
- Puede contener letras, números, guiones bajos (_) y guiones (-)
- Tiene una longitud máxima de 30 caracteres
- El guion no puede ser el primer ni el último carácter
- El guion bajo no puede ser el primer carácter

### Tipos de datos de una variable de COBOL
Cuando se compila en COBOL para obtener un programa ejecutable, el compilador espera que cada variable tenga atributos como la longitud y el tipo de dato. Durante la ejecución, la variable representa un área definida de la memoria de proceso, con una longitud máxima y un tipo de dato determinado. 

Los tipos de datos más **comunes** son:
- Numérico (0-9)
- Alfabético o un espacio
- Alfanumérico (Combinación de letras y números)

## Cláusula PICTURE
La palabra reservada PICTURE (PIC) determina la longitud y el tipo de dato de un nombre de variable. Los tipos de datos descritos con PIC suelen llamarse _cláusula picture_ o _cláusula PIC_. Alguna de las principales cláusulas `PIC` son : 

- PIC 9: Un único valor numérico, de longitud uno
- PIC 9(4): Cuatro valores numéricos, de longitud cuatro
- PIC X: Un único valor alfanumérico (Carácter), de longitud uno
- PIC X(4): Cuatro valores alfanuméricos, de longitud cuatro

La longitud máxima de una cláusula PICTURE depende del tipo de dato y de las opciones del compilador. 

**Nota**: PIC admite muchos más tipos de datos que os que se han mostrado con anterioridad, como por ejemplo  el PIC A que define un dato exclusivamente alfanumérico.

### Codificación de nombres de variables
Una cláusula PIC describe el tipo de dato de una variable o elemento de datos. Las variables **se codifican en la DATA DIVISION**. En COBOL el código que describe una variable usa un número de nivel y una cláusula picture.

- **Número de nivel**: Jerarquía de los campos de un registro
- **Cláusula picture**: Para la comprobación de un tipo de dato

#### Ejemplos de cadenas de caracteres de PICTURE
- **Cláusula PIC para el valor 1123.45**
    ```cobol
    PIC 9(4)V99
    ```
    **IMPORTANTE**: La **V** representa la posición decimal.

- **Cláusula PIC para el valor $1,123.45**
    ```cobol
    PIC $9,999V99
    ```

## Literales
En COBOL un literal funciona como una constante, es decir, **su valor no cambia**. Para ello se suele utilizar la sentencia  `DISPLAY`. Por ejemplo : 
```cobol
DISPLAY "HELLO WORLD !"
```

### Relaciones entre los datos
Las relaciones entre los datos se definen en la DATA DIVISION mediante un sistema de indicadores de nivel y números de nivel. 

Un identificador de nivel, con su entrada descriptiva, identifica cada fichero del programa. En cambio los indicadores de nivel representan el nivel más alto de cualquier jerarquía de datos a los que estén asociados.

Un número de nivel, con su entrada descriptiva, indica las propiedades de un dato concreto. En cambio los números de nivel sirven para describir la jerarquía de datos y **pueden indicar que un dato tiene un propósito especial**.

Ejemplo:
```cobol
*--------------
DATA DIVISION.
*--------------
FILE SECTION.
FD  PRINT-LINE RECORDING MODE F.
01  PRINT-REC.
    05 ACCT-NO-O            PIC X(8).
    05 ACCT-LIMIT-O         PIC $$,$$$,$$9.99.
    05 ACCT-BALANCE-O       PIC $$,$$$,$$9.99.
* Utilizando el $ para admitir valores con distinta cantidad de digitos.
* Se utilizza un . en vez de V para que el . se pueda ver en el "output".
    05 LAST-NAME-O          PIC X(20).
    05 FIRTS-NAME-O         PIC X(15).
    05 COMMENTS-O           PIC X(50).
* Como el nivel 05 es mayor que el nivel 01 todas las variables declarads pertenecen a PRINT-REC

FD ACCT-REC RECORDING MODE f.
01 ACCT-FIELDS.
    05 ACCT-NO              PIC X(8).
    05 ACCT-LIMIT           PIC S9(7)V99 COMP-3.
    05 ACCT-BALANCE         PIC S9(7)V99 COMP-3.
*PIC S9(7)V99 <--> Valor de 7 números más un caracter de signo
*COMP-3 = Representación de un decimal codificado a binario empaquetado.
    05 LAST-NAME            PIC X(20).
    05 FIRST-NAME           PIC X(15).
    05 CLIENT-ADDR.
        10 STREET-ADDR      PIC X(25).
        10 CITY             PIC X(20).
        10 STATE            PIC X(15).
    05 RESERVED             PIC X(7).
    05 COMMENTS             PIC X(50).

WORKING-STORAGE SECTION.
01 FLAGS.
``` 


## MOVE y COMPUTE
Las sentencias MOVE y COMPUTE modifican el valor de las variables. 

- **MOVE**: Cada MOVE guarda un literal en una variable de nivel 77. 

- **COMPUTE**: Esta sentenca guarda el resultado de `HOURS * RATE` en `GROSS-PAY`. Para que esto funcione **se le debe asignar a las tres variableS un tipo numérico con** `PIC 9`
    **Nota**: Esto se puede observar en el ejemplo situado debajo.

Ejemplo:
```cobol
*------------------------
IDENTIFICATION DIVISION.
*------------------------
PROGRAM-ID. PAYROL00.
*--------------------
DATA DIVISION.
*--------------------
WORKING-STORAGE SECTION.
* level number
      * |  variable name
      * |  |          picture clause
      * |  |          |
      * V  V          V
    77  WHO             PIC X(15).
    77  WHERE           PIC X(20).
    77  WHY             PIC X(30).
    77  RATE            PIC 9(3).
    77  HOURS           PIC 9(3).
    77  GROSS-PAY       PIC 9(5).
* PIC X(*) <--> Nº (*) de caracteres alfanumericos
* PIC 9(*) <--> Cantidad (*) de números
*---------------------
PROCEDURE DIVISION.
*---------------------
* Sentencia MOVE de COBOL: Texto a variables
        MOVE "Captain COBOL" TO WHO.
        MOVE "San Joes, California" TO WHERE.
        MOVE "Learn to be a COBOL expert" TO WHY.
        MOVE 19 TO HOURS.
        MOVE 23 TO RATE.
* CálcuLo usando la palabra reservada COMPUTE
        COMPUTE GROSS-PAY = HOURS * RATE.
* Las posiciones restantes a la izquierda de esta operación se rellenan con ceros
* Sentencias DISPLAY
        DISPLAY "Name: "                WHO.
        DISPLAY  "Location: "           WHERE.
        DISPLAY "Reason: "              WHY.
        DISPLAY "Hours Worked: "        HOURS.
        DISPLAY "Hourly Rate: "         RATE.
        DISPLAY "Gross Pay: "           GROSS-PAY.
        DISPLAY WHY "  from"            WHO.
        GOBACK.
```
---

# Capítulo 4: Manejo de tablas
## Como definir una tabla 
Para poder codificar una tabla hay que darle un nombre de grupo y definir un elemento subordinado que se repite x veces.

Ejemplo 1:
```cobol
01 TABLE-NAME.
    05 SUBORDINATE-NAME OCCURS x TIMES.
        10 ELEMENTO1    PIC X(2).
        10 ELEMENTO2    PIC 9(2).
```
En este ejemplo se muestran los siguientes elementos:
- `TABLE-NAME`: Es el nombre del elemento de grupo.
- `SUBORDINATE-NAME`: Elemento subordinado que pertenece dentro de la tabla y que se repite x veces. Además es la definición del elemento tabla, ya que incluye la cláusula `OCCURS`.
    **IMPORTANTE**: `OCCURS` no puede utilizarse en una descripción de nivel 01.

- `ELEMENTO1` y `ELEMENTO2`: Elemento que contiene el subordinante.

Ejemplo 2 - "Tabla sencilla":
```cobol
01  TABLE-NAME.
    05 SUBORDINATE OCCURS x TIMES   PIC X(10).
```

Ejemplo 3 - "Tabla con varios `OCCURS`"
```cobol
01  PROGRAM-DETAILS.
    05  PROGRAM-DEGREE      PIC X(32).
    05 COURSE-DETAILS OCCURS 10 TIME.
        10 COURSE-NAME      PIC X(32).
        10 INSTRUCTOR-ID    PIC 9(10).
        10 ASIGGMEN-DETAILS OCCURS 8 TIMES.
            15 ASSIGMENT-NAME      PIC X(32).
            15 ASSIGMENT-WEIGHTAGE     PIC 9(03).
```

**Nota**: En este último ejemplo (Ejemplo Nº 3) se define una titulación con 10 asignaturas. Y por cada asignatura tiene 8 trabajos. 

## Referirse a un elemento de una tabla
a pesar de que el elemento de tabla tiene un nombre colectivo, aquellos elementos individuales no tiene un nombre único. Para referirnos a uno de estos elementos podemos utilizar un **subíndice**, un **índice** o una combinación de ambos.

### Subíndices
Un subíndice consiste en utilizar el nomble del elemento de la tabla junto con su número de ocurrencia. Como subíndice se puede utilizar un literal o un nombre de dato; teniendo que ser en ese último caso un número entero.

**El menor** subíndice posible es 1, correspondiendo así a la primera ocurrencia. 

Ejemplo de un subíndice:
```cobol
01  TABLE-NAME.
    05 TABLE-ELEMENT OCCURS 3 TIMES    PIC X(03)  VALUE "ABC".
...
    MOVE "DEF" TO TABLE-ELEMENT (2)
```

**Nota**: En ejemplo el segundo `TABLE-ELEMENT`va a contener "DEF" en lugar de "ABC".

### Índices
Como alternativa a los _subíndices_ podemos crear un índice con la frase `INDEXED BY` de la cláusula `OCCURS`. El índice **se suma a la dirección de la tabla para localizar un elemento**.

Ejemplo 1 :
```cobol
    05 TABLE-ELEMENT OCCURS 10 TIMES INDEXED BY INX-A   PIC X(03)
```
En este ejemplo Nº 1, utilizamos _INX-A_ como nombre del índice. El compilador calcula su valor como el numéro de ocurrencia -1 multiplicado por la longitudo del elemento, por lo que para la segunda ocurrencia en de `TABLE-ELEMENT`, el valor binaria de nuestro índice llamado _INX-A_ es (2-1)*3 dando como resultado 3.

**Nota**: En el caso de que hubiese otra tabla con el mismo  número de elementos y de la misma longitud, el nombre de índice sirve de referencia para ambas.


Ejemplo  2:
```cobol
77 INX-B USAGE IS INDEX.
...
    SET INX-A TO 10.
    SET INX-B TO INX-A.
    PERFORM VARYING INX-A FROM 1 BY 1 UNTIL INX-A > INX-B
        DISPLAY TABLE-ELEMENT(INX-A)
        ...
    END-PERFORM.
```
En este último ejemplo Nº 2 definimos un dato índice con la cláusula `USAGE IS INDEX`. Además el índice _INX-A_ sirve para recorrer la tabla `TABLE-ELEMENT`, mientras que _INX-B_ guarda el índice de último elemento. Consiguiendo así minimizar el cálculo de desplazamientos y la condición `UNTIL` no necesita ninguna conversión.

Otra forma de incrementar o decrementar un nombre de índice es utilizando un número entero. Por ejemplo : 
```cobol
SET INX-A DOWN BY 3
```

**Nota**: Los datos índice no puede utilizarse como subíndices ni como índices. Únicamente pueden usarse directamente en las sentencias `SEARCH`y `SET` o en comparaciones con índice.


## Cargar datos en una tabla
### Cargar una tabla dinámicamente
Para utilizamos `PERFORM`con subíndices o índices, asegurándose de que los datos no superen el espacio reservado para la tabla. 

Ejemplo :
 ```cobol
 ...
 PERFORM READ-FILE.
 PERFORM VARYING SUB FROM 1 BY 1 UNTIL END-OF-FILE
    MOVE DATA TO WS-DATA(SUB)
    PERFORM READ-FILE
END-PERFORM.
 ```

**Nota**: En este ejemplo  se ejecuta un párafo que lee el fichero y después se recorre cada línea hasta el final, guardando cada valor en la tabla.

### `REDEFINES` sobre valores fijos
Considerando el siguiente ejemplo : 
```cobol
WORKING-STORAGE SECTION.
01 NUMBER-VALUES.
    05  FILLER  PIC X(05)   VALUE "Uno "
    05  FILLER  PIC X(05)   VALUE "Dos "
    05  FILLER  PIC X(05)   VALUE "Tres "
    05  FILLER  PIC X(05)   VALUE "Cuatro "
    05  FILLER  PIC X(05)   VALUE "Cinco "

01 NUMBER-TABLES REDEFINES NUMBER-VALUES.
    05  WS-NUMBER   PIC X(05)   OCCURS 5 TIMES.
```

Lo que estamos realizando en este ejemplo es tomar los números de 1 al 5 fijos y los cargamos en una tabla mediante `REDEFINES`.

### `INITIALIZE` en una tabla
La sentencia `INITIALIZE`también sirve para cargar datos. Con esta sentencia la tabla se trata como un elemento de grupo reconociendo y procesando cada dato elemental que contiene. 

Ejemplo : 
```cobol
01 TABLE-ONE.
    05 TABLE-ELEMENT OCCURS 10 TIME.
        10 NUMBER-CODE  PIC 9(02) VALUE 10.
        10 ITEM-IDE     PIC X(02) VALUE "R3".
``` 
En este ejemplo la tabla contiene 10 eementos, cada uno con su _NOMBER-CODE_ e _ITEM-ID_. 

Para mover el valor 3 a todos los datos numéricos y establecer "X" como valor a todos los alfanuméricos realizariamos lo siguiente:
```cobol
INITIALIZE TABLE-ONE REPLACING NUMERIC DATA BY 3.
INITIALIZE TABLE-ONE REPLACING ALPHANUMERIC DATA BY "X".
```

### Asignación de valores con la cláusula `VALUE``
Si una tabla va a contener valores fijos, se puede establecer definiéndola. 

Ejemplo : 
```cobol
01  TABLE-TWO                       VALUE "1234".
    05 TABLE-TWO-DATA OCCURS 4      PIC X.
```
En este ejemplo el grupo alfanumérico _TABLE-TWO_ usa una cláusula `VALUE` que inicializa los cuatros elementos de _TABLE-TWO-DATA_. Por ello _TABLE-TWO-DATA_(1) contendrá 1, _TABLE-TWO-DATA_(2) contendrá 2 y así sucesivamente.


## Tablas de longitud variable
Si antes de la ejecución no sabemos cuántas veces aparecerá un elemento, podemos definir una tabla con una longitud variable con la cláusula `OCCURS DEPENDING ON (ODO)`. Para poder manejar bien los registros de longitud variable influyen dos factores. Estos son : 
- **Calcular correctamente las longigutes de registro**: La longitud de la parte variable es el producto del objeto de `DEPENDING ON` por la longitud del sujeto de `OCCURS`.
- **Que los datos del objeto de** `OCCURS DEPENDING ON` **cumplan su cláusula** `PICTURE`: El objeto _ODO_ debe indicar correctamente el número de ocurrencias, o el programa podría terminar de forma anómala.
    Ejemplo de un `OCCURS DEPENDING ON`:
    ```cobol
    WORKING-STORAGE SECTION.
    01 MAIN-AREA.
        03 REC-1.
            05 FIELD-1                      PIC 0.
            05 FIELD-2 OCCURS 1 TO 5 TIMES
               DEPENDING ON FIELD-1         PIC X(05).
    01 REC-2.
        03 REC-2-DATA                       PIC X(05).
    ```

    En este ejemplo si movemos REC-1 a REC-2, la longitud de REC-1 se determina justo antes con el valor actual de FIELD-1. Si FIELD-1 no cumple su PICTURE, el resultado es impredecible. Por tanto, FIELD-1 debe tener el valor correcto antes del movimiento.

    En cambio, si movemos datos a REC-1, la longitud se determina con el número máximo de ocurrencias. Pero si a REC-1 le sigue un grupo de ubicación variable, se usará el objeto ODO para calcular la longitud real de REC-1. Por ejemplo:
    ```cobol
    01 MAIN-AREA.
        03 REC-1.
            05 FIELD-1                      PIC 9.
            05 FIELD-3                      PIC 9.
            05 FIELD-2 OCCURS 1 TO 5 TIMES
               DEPENDENDING ON FIELD-1      PIC X(05).
        03 REC-2.
            05 FIELD-4 OCCURS 1 TO 5 TIMES
               DEPENDING ON FIELD-3         PIC X(05).
    ```
    En este último ejemplo el valor del objeto _ODO_ debe fijarse antes de usar el grupo como campo receptor.


## Buscar en una tabla
Para la busqueda en una tabla existen dos técnicas. Estás son **secuencial** y  **binaria**. La binaria suele ser más eficiente, pero **exige que los elementos ya estén ordenados**.

### Búsqueda secuencial
Se realiza con la sentencia `SEARCH`. La búsqueda empieza con el valor actual del índice y continúa hasta que se cumpla la condición de la frase `WHEN`. El índice se modifica con `SET`. En el caso de que hubiese varias condiciones `WHEN`, la búsqueda termian al cumplirse una y el índice queda apuntando a ese elemento.

Ejemplo - Lista de nombres : 
```cobol
77 PEOPLE-SEARCH-DATA               PIC X(20).
01 PEOPLE-SERIAL.
    05 PEOPLE-NAME OCCURS 50 TIMES
       INDEXED BY PL-INDX           PIC X(20).
...
PROCEDURE-DIVISION.
    ...
    SET PL-IDX TO 1.
    SEARCH PEOPLE-NAME VARYING PL-IDX
        AT END DISPLAY "Not found"
        WHEN PEOPLE-SEARCH-DATA = PEOPLE-NAME(PL-IDX)
            DISPLAY "Found".
```

### Búsqueda binaria
Se realiza con la sentencia `SEARCH ALL`. En este caso no hace falta fijar el índice ya que se utiliza el asociado a la cláusula `OCCURS`. Se debe especificar las frase `ASCENDING KEY`o `DESCENDING KEY` e incluso ambas, estando ordenada por esa clave. 

En la frase `WHEN` se puede comprobar cualquier clave nombrada en ellas. La cmprobación debe ser una condición de igualdad y debe indicar una clave o un nombre de condición asociado a ella.

Ejemplo - Lista ordenada de forma ascendente :
```cobol 
77  PEOPLE-SEARCH-DATA
01  PEOPLE-TABLE-BINARY.
    05  PEOPLE-NAME  OCCURS 50 TIMES
        ASCENDING KEY IS PEOPLE-NAME
        INDEXED BY PL-IDX
...
PROCEDURE-DIVISION.
    ...
    SEARCH ALL PEOPLE-NAME
PIC X(20).
PIC X(20).
        AT END DISPLAY "Not found"
        WHEN PEOPLE-SEARCH-DATA = PEOPLE-NAME(PL-IDX)
            DISPLAY "Found".
```