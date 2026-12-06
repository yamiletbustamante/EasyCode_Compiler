
<div align="center">

# EasyCode Compiler

### Academic Programming Language & Compiler

Compilador académico para un lenguaje de programación propio, desarrollado mediante Java, JavaCC y JJTree.

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![JavaCC](https://img.shields.io/badge/JavaCC-007396?style=for-the-badge)
![JJTree](https://img.shields.io/badge/JJTree-009688?style=for-the-badge)
![Assembly](https://img.shields.io/badge/Assembly-525252?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Academic_Project-success?style=for-the-badge)

</div>

---

## Descripción

EasyCode es un lenguaje de programación de propósito didáctico y un compilador académico desarrollado como parte de la asignatura de Lenguajes y Autómatas II de la carrera de Ingeniería en Sistemas Computacionales del Instituto Tecnológico de Veracruz.

El proyecto integra diferentes etapas del proceso de compilación, desde el reconocimiento de los componentes léxicos y la validación de estructuras sintácticas hasta la generación de código intermedio, optimización y traducción a lenguaje ensamblador.

Su desarrollo emplea Java como lenguaje principal, JavaCC para la definición de gramáticas y generación del analizador sintáctico, y JJTree para la construcción de árboles sintácticos.

## Objetivos

- Diseñar un lenguaje de programación estructurado.
- Implementar analizadores léxicos, sintácticos y semánticos.
- Validar declaraciones, asignaciones y tipos de datos.
- Generar representaciones intermedias mediante cuádruplos.
- Aplicar técnicas de optimización de código.
- Traducir instrucciones de alto nivel a lenguaje ensamblador.
- Documentar las etapas del proceso de compilación.

## Características principales

| Funcionalidad | Descripción |
| --- | --- |
| Análisis léxico | Reconocimiento de tokens y expresiones regulares. |
| Análisis sintáctico | Validación de estructuras mediante reglas gramaticales. |
| Análisis semántico | Comprobación de declaraciones, variables y compatibilidad de tipos. |
| Árbol sintáctico | Representación jerárquica del código mediante JJTree. |
| Tabla de símbolos | Gestión de identificadores, tipos y direcciones de memoria. |
| Pila semántica | Almacenamiento y procesamiento de valores y expresiones. |
| Código intermedio | Generación de cuádruplos. |
| Optimización | Aplicación de técnicas de optimización de mirilla. |
| Análisis de código | Evaluación de estructuras y costos de ejecución. |
| Registros | Asignación y liberación de registros durante la traducción. |
| Código ensamblador | Generación de instrucciones de bajo nivel. |
| Manejo de errores | Identificación y reporte de errores de compilación. |

## Arquitectura del compilador

```mermaid
flowchart TD
    A[Codigo fuente EasyCode] --> B[Analisis lexico]
    B --> C[Analisis sintactico]
    C --> D[Arbol sintactico]
    D --> E[Analisis semantico]
    E --> F[Tabla de simbolos]
    E --> G[Generacion de cuadruplos]
    G --> H[Optimizacion de codigo]
    H --> I[Generacion de ensamblador]
    I --> J[Archivo salida.asm]
    J --> K[Ensamblador externo]
```

El diagrama representa de manera conceptual las etapas del compilador. La implementación integra varias de estas operaciones dentro de las producciones de la gramática.

## Características del lenguaje

EasyCode contempla estructuras básicas del paradigma de programación estructurada:

### Tipos de datos

- int
- float
- double
- boolean

### Estructuras de control

- if / else
- switch / case
- while
- for

### Operadores

- Aritméticos.
- Relacionales.
- Lógicos.
- Asignación.
- Asignación compuesta.

### Entrada y salida

El lenguaje contempla las instrucciones `read` y `write` para representar operaciones de entrada y salida de datos.

## Ejemplo de sintaxis

### Hola, mundo

```java
main {
    write("Hello, World!");
}
```

### Declaración de variables y operaciones

```java
main {
    int a = 10;
    int b = 5;
    int resultado;

    resultado = a + b;

    write(resultado);
}
```

### Estructura condicional

```java
main {
    int edad = 20;

    if (edad >= 18) {
        write("Mayor de edad");
    } else {
        write("Menor de edad");
    }
}
```

Los ejemplos ilustran la sintaxis documentada del lenguaje. La compatibilidad de cada construcción con el código ensamblador generado depende del alcance de la implementación académica.

## Generación de código intermedio

EasyCode utiliza cuádruplos para representar instrucciones mediante cuatro componentes:

| Operador | Operando 1 | Operando 2 | Resultado |
| --- | --- | --- | --- |
| + | A | B | T1 |
| + | C | D | T2 |
| * | T1 | T2 | T3 |
| - | T3 | E | T4 |

Esta representación corresponde a la expresión:

```text
(A + B) * (C + D) - E
```

Los cuádruplos facilitan el análisis, la optimización y la posterior traducción de las instrucciones.

## Optimización de código

El proyecto documenta técnicas de optimización de mirilla orientadas a simplificar el código intermedio:

- Eliminación de asignaciones redundantes.
- Simplificación de operaciones con elementos neutros.
- Simplificación de operaciones con constantes.
- Simplificación de expresiones booleanas.
- Eliminación de etiquetas no utilizadas.

## Tecnologías utilizadas

| Tecnología | Aplicación |
| --- | --- |
| Java | Implementación del compilador. |
| JavaCC | Generación del analizador léxico y sintáctico. |
| JJTree | Generación de árboles sintácticos. |
| Expresiones regulares | Definición de componentes léxicos. |
| Assembly | Representación de código de bajo nivel. |
| TASM | Herramienta externa utilizada en el entorno académico original. |
| Git | Control de versiones. |
| GitHub | Alojamiento y documentación del código fuente. |

## Estructura del proyecto

```text
EasyCode_Compiler/
├── src/
│   ├── EasyCode.java
│   ├── EasyCode.jj
│   ├── EasyCode.jjt
│   ├── EasyCodeConstants.java
│   ├── EasyCodeTokenManager.java
│   ├── EasyCodeTreeConstants.java
│   ├── JJTEasyCodeState.java
│   ├── CharStream.java
│   ├── Node.java
│   ├── ParseException.java
│   ├── SimpleCharStream.java
│   ├── SimpleNode.java
│   ├── Token.java
│   └── TokenMgrError.java
├── examples/
│   ├── Prueba1.txt ... Prueba6.txt
│   ├── PruebaS1.txt ... PruebaS4.txt
│   └── PS1.txt ... PS8.txt
├── docs/
│   └── Documentacion_EasyCode.pdf
├── output/
│   └── salida.asm
├── .gitignore
└── README.md
```

## Instalación y ejecución

### Requisitos

- Java Development Kit (JDK).
- Terminal de comandos.
- JavaCC y JJTree para regenerar el analizador.
- TASM para reproducir la etapa de ensamblado del entorno académico original.

### Clonar el repositorio

```bash
git clone https://github.com/yamiletbustamante/EasyCode_Compiler.git
cd EasyCode_Compiler
```

### Compilar el proyecto

El repositorio incluye los archivos Java generados, por lo que no es necesario regenerar la gramática para realizar una primera prueba.

```bash
mkdir -p build
javac -encoding UTF-8 -d build src/*.java
```

### Ejecutar una prueba

```bash
java -cp build EasyCode < examples/Prueba1.txt
```

### Validación de funcionamiento

El compilador fue compilado y ejecutado satisfactoriamente en un entorno Linux utilizando OpenJDK 21.

| Entorno | Configuración |
| --- | --- |
| Sistema operativo | Arch Linux x86_64 |
| JDK | OpenJDK 21 |
| Editor | Visual Studio Code |
| Prueba ejecutada | Prueba1.txt |
| Resultado | Compilation successful |

Durante la prueba se verificó la generación de la tabla de símbolos, cuádruplos, optimización de mirilla, código ensamblador, reporte de costos, análisis de flujo de datos y árbol sintáctico.


### Regenerar el analizador

Si se modifica la gramática original y se dispone de JavaCC y JJTree:

```bash
cd src
jjtree EasyCode.jjt
javacc EasyCode.jj
cd ..
mkdir -p build
javac -encoding UTF-8 -d build src/*.java
```

Se recomienda utilizar la versión de JavaCC 6.0.1 documentada en el proyecto original.

## Archivos de prueba

El repositorio contiene 18 archivos de prueba correspondientes a diferentes etapas del desarrollo académico.

Estos archivos permiten explorar la sintaxis, las validaciones del lenguaje y el comportamiento del compilador.

[Consultar archivos de prueba](./examples/)

## Código ensamblador

El proyecto conserva un ejemplo de código ensamblador generado durante su desarrollo.

[Consultar código ensamblador](./output/salida.asm)

La conversión de este código a lenguaje máquina requiere un ensamblador externo compatible. El entorno académico original utilizó TASM.

## Documentación técnica

El proyecto cuenta con una documentación académica de 114 páginas que describe las etapas del desarrollo del compilador.

| Apartado | Contenido |
| --- | --- |
| Tokenización | Tokens, expresiones regulares y variables. |
| Unidad 1 | Análisis semántico, árboles, tipos y tablas de símbolos. |
| Unidad 2 | Generación de código intermedio y cuádruplos. |
| Unidad 3 | Optimización y costos de ejecución. |
| Unidad 4 | Registros, lenguaje ensamblador y lenguaje máquina. |

[Consultar documentación técnica completa (PDF)](./docs/Documentacion_EasyCode.pdf)

## Competencias demostradas

- Diseño e implementación de lenguajes de programación.
- Desarrollo de compiladores.
- Definición de gramáticas independientes de contexto.
- Implementación de analizadores léxicos y sintácticos.
- Validación semántica y comprobación de tipos.
- Manejo de árboles, pilas y tablas de símbolos.
- Generación de código intermedio.
- Optimización de instrucciones.
- Fundamentos de arquitectura de computadoras.
- Traducción a lenguaje ensamblador.
- Diseño de casos de prueba.
- Programación en Java.
- Elaboración de documentación técnica.
- Trabajo colaborativo en proyectos de ingeniería de software.

## Enfoque académico y profesional

EasyCode representa una aplicación práctica de los fundamentos de teoría de lenguajes, autómatas y compiladores.

El proyecto integra conocimientos de programación, estructuras de datos, análisis de código y arquitectura computacional, proporcionando una base para comprender el funcionamiento interno de los lenguajes de programación y sus herramientas de traducción.

## Autores

Proyecto desarrollado de manera colaborativa por:

- Yamilet Bustamante Cagal.
- Angelos Vasilakis Campos.
- Angel Manuel Libreros Roman.

## Información académica

**Institución:** Instituto Tecnológico de Veracruz.

**Carrera:** Ingeniería en Sistemas Computacionales.

**Asignatura:** Lenguajes y Autómatas II.

## Estado del proyecto

Proyecto académico original conservado y organizado para su documentación y consulta como parte de un portafolio profesional.

No pretende sustituir un compilador comercial ni garantizar la compatibilidad completa de todas las construcciones del lenguaje con el código ensamblador generado.

---

<div align="center">

**EasyCode Compiler**

Ingeniería en Sistemas Computacionales  
Instituto Tecnológico de Veracruz

</div>
