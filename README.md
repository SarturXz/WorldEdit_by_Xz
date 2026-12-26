# Mini World Edit by Xz
Un datapack que facilita y vuelve más visual el comando **/fill**, recreando la herramienta más básica del World Edit. Hecho para probar Beet + Bolt.

## ¿Qué hace?
El datapack trae dos herramientas que se obtienen con el comando **/function worldedit:varitas**.

- **[Selector]:** Te permite seleccionar los puntos A y B, los cuales serán las esquinas opuestas del área a llenar. 
    - **[clic derecho]** Punto A.
    - **[shift + clic derecho]** Punto B.
  
- **[Rellenar/Borrar]:** Rellena el área seleccionada con el bloque que tenga el jugador en la mano izquierda, en caso de estar vacía, lo rellena con aire (borra lo que haya). Se usa con clic derecho.

## ¿Cómo usarlo?
>[!NOTE]
>Hecho para la versión 26.3 de Minecraft Java.
>Es necesario Python 3.14 o superior.

 En la carpeta raíz del proyecto, ejecutar los siguientes comandos en una terminal:
 ```powershell
py -m venv .venv
.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
beet build
```
Con ello, instalarás las dependencias y compilarás el proyecto. El compilado crea una carpeta llamada "build" (se puede cambiar el nombre desde el beet.json) en ella estará la carpeta del datapack ya lista para meter en el mundo.

La carpeta del datapack estará dentro de build: `build/world_edit_by_xz_bolt_version_data_pack`

>[!WARNING]
>Este proyecto es el código base escrito en Bolt, una herramienta que combina la sintaxis de mcfunction con la de Python, por ende, no funciona aún como datapack, debe ser compilado primero para eso.

## ¿Por qué existe esta bazofia?
Es una excelente pregunta: ¿Por qué un estudiante de Comunicación Social, enfocado únicamente en periodismo y audiovisuales, crearía una herramienta así para Minecraft? 

Y bueno, ¿por qué no?

Desde muy pequeño he sido aficionado a la programación y a los videojuegos. No recuerdo mi vida antes de conocer el Minecraft. Y combinar ambos, usando comandos, creando mapas y mods, siempre ha sido una de mis formas favoritas de jugar y, posiblemente, la única por la que sigo jugando.
Tenía ganas de volver a hacer comandos y, quizás, proponerme a hacer un mapa de aventuras. Así que decidí crear esta herramienta para facilitarme la construcción de dicho mapa y familiarizarme de nuevo con los comandos, los datapacks y la programación.

Este proyecto es una recreación de uno que hice a punta de puras .mcfunction clásicas. En ese momento me di cuenta lo incómodo que es programar algo así, sobre todo para alguien que no es programador. Y buscando en la tienda de extensiones de VS Code encontré una extensión que da soporte a MCScript, y me dio curiosidad.
Investigando pude ver que MCScript no está disponible para la sintaxis más reciente de mcfunction. Pero buscando un poco más, encontré Beet + Bolt, y no dudé en probarlo.

En resumen, la herramienta me parece increíble. Hace que programar datapacks sea mucho más cómodo. Aunque su mayor problema es la poca documentación que hay. Tuve que meterme a revisar línea por línea para encontrar y entender ciertas funciones que no vi detalladas en ninguna parte.
A pesar de ello, quiero seguir usándola y desarrollar mis futuros proyectos en ella.

## Notas
- No probé el datapack en multiplayer. Teóricamente, los errores importantes que se pueden presentar en este modo están resueltos, pero aún no ha sido testeado fuera del modo singleplayer.
- De momento, solo tiene una función: el **/fill** básico de Minecraft. Tengo pensado añadir más funciones, como más figuras. Aunque eso dependerá del tiempo y la motivación que tenga por el proyecto.
- Este proyecto fue hecho únicamente para aprender a hacer datapacks, usar Bolt y familiarizarme con las mcfunctions y el mapmaking. No es un proyecto que busque destronar el World Edit, es una idea de un estudiante de Comunicación Social, aficionado a la programación, que tenía ganas de hacer datapacks y mapas para Minecraft.
