#!/bin/bash

# Colores para la terminal
GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${GREEN}--- Iniciando configuración del laboratorio ---${NC}"

# 1. Crear directorios necesarios si no existen
mkdir -p db_data sql

# 2. Asignar permisos correctos
sudo chown -R $USER:$USER ./db_data
chmod -R 755 ./db_data

# 3. Verificar si existe el .env, si no, lo crea desde el ejemplo
if [ ! -f .env ]; then
    echo "Creando archivo .env desde ejemplo..."
    cp .env.example .env
fi

# 4. Levantar la infraestructura
echo -e "${GREEN}--- Levantando servicios con Docker Compose ---${NC}"
docker compose up -d --wait

echo -e "${GREEN}--- Laboratorio listo y configurado ---${NC}"
