#!/bin/bash
# Script para crear usuarios de despliegue automáticamente
# Uso: sudo ./crear_usuario.sh nombre_usuario

if [ -z "$1" ]; then
    echo "❌ Error: Faltan argumentos."
    echo "Uso correcto: sudo ./crear_usuario.sh <nombre_usuario>"
    exit 1
fi

USUARIO=$1
GRUPO_DOCKER="docker"

echo "⚙️  Creando usuario: $USUARIO..."
# 1. Crear usuario con shell bash y directorio home
useradd -m -s /bin/bash $USUARIO

# 2. Asignar contraseña
echo "🔑 Introduce la contraseña para $USUARIO:"
passwd $USUARIO

# 3. Añadir al grupo docker (CRÍTICO para que pueda desplegar)
usermod -aG $GRUPO_DOCKER $USUARIO
echo "✅ Usuario añadido al grupo $GRUPO_DOCKER."

# 4. Crear estructura de carpetas obligatoria
DIR_APPS="/home/$USUARIO/apps"
mkdir -p $DIR_APPS
chown -R $USUARIO:$USUARIO $DIR_APPS
chmod 755 $DIR_APPS

echo "🚀 ¡Listo! El usuario $USUARIO puede conectar por SSH y desplegar en $DIR_APPS"