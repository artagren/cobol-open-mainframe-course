# COBOL Programming Course by Artagren

![Open Mainframe Project](https://img.shields.io/badge/course-Open_Mainframe_Project-1f6feb) ![COBOL](https://img.shields.io/badge/language-COBOL-005A9C)
![Status](https://img.shields.io/badge/Status-Learning-orange) [![License: MIT](https://img.shields.io/badge/License-MIT-green)](LICENSE)

Apuntes y ejercicios del *COBOL Programming Course* de Open Mainframe Project.
Es un repo de aprendizaje, así que hay cosas mejorables.

*Notes and exercises from the Open Mainframe Project COBOL Programming Course (notes in Spanish).*

## Sobre el curso

- **Curso:** [COBOL Programming Course](https://github.com/openmainframeproject/cobol-programming-course)
- **Apuntes:** Realizados en español.
- **Código y comentarios:** Realizados en español.

## Contenido

| Carpeta | Qué hay |
|---|---|
| [`Teoría/`](Teoría/) | Apuntes realizados por cada unidad.  |
| [`Ejercicios/`](Ejercicios/) | Código de los ejercicios, con una una carpeta por cada unidad. |

## Progreso

- [x] Unidad 1: Getting Started
- [ ] Unidad 2: Learning COBOL
- [ ] Unidad 3: Advanced Topics
- [ ] Unidad 4: Testing

## Entorno
Esta sección esta basada en la [_Unidad 1_](./Teoría/Unidad-1-getting-started/README.MD) del curso. En esta unidad se explica principalmente como preparar el entorno para escribir código **<u>COBOL</u>**.

- **Editor:** Visual Studio Code
- **Extensiones:**
    - Zowe Explorer
    - IBM Z Open Editor ( Como alternativa, también se puede utilizar Code4z )
    - Zowe CLI ( **OPCIONAL** )

- **Dónde se ejecuta el código utilizado:** El código es ejecutado en un mainframe z/OS remoto proporcionado por el curso, a través de _Zowe Explorer_.

En mi caso he optado he optado por trabajar en local con [GnuCOBOL](https://gnucobol.sourceforge.io/).

- **Editor:** Visual Studio Code
- **Extensión:** COBOL de Bitlang
- **Compilador:** [GnuCOBOL](https://gnucobol.sourceforge.io/)
- **Ejecución:** en mi propio equipo, sin JCL ni Zowe
   - **Ejemplo de compilación**: 
    ```bash
    cobc -x -o hello HELLO.cbl
    ./hello
    ```

GnuCOBOL no es exactamente igual a lo que se utiliza en el curso, por lo cual algunos ejercicios han requerido adaptaciones. 