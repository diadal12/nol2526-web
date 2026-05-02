#!/bin/bash

# 1. Login como administrador para obtener la KEY
# El DNI es 111111111 y el password 654321
KEY=$(curl -s --data '{"dni":"111111111", "password": "654321"}' \
  -X POST -H "content-type: application/json" \
  http://localhost:9090/CentroEducativo/login -c cucu -b cucu)

echo "Sesión iniciada. KEY obtenida: $KEY"

# 2. Añadir una asignatura
curl -s -X POST -H "content-type: application/json" \
  --data '{"acronimo": "PRG", "nombre": "Programacion", "curso": 1, "cuatrimestre": "A", "creditos": 6}' \
  "http://localhost:9090/CentroEducativo/asignaturas?key=$KEY" -c cucu -b cucu

# 3. Añadir Alumno (John Wick)
curl -s -X POST -H "content-type: application/json" \
  --data '{"apellidos": "Wick", "dni": "33445566X", "nombre": "John", "password": "pass"}' \
  "http://localhost:9090/CentroEducativo/alumnos?key=$KEY" -c cucu -b cucu

# 4. Añadir Profesor (Pablo Escobar)
curl -s -X POST -H "content-type: application/json" \
  --data '{"apellidos": "Escobar", "dni": "88776655B", "nombre": "Pablo", "password": "pass"}' \
  "http://localhost:9090/CentroEducativo/profesores?key=$KEY" -c cucu -b cucu

## 5. MATRICULAR al alumno en la asignatura
# NOTA: Asegúrate de que el DNI "33445566X" existe realmente.
curl -v -X POST -H "content-type: application/json" \
  --data '{"acronimo": "PRG", "creditos": 6.0, "cuatrimestre": "A", "curso": 1, "nombre": "Programacion"}' \
  "http://localhost:9090/CentroEducativo/alumnos/33445566X/asignaturas?key=$KEY" -c cucu -b cucu

# 6. ASIGNAR al profesor a la asignatura
curl -v -X POST -H "content-type: application/json" \
  --data '{"acronimo": "PRG", "creditos": 6.0, "cuatrimestre": "A", "curso": 1, "nombre": "Programacion"}' \
  "http://localhost:9090/CentroEducativo/profesores/88776655B/asignaturas?key=$KEY" -c cucu -b cucu
  
# 7. Verificación final: Listar alumnos[cite: 1]
curl -s -X GET -H "accept: application/json" \
  "http://localhost:9090/CentroEducativo/alumnos?key=$KEY" -c cucu -b cucu