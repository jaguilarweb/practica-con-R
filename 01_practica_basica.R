#=================
# Objetos en R
#=================

# Variables
a=2
print(a)

#vectores
v = c(1,2,3)
#class(v)
print(v)

# Matrices
M= matrix(c(1,2,3,4), nrow=2, ncol=2)
print(M)

# Listas
lista = list("Primero"=1, "Segundo"=2, "Tercero"=3)
print(lista)

# Dataframes
df = data.frame(M)


#=================
# Tipos en R
#=================

#Operadores lógicos (class obtiene el tipo del dato)
jubilado <- TRUE
class(jubilado)

#Numérico
ingresos <- 50000.25
class(ingresos)

