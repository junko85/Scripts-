Este script es un aporte para aquellos que desean hacer salvas comprimidas de Base de Datos MariaDB
para usarlo se mecesita privilegios sudo 
#################
Pasos
##################
1- Modificar los campos para establecer la conexion remora al servidor de base de datos y a la base de datos 

2- Otorgar permisos solo de ejecucion del salva_db_mysql.sh

chmod +x salva_db_mysql.sh

3- Ejecutar script
./salva_db_mysql.sh

el script te preguntara la clave de acceso del usuario declarado para conectarse al servidor de base de datos y comenzar a ejecutar el script.

Nota: Modificar estos valoresHOST, PORT ,USER, DATABASE,BACKUP_DIR, MAX_DAYS segun se requiera para trabajarlo en otros servidores de base de datos. 

