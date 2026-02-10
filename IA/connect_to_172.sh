#!/bin/bash

# Configuración
SERVER="10.34.7.172" # Reemplaza esto con la IP correcta del servidor 172
USER="root"
PASS="Fu114cce$$#."
REMOTE_DIR="CICD"
REMOTE_FILE="docker_ps.txt"

echo "Conectando al servidor $SERVER con usuario $USER..."

# Usamos sshpass para pasar la contraseña de forma no interactiva
# -o StrictHostKeyChecking=no evita que pida confirmación de fingerprint si es la primera vez
# Se ejecuta el comando para crear la carpeta y guardar el output de docker ps -a
sshpass -p "$PASS" ssh -o StrictHostKeyChecking=no "$USER@$SERVER" "mkdir -p $REMOTE_DIR && docker ps -a > $REMOTE_DIR/$REMOTE_FILE"

if [ $? -eq 0 ]; then
    echo "----------------------------------------------------------------"
    echo "ÉXITO"
    echo "----------------------------------------------------------------"
    echo "Se ha ejecutado 'docker ps -a' y guardado en '$REMOTE_DIR/$REMOTE_FILE' en el servidor $SERVER."
else
    echo "----------------------------------------------------------------"
    echo "ERROR"
    echo "----------------------------------------------------------------"
    echo "No se pudo completar la operación."
    echo "Posibles causas:"
    echo "1. 'sshpass' no está instalado. Instálalo con: sudo apt install sshpass"
    echo "2. La IP del servidor ($SERVER) es incorrecta."
    echo "3. Credenciales incorrectas."
fi
