# Mini World Edit by Xz
Un datapack que facilita y vuelve más visual el comando **/fill**, recreando la herramienta más básica del World Edit. Hecho para probar Beet + Bolt.

## ¿Qué hace?
El datapack trae cuatro herramientas que se obtienen con el comando **/function worldedit:varitas**.

- **[Selector]:** Te permite seleccionar los puntos A y B, los cuales serán las esquinas opuestas del área a llenar, a una distancia máxima de 20 bloques. 
    - **[clic derecho]** Punto A.
    - **[shift + clic derecho]** Punto B.
  
- **[Rellenar/Borrar]:** Rellena el área seleccionada con el bloque que tenga el jugador en la mano izquierda, en caso de estar vacía, lo rellena con aire (borra lo que haya). Se usa con clic derecho. Al usarlo, podrás elegir desde el chat 4 tipos de llenado:
    - **[Replace]:** El llenado básico. Llena de Punto A a Punto B con el objeto seleccionado.
    - **[Hollow]:** Rellena de Punto A a Punto B, dejando el centro vacío y borrando lo que haya dentro.
    - **[Outline]:** Similar a **[Hollow]**, con la diferencia de que no borra lo que haya dentro.
    - **[Keep]:** Rellena de Punto A a Punto B sin eliminar ningún bloque en el área. 

- **[Deshacer]:** Devuelve la última acción realizada con la herramienta **[Rellenar/Borrar]**.

- **[Pincel]:** Coloca el bloque elegido en la posición apuntada a una distancia máxima de 50 bloques. Tiene 3 tamaños posibles. Teniendo la herramienta en la mano y estando en el suelo, agáchate para aumentar el tamaño.



## ¿Cómo usarlo?
>[!NOTE]
>Hecho para la versión 26.3 de Minecraft Java.
>Es necesario Python 3.14 o superior.

 En la carpeta raíz del proyecto, ejecutar el siguiente comando en una terminal:
 ```powershell
py -m venv .venv
.venv\Scripts\Activate.ps1
Python -m pip install -r requirements.txt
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

## Cosas a tener en cuenta
- No probé el datapack en multiplayer. Teóricamente, los errores importantes que se pueden presentar en este modo están resueltos, pero aún no ha sido testeado fuera del modo singleplayer.

- El comando **/fill** de Minecraft tiene un límite de 32768 bloques, y el rellenar del datapack tiene un límite de 64x64 bloques en los ejes *X* y *Z*. Lo que significa que, en un área de 64x64, solo podrás llenar 8 bloques de altura, ya que más altura sobrepasaría el límite de bloques del comando fill. Para cambiar esto, puedes modificar el `max_block_modifications` del comando */gamerule*.

- Continuando con lo anterior, el límite de 64x64 bloques en los ejes *X* y *Z* se debe a cómo funciona el sistema de respaldo de área. Para que la herramienta de deshacer pueda funcionar, se crea una dimensión vacía y se fuerza la carga de sus chunks. Para evitar problemas de rendimiento, limité el área de llenado.

- Terminando con este punto, y como había dicho antes, el datapack crea una dimensión vacía nueva, usando lo que el juego detecta como *"Opciones experimentales"*. Cualquier problema o bug con respecto a esto, por favor, házmelo saber.

- El resourcepack está incluido en el proyecto. Al compilar Beet crea una copia lista para cargar en el Minecraft en la carpeta build.
    - La carpeta del resourcepack estará en `build/world_edit_by_xz_bolt_version_resource_pack`. Cópiala en la carpeta resourcepacks de Minecraft y actívala desde el juego.

- Este proyecto fue hecho únicamente para aprender a hacer datapacks, usar Bolt y familiarizarme con las mcfunctions y el mapmaking. No es un proyecto que busque destronar el World Edit, es una idea de un estudiante de Comunicación Social, aficionado a la programación, que tenía ganas de hacer datapacks y mapas para Minecraft.
