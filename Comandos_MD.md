# Comandos R

2. Inicializar el entorno en tu proyecto
Abre tu carpeta del proyecto en RStudio (File → New Project → Existing Directory) y luego ejecutar

```r
renv::init()
``` 

3. Instalar paquetes dentro del entorno

install.packages("ggplot2")

Puedes guardar el estado actual de las dependencias ejecutando:
renv::snapshot()

4. Volver a activar el entorno
renv::activate()

5. (En otro equipo) restaurar el mismo entorno
renv::restore()

para verificar si ya tienes instalada la librería renv, solo ejecuta en la consola de RStudio:
"renv" %in% rownames(installed.packages())

#version
packageVersion("renv")

6. revisar si está activado o no
renv::status()


7. Desactivar entorno
renv::deactivate()
