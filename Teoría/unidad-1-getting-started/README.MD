# Capítulo 1: Zowe Explorer
---
## VS Code - Zowe Explorer
Zowe Explorer proporciona la capacidad de trabajar con **_data sets_**, archivos Unix System Service ( **_USS_** ) e incluso trabajos.

### Instalación de Zowe Explorer
Para instalarlo lo primero que deberemos tener es instalado VS Code. Tras esto accederemos al apartado de 'Extensions' situado en la barra lateral.  Una vez accedido a nuestro apartado de extensiones buscamos "_Zowe Explorer_" y le damos a instalar, 

**Nota** : Es recomendable marcar la opción "Auto Update", ya que así si esta extensión recibe una actualización se instalará de forma automática.

### Configuración de Zowe Explorer
Una vez instalada a través del MarketPlace en VS Code seguiremos los siguientes pasos: 
1. Hacemos clic en el engranaje situado abajo a la izquierda y le damos a la opción llamada _"Settings"_.
2. Una vez situado en el apartado de _"Settings"_, hacemos clic en 'User Settings' > 'Extensions' > 'Zowe Explorer'.
3. Dentro de las configuraciones de **Zowe Explorer** verificamos que las opciones del apartado "Zowe > Security" están habilitadas ( Si no están habilitadas, lo hacemos haciendo clic sobre ellas ).
![Opciones del apartado "Zowe > Security" habilitadas](./img/img_1.png)

### Creación de un archivo de configuración de equipo
Para la creación de un archivo de configuración de equipo realizaremos los siguientes pasos : 
1. Accedemos al apartado situado a la izquierda de "Zowe Explorer".
![Logo de Zowe Explorer en VS Code](./img/img_2.png)

2. Dentro del apartado llamado 'DATA SETS' le damos al +, consiguiendo así que se nos despliegue una ventana.
Dentro de esta ventana hacemos clic en el apartado que pone "+ Create a New Team Configuration File"

3. Tras haber hecho clic en el apartado que pone "+ Create a New Team Configuration File" seleccionamos la opción 'Global'.

### Edición y creación de perfiles con Zowe Explorer
Si hemos seguido correctamente el apartado anterior ahora se nos mostrará un apartado en la izquierda con el símbolo de una casa con el nombre de 'zosmf'
![Perfil que aparece tras crear el archio de configuración global](./img/img_3.png)

Tras esto realizaremos los siguientes pasos : 
1. Clic derecho sobre "zosmf" y le damos a la opción 'Manage Profile'

2. Tras esto le damos a la opción 'Edit Profile'. Una vez hecho esto se nos deberá abrir un archivo llamado "zowe.config.json"

3. Dentro del archivo llamado "zowe.config.json" se configura lo siguiente : 
    - "port": 10443
    - "host": "204.90.115.200" 
    - "rejectUnauthorized": false

**Resultado Final de cómo tiene que quedar el JSON modificado**

```json
{
    "$schema": "./zowe.schema.json",
    "profiles": {
        "zosmf": {
            "type": "zosmf",
            "properties": {
                "port": 10443
            },
            "secure": []
        },
        "tso": {
            "type": "tso",
            "properties": {
                "account": "",
                "codePage": "1047",
                "logonProcedure": "IZUFPROC"
            },
            "secure": []
        },
        "ssh": {
            "type": "ssh",
            "properties": {
                "port": 22
            },
            "secure": []
        },
        "global_base": {
            "type": "base",
            "properties": {
                "host": "204.90.115.200",
                "rejectUnauthorized": false
            },
            "secure": [
                "user",
                "password"
            ]
        }
    },
    "defaults": {
        "zosmf": "zosmf",
        "tso": "tso",
        "ssh": "ssh",
        "base": "global_base"
    },
    "autoStore": true
}
```

4. Tras haber configurado nuestro JSON volvemos a hacer click derecho sobre "zosmf" y hacemos 'Manage Profile' > 'Update Credentials'

5. Una vez hecho esto se nos solicitará nuestro usuario y contraseña. 

**NOTA:** Dentro de nuestro JSON hacemos que la opción `rejectUnauthorized: false`  que la verificación del certificado del servidor esté desactivada. Este curso lo solicita para hacer que la conexión funcione, pero no es recomendable copiarlo en otros entornos.

---

# Capítulo 2: IBM Z Open Editor
Esta es una extensión **gratuita** disponible en Visual Studio Code dándonos soporte para _Cobol_, _PL/I_ y _JCL_.

## Instalación
Buscamos en el lateral izquierdo la opción llamada 'Extensions'. En ella buscamos _IBM Z Open Editor_ y le damos a instalar.

**Nota** : Al igual que con la extensión anteriormente mencionada, es recomendable marcar la opción "Auto Update", ya que así si esta extensión recibe una actualización se instalará de forma automática.

## Funciones 
- Márgenes de columnas y resaltado de sintaxis.
- Vista de esquema (Outline) y ruta de navegación (Breadcrumb).
- Autocompletado con `Ctrl + Space`.
- Ir a la definición (`F12`), ver referencias (`Shift + F12`) y renombrar (`F2`).
- Detección de errores dentro del panel "Problems".

---

# Capítulo 3: Code4z
_Code4z_ es una alternativa Open Source para mainframe. Se instala de igual forma que el resto de extensiones. 

**IMPORTANTE:** Únicamente se puede tener habilitada una de las dos extensiones mencionadas, es decir, si se habilita _IBM Z Open Editor_ no se puede tener activa la extensión _Code4z_ y viceversa. 

---

# Capítulo 4: Zowe CLI
_Zowe CLI_ es una interfaz de línea de comandos para poder interactuar con _z/OS_ y automatizar tareas. 

## Instalación 
Lo primero de todo es tener una versión LTS compatible de Node.js. Para combrobar si la tenemos instalada ejecutamos el comando `node -v`. Si no la tenemos instalada podemos acceder a su [web oficial](nodejs.org/download) y así conseguir un instalador directo para nuestro sistema operativo. 

Una vez obtenido Node.js para instalar _Zowe CLI_ ejecutamos el siguiente comando para instalarlo : 
```bash
npm install -g @zowe/cli@zowe-v3-lts
```

## Comandos
En este apartado mostraré algunos comandos básicos que se pueden utilizar con _Zowe CLI_.

**Nota:** Utilizaré el usuario Z99999. Este usuario se deberá sustituir por el que nosotros tengamos. 
```bash
# Lista los data sets cuyo nombre empieza por nuestro usuario Z
zowe files list data-set "Z99999.*"

# Envía el JCL del miembro HELLO y espera a qu este trabajo haya terminado
zowe jobs submit data-set "Z99999.JCL(HELLO)" --wait-for-output

# Comando que instala el plug-in de CICS para poder trabajar con este
zowe plugins install @zowe/cics-for-zowe-cli@zowe-v3-lts
```