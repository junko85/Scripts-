#!/bin/bash

# Desarrollado por Luis Hernandez Junco 

# Configuración
HOST="IP DEL SERVIDOR"
PORT="Puerto de escucha de mysql"
USER="usuariode DB"
DATABASE="Nombre de la Base de datos a exportar"
BACKUP_DIR=" Directorio hacia donde deseas descargar la DB"
MAX_DAYS=7  # Máximo de días para conservar backups
DATE=$(date +%Y%m%d)
OUTPUT_FILE="$BACKUP_DIR/$DATABASE-$DATE.sql"
COMPRESSED_FILE="$OUTPUT_FILE.tar.gz"
MYSQLDUMP_OPTIONS="--max_allowed_packet=100M --single-transaction --quick"

# Crear directorio de backup si no existe
mkdir -p $BACKUP_DIR

# Mensaje de inicio
echo "📅 Iniciando backup de $DATABASE ($DATE)..."

# Ejecutar mysqldump
mysqldump $MYSQLDUMP_OPTIONS -h $HOST -u $USER -p -P $PORT $DATABASE > $OUTPUT_FILE

# Verificar si mysqldump se ejecutó correctamente
if [ $? -eq 0 ]; then
    echo "✅ Volcado SQL creado exitosamente: $OUTPUT_FILE"

    # Comprimir el archivo
    tar -czf $COMPRESSED_FILE -C $BACKUP_DIR $(basename $OUTPUT_FILE)
    
    # Borrar el archivo sin comprimir
    rm -f $OUTPUT_FILE

    echo "📦 Backup comprimido guardado como: $COMPRESSED_FILE"

    # Eliminar archivos antiguos
    find $BACKUP_DIR -type f -name "*.tar.gz" -mtime +$MAX_DAYS -exec rm {} \;
    echo "🧹 Backups anteriores a $MAX_DAYS días eliminados."

else
    echo "❌ Error al crear el volcado de la base de datos."
    exit 1
fi
