#-----------
# Cargar datos
#-----------
#install.packages("readxl")

library(readxl)

# Cargar base de datos

# crear variable
base_datos <- read_excel("C:/Users/JJAdmin/Documents/MasterIA_Alfonso_Sabio/Asignaturas/02_Mate_Estadistica/z_projects_r/charactersStats.xls")
View(base_datos)


# Paquetes
install.packages(c("tidyverse", "skimr", "DataExplorer", "GGally", "corrplot"))
library(tidyverse)
library(skimr)
library(DataExplorer)
library(GGally)
library(corrplot)

# Calidad de datos
# Contar
# missing values conteo NA por columnas
anyNA(base_datos)
colSums(is.na(base_datos))
# Eliminar filas con datos faltantes (son pocos) $columna_de_fila_eliminar
# Renombré NA los registros vacios
base_datos$Alignment[base_datos$Alignment ==""] <- NA
# Simbolo ! eliminando
base_datos <- base_datos[!is.na(base_datos$Alignment), ]
unique(base_datos$Alignment)
View(base_datos)

#Tratamiento de duplicados (los busco y elimino)
col_clave <- "Name"
sum(duplicated(base_datos[[col_clave]]))
base_datos <- base_datos[!duplicated(base_datos$Name), ]
View(base_datos)

str(base_datos)
sapply(base_datos, class)

summary(base_datos)

# Análisis PCA
respca  <- stats::prcomp(base_datos, scale.=TRUE)
View(base_datos)

install.packages("textshape")
library(textshape)
base_datos <- textshape::column_to_rownames(base_datos, loc=1)
View(base_datos)

# Quitar del analisis alligment
df <- as.data.frame(base_datos)
df <- subset(df, select = -c(Alignment, Total))
View(df)

# Cambia valores de escala // Analisis de PCA
library(stats)
respca <- prcomp(df, scale = TRUE) # Escalar los datos
names(respca)

head(respca$rotation)[, 1:5]# Se ejecuta rotation con 5 componentes principales, entrega coordenadas de los datos en nuevo sistema rotado de coordenadas
dim(respca$rotation) #numero de los distintos componentes principales
head(respca$x[,1:5]) # muestra los vectores de los scores
respca$sdev # muestra desviaciones de cada cp
respca$sdev^2 # varianza explicada por cada componente
summary(respca)
