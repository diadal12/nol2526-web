#!/bin/bash

# Configuración inicial de la API
URL_BASE="http://localhost:9090/CentroEducativo"

# Credenciales de la cuenta del rol administrativo
JSON_LOGIN='{"dni":"111111111", "password": "654321"}'

echo "Iniciando proceso de repoblación de CentroEducativo..."

# ---------------------------------------------------------
# 1. IDENTIFICACIÓN Y SESIÓN
# ---------------------------------------------------------

echo "Iniciando sesión como administrador..."

# Realizamos el POST al /login, guardamos la cookie en 'cucu' y capturamos la KEY en una variable
KEY=$(curl -s --data "$JSON_LOGIN" \
    -X POST -H "content-type: application/json" \
    "$URL_BASE/login" -c cucu -b cucu)

# -c cucu sirve para coger la cookie del servidor y escribirla en el fichero "cucu", mientras que -b cucu funciona para que antes de hacer
# la peticion al servidor, lea la cookie guardada

echo "Sesión iniciada correctamente. KEY obtenida: $KEY"
echo "---------------------------------------------------------"

# ---------------------------------------------------------
# 2. CREACIÓN DE NUEVOS ALUMNOS
# ---------------------------------------------------------

echo "Añadiendo nuevos perfiles de estudiantes..."

# Alumno 1 (Ejemplo del documento)
curl -s --data '{"apellidos": "Wick", "dni": "33445566X", "nombre": "John", "password": "pas1"}' \
    -X POST -H "content-type: application/json" \
    "$URL_BASE/alumnos?key=$KEY" -c cucu -b cucu > /dev/null
echo "   - John Wick (33445566X) añadido."

# Alumna 2 (Para probar casos de listas más largas)
curl -s --data '{"apellidos": "Connor", "dni": "11223344Y", "nombre": "Sarah", "password": "pas2"}' \
    -X POST -H "content-type: application/json" \
    "$URL_BASE/alumnos?key=$KEY" -c cucu -b cucu > /dev/null
echo "   - Sarah Connor (11223344Y) añadida."

# Alumno 3 (Para probar casos límite sin asignaturas iniciales)
curl -s --data '{"apellidos": "Matrix", "dni": "55667788Z", "nombre": "Neo", "password": "pas3"}' \
    -X POST -H "content-type: application/json" \
    "$URL_BASE/alumnos?key=$KEY" -c cucu -b cucu > /dev/null
echo "   - Neo Matrix (55667788Z) añadido."

echo "---------------------------------------------------------"

# ---------------------------------------------------------
# 3. VERIFICACIÓN DEL ENTORNO
# ---------------------------------------------------------
echo "Verificando la conexión general pidiendo el listado completo..."

# Consultamos la ruta combinada para asegurarnos de que la base de datos responde a la KEY

HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" -X GET -H "accept: application/json" \
    "$URL_BASE/alumnosyasignaturas?key=$KEY" -c cucu -b cucu)

if [ "$HTTP_STATUS" -eq 200 ]; then
    echo "El servidor responde correctamente con código HTTP $HTTP_STATUS."
else
    echo "Error de verificación. El servidor devolvió el código HTTP $HTTP_STATUS."
fi


# ---------------------------------------------------------
# 4. MATRICULACIONES
# ---------------------------------------------------------
echo "Matriculando alumnos en asignaturas..."

# Matriculamos a John Wick (33445566X) en Desarrollo Web (DEW)
curl -s -X POST -H "content-type: application/json" \
    -d '{"acronimo": "DEW"}' \
    "$URL_BASE/alumnos/33445566X/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null

# Matriculamos a Sarah Connor (11223344Y) en Integración de Aplicaciones (IAP)
curl -s -X POST -H "content-type: application/json" \
    -d '{"acronimo": "IAP"}' \
    "$URL_BASE/alumnos/11223344Y/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null
    
 ### Matriculamos a Neo Matrix (55667788Z) en las nuevas asignaturas de los profesores
curl -s -X POST -H "content-type: application/json" -d '{"acronimo": "ISW"}' "$URL_BASE/alumnos/55667788Z/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null
curl -s -X POST -H "content-type: application/json" -d '{"acronimo": "BDW"}' "$URL_BASE/alumnos/55667788Z/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null
curl -s -X POST -H "content-type: application/json" -d '{"acronimo": "SSW"}' "$URL_BASE/alumnos/55667788Z/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null

echo "   - Alumnos matriculados con éxito."


### ---------------------------------------------------------
### 5. NUEVAS ASIGNATURAS Y PROFESORES
### ---------------------------------------------------------
echo "Creando nuevas asignaturas y personal docente..."

# 1. Crear las Asignaturas (ISW, BDW, SSW)
curl -s -X POST -H "content-type: application/json" \
-d '{"acronimo": "ISW", "nombre": "Ingeniería de Software Web", "curso": 4, "cuatrimestre": "B", "creditos": 6.0}' \
"$URL_BASE/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null

curl -s -X POST -H "content-type: application/json" \
-d '{"acronimo": "BDW", "nombre": "Bases de Datos Web", "curso": 4, "cuatrimestre": "A", "creditos": 6.0}' \
"$URL_BASE/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null

curl -s -X POST -H "content-type: application/json" \
-d '{"acronimo": "SSW", "nombre": "Seguridad en Software Web", "curso": 4, "cuatrimestre": "B", "creditos": 4.5}' \
"$URL_BASE/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null
echo "   - Asignaturas ISW, BDW y SSW creadas."

# 2. Crear los 3 Profesores
curl -s -X POST -H "content-type: application/json" \
-d '{"apellidos": "López", "dni": "99887766P", "nombre": "Carlos", "password": "pas1"}' \
"$URL_BASE/profesores?key=$KEY" -c cucu -b cucu > /dev/null

curl -s -X POST -H "content-type: application/json" \
-d '{"apellidos": "Martínez", "dni": "88776655M", "nombre": "Ana", "password": "pas2"}' \
"$URL_BASE/profesores?key=$KEY" -c cucu -b cucu > /dev/null

curl -s -X POST -H "content-type: application/json" \
-d '{"apellidos": "Gómez", "dni": "77665544G", "nombre": "David", "password": "pas3"}' \
"$URL_BASE/profesores?key=$KEY" -c cucu -b cucu > /dev/null
echo "   - 3 Profesores creados (Carlos, Ana, David)."

# 3. Vincular los profesores a las asignaturas que impartirán
curl -s -X POST -H "content-type: application/json" -d '{"acronimo": "ISW"}' "$URL_BASE/profesores/99887766P/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null
curl -s -X POST -H "content-type: application/json" -d '{"acronimo": "BDW"}' "$URL_BASE/profesores/88776655M/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null
curl -s -X POST -H "content-type: application/json" -d '{"acronimo": "SSW"}' "$URL_BASE/profesores/77665544G/asignaturas?key=$KEY" -c cucu -b cucu > /dev/null
echo "   - Profesores asignados a sus respectivas asignaturas."


#---------------------------------------------------------
# 6. CALIFICACIONES
# ---------------------------------------------------------
# Asignar un 8.5 a John Wick (33445566X) en la asignatura DEW

curl -s -X PUT -H "content-type: application/json" \
    -d '8.5' \
    "$URL_BASE/alumnos/33445566X/asignaturas/DEW?key=$KEY" -c cucu -b cucu > /dev/null

# Asignar un 4.0 a Sarah Connor (11223344Y) en IAP
curl -s -X PUT -H "content-type: application/json" \
    -d '4.0' \
    "$URL_BASE/alumnos/11223344Y/asignaturas/IAP?key=$KEY" -c cucu -b cucu > /dev/null
    
 ### Asignar un 6.5 a Neo Matrix (55667788Z) en ISW (Evaluado por el profesor Carlos López)
curl -s -X PUT -H "content-type: application/json" \
-d '6.5' \
"$URL_BASE/alumnos/55667788Z/asignaturas/ISW?key=$KEY" -c cucu -b cucu > /dev/null

echo "   - Calificaciones registradas correctamente."
echo "---------------------------------------------------------"


echo "Repoblación completada. Ya puedes arrancar tu backend en Tomcat para hacer las pruebas."