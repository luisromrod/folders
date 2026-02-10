#!/bin/bash

# Variables de configuración
REMOTE_USER="root"
REMOTE_HOST="170.x.x.x" # Reemplaza con la IP completa de tu servidor
DIR_NAME="LUIS"
LOG_FILE="$(dirname "$0")/execution.log"

# Función para loguear
log_msg() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

# Inicio del script
log_msg "Iniciando script..."

# Comando SSH para crear la carpeta en la raíz
# Se usa -p para que no de error si ya existe
log_msg "Conectando a $REMOTE_HOST como $REMOTE_USER..."
ssh "$REMOTE_USER@$REMOTE_HOST" "mkdir -p /$DIR_NAME" 2>&1 | tee -a "$LOG_FILE"

# Verificación (opcional)
if [ ${PIPESTATUS[0]} -eq 0 ]; then
    log_msg "Comando SSH ejecutado correctamente."
    
    # Verificar si la carpeta realmente existe
    log_msg "Verificando existencia de /$DIR_NAME en el servidor remoto..."
    ssh "$REMOTE_USER@$REMOTE_HOST" "ls -ld /$DIR_NAME" 2>&1 | tee -a "$LOG_FILE"
    
    if [ ${PIPESTATUS[0]} -eq 0 ]; then
         log_msg "¡Confirmado! La carpeta /$DIR_NAME existe en el servidor remoto."
    else
         log_msg "ADVERTENCIA: El comando SSH funcionó, pero no se encuentra la carpeta /$DIR_NAME."
    fi
else
    log_msg "Hubo un error al ejecutar el comando SSH."
fi

log_msg "Fin del script."
