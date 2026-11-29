DOCUMENTACIÓN TÉCNICA DE PROYECTO — SISTEMA SGR
Guía de Instalación Local y Despliegue en AWS
Procedimiento paso a paso para levantar el proyecto Django en entorno de desarrollo y su publicación en
producción con MariaDB, Gunicorn, Nginx y HTTPS.
Repositorio / Proyecto: Proyecto-Municipalidad | Producción: https://sgr-muni-ls.duckdns.org | IP Elástica:
35.171.31.212
1. Arquitectura y Versiones del Entorno
El Sistema de Gestión (SGR) fue desarrollado en Python utilizando el framework Django con base
de datos relacional compatible con MySQL. Para su despliegue en producción se utilizó una
instancia EC2 en Amazon Web Services (AWS) con proxy inverso Nginx, servidor de aplicaciones
Gunicorn y cifrado SSL/TLS mediante Let's Encrypt.
Componente Entorno Local (Desarrollo) Entorno AWS (Producción)
Sistema Operativo Windows (terminal Git Bash) Amazon Linux 2023 (instancia EC2)
Lenguaje Python 3.12 Python 3.12 (entorno virtual venv )
Framework Web Django (configuración DEBUG =
True )
Django 5.2 LTS ( DEBUG = False )
Motor de Base de Datos MySQL local
( sgr_municipalidad )
MariaDB 10.5.29 (compatible con MySQL)
Conector BD (Driver) PyMySQL
( django.db.backends.mysql )
PyMySQL
( django.db.backends.mysql )
Servidor Web / WSGI Servidor integrado ( runserver ) Gunicorn (puerto 8000 local) + Nginx
(80/443)
Dominio y Seguridad 127.0.0.1 / localhost
(HTTP)
sgr-muni-ls.duckdns.org (HTTPS /
Certbot)
2. Instalación y Ejecución en Entorno Local
Esta sección describe los pasos necesarios para clonar, configurar y ejecutar el sistema en un
equipo local para desarrollo o pruebas.
2.1 Requisitos previos
Tener instalados Python 3.12, Git (con Git Bash en Windows) y un motor de base de datos
MySQL o MariaDB en ejecución en 127.0.0.1 .
Contar con acceso al repositorio Git del proyecto y, opcionalmente, al archivo de respaldo
sgr_municipalidad.sql con los datos de prueba.
Guía de Instalación Local y Despliegue en AWS — SGR Page 1 of 8
2.2 Clonación del repositorio y entorno virtual
Abrir una terminal en la carpeta de trabajo deseada, clonar el proyecto, crear el entorno virtual e
instalar las librerías requeridas:
git clone <URL_DEL_REPOSITORIO> Proyecto-Municipalidad
cd Proyecto-Municipalidad
python -m venv venv
# Activar entorno virtual en Windows (Git Bash):
source venv/Scripts/activate
pip install --upgrade pip
pip install -r requirements.txt
pip install "django>=5.2,<5.3" pymysql python-decouple pillow
2.3 Configuración de base de datos local y archivo .env
En el archivo config/settings.py , el proyecto viene preconfigurado para conectarse a la base de
datos sgr_municipalidad en 127.0.0.1 (usuario root sin contraseña en desarrollo). Primero se
crea la base de datos en el motor local:
CREATE DATABASE sgr_municipalidad
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
Para habilitar el envío de correos institucionales (recuperación de contraseñas y notificaciones), se
utiliza la librería python-decouple leyendo un archivo .env en la raíz de Proyecto-
Municipalidad (este archivo no se sube a GitHub):
EMAIL_HOST_USER=tu_correo@gmail.com
EMAIL_HOST_PASSWORD=tu_clave_de_aplicacion
2.4 Migraciones, carga de datos y ejecución local
Una vez creada la base de datos, se aplican las migraciones de Django para construir las tablas (o
bien se importa el respaldo sgr_municipalidad.sql ) y se inicia el servidor local de pruebas:
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
Al iniciar el servidor, el sistema queda disponible en http://127.0.0.1:8000 . Si se requiere
respaldar la base local para subirla a la nube, se exporta el archivo sgr_municipalidad.sql desde
el gestor de base de datos.
Guía de Instalación Local y Despliegue en AWS — SGR Page 2 of 8
3. Despliegue en Producción sobre AWS (EC2)
Para publicar el sistema en Internet con disponibilidad continua y dirección fija se aprovisionó una
instancia EC2 en AWS utilizando Amazon Linux 2023.
3.1 Infraestructura, IP Elástica y Grupo de Seguridad
1. Se lanzó una instancia EC2 con Amazon Linux 2023 y se generó el par de claves SSH ( SGR.pem )
para administración remota segura.
2. Se asignó y asoció una IP Elástica fija ( 35.171.31.212 ) para evitar que la dirección pública
cambie al detener e iniciar la instancia.
3. En el Grupo de Seguridad (Firewall de AWS) se habilitaron únicamente los puertos de entrada
estrictamente necesarios: 22 (SSH), 80 (HTTP) y 443 (HTTPS). Los puertos internos de base de
datos (3306) y aplicación (8000) permanecen cerrados al exterior.
3.2 Configuración de MariaDB 10.5.29 y usuario dedicado
Con MariaDB, Python 3.12, Git y Nginx instalados y activos en el servidor, se creó la base de datos
sgr_municipalidad y un usuario dedicado ( sgr_user ) bajo el principio de menor privilegio,
evitando que la aplicación utilice la cuenta root :
sudo mysql <<'EOF'
CREATE DATABASE IF NOT EXISTS sgr_municipalidad
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'sgr_user'@'localhost' IDENTIFIED BY
'<contraseña_segura>';
CREATE USER IF NOT EXISTS 'sgr_user'@'127.0.0.1' IDENTIFIED BY
'<contraseña_segura>';
GRANT ALL PRIVILEGES ON sgr_municipalidad.* TO 'sgr_user'@'localhost';
GRANT ALL PRIVILEGES ON sgr_municipalidad.* TO 'sgr_user'@'127.0.0.1';
FLUSH PRIVILEGES;
EOF
3.3 Clonación en el servidor y ajuste a Django 5.2 LTS
Dentro de /home/ec2-user se clonó el repositorio, se creó el entorno virtual con Python 3.12 y se
instalaron las dependencias junto con Gunicorn:
git clone <URL_DEL_REPOSITORIO> Proyecto-Municipalidad
cd Proyecto-Municipalidad
python3.12 -m venv venv
source venv/bin/activate
pip install --upgrade pip
if [ -f requirements.txt ]; then pip install -r requirements.txt; fi
pip install "django>=5.2,<5.3" pymysql python-decouple pillow gunicorn
Guía de Instalación Local y Despliegue en AWS — SGR Page 3 of 8
Nota técnica de compatibilidad: Al instalar la última versión de Django (6.1.2), el motor exigía
MariaDB 10.11 o superior, mientras que el repositorio oficial de Amazon Linux 2023 provee MariaDB
10.5.29. Se fijó Django 5.2 LTS (versión de soporte extendido totalmente compatible con MariaDB
10.5) y se declaró explícitamente DEFAULT_AUTO_FIELD = 'django.db.models.BigAutoField' para
mantener la consistencia de claves primarias sin alterar migraciones existentes.
3.4 Ajustes de producción en settings.py y archivos estáticos
Al final de config/settings.py en el servidor se añadieron los parámetros de producción
(desactivando DEBUG , apuntando a sgr_user y definiendo STATIC_ROOT ), y luego se recopilaron
los archivos estáticos:
cat <<'EOF' >> config/settings.py
# === AJUSTES DE DESPLIEGUE AWS ===
DEBUG = False
ALLOWED_HOSTS = ['35.171.31.212', '127.0.0.1', 'localhost']
CSRF_TRUSTED_ORIGINS = ['http://35.171.31.212']
DATABASES['default']['USER'] = 'sgr_user'
DATABASES['default']['PASSWORD'] = '<contraseña_segura>'
STATIC_ROOT = BASE_DIR / 'staticfiles'
DEFAULT_AUTO_FIELD = 'django.db.models.BigAutoField'
EOF
mkdir -p media
python manage.py migrate
python manage.py collectstatic --noinput
3.5 Carga y migración del respaldo de base de datos
Desde el equipo local (Git Bash) se restringieron los permisos de la clave privada SSH y se transfirió
el archivo sgr_municipalidad.sql al servidor mediante scp :
chmod 400 ~/Downloads/SGR.pem
scp -i ~/Downloads/SGR.pem ~/Downloads/sgr_municipalidad.sql ec2-
user@35.171.31.212:~/
Posteriormente, en la consola de AWS se adaptó la colación generada por MySQL 8
( utf8mb4_0900_ai_ci ) a una colación compatible con MariaDB 10.5 ( utf8mb4_unicode_ci ), se
importó el respaldo completo y se sincronizaron las migraciones pendientes:
sed -i 's/utf8mb4_0900_ai_ci/utf8mb4_unicode_ci/g' ~/sgr_municipalidad.sql
sudo mysql -e "DROP DATABASE IF EXISTS sgr_municipalidad; CREATE DATABASE
sgr_municipalidad CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
sudo mysql sgr_municipalidad < ~/sgr_municipalidad.sql
cd ~/Proyecto-Municipalidad && source venv/bin/activate
python manage.py migrate
Guía de Instalación Local y Despliegue en AWS — SGR Page 4 of 8
3.6 Servicio Gunicorn (systemd)
Para ejecutar Django de forma estable en segundo plano y asegurar su arranque automático con el
sistema operativo, se creó el servicio /etc/systemd/system/gunicorn.service escuchando
únicamente en la interfaz local 127.0.0.1:8000 :
sudo tee /etc/systemd/system/gunicorn.service > /dev/null <<'EOF'
[Unit]
Description=Gunicorn SGR Municipalidad
After=network.target mariadb.service
[Service]
User=ec2-user
Group=ec2-user
WorkingDirectory=/home/ec2-user/Proyecto-Municipalidad
ExecStart=/home/ec2-user/Proyecto-Municipalidad/venv/bin/gunicorn --workers 3 --
bind 127.0.0.1:8000 config.wsgi:application
Restart=always
[Install]
WantedBy=multi-user.target
EOF
sudo systemctl daemon-reload
sudo systemctl enable --now gunicorn
3.7 Configuración de Nginx como Proxy Inverso
Se otorgó permiso de recorrido a /home/ec2-user para que Nginx pueda leer los recursos estáticos
y multimedia, y se configuró el bloque de servidor en /etc/nginx/conf.d/sgr.conf :
Guía de Instalación Local y Despliegue en AWS — SGR Page 5 of 8
chmod 755 /home/ec2-user
sudo tee /etc/nginx/conf.d/sgr.conf > /dev/null <<'EOF'
server {
listen 80;
server_name 35.171.31.212;
client_max_body_size 15M;
location /static/ {
alias /home/ec2-user/Proyecto-Municipalidad/staticfiles/;
}
location /media/ {
alias /home/ec2-user/Proyecto-Municipalidad/media/;
}
location / {
proxy_pass http://127.0.0.1:8000;
proxy_set_header Host $host;
proxy_set_header X-Real-IP $remote_addr;
proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
proxy_set_header X-Forwarded-Proto $scheme;
}
}
EOF
sudo nginx -t
sudo systemctl restart nginx
4. Configuración de Dominio y Cifrado HTTPS (SSL/TLS)
Para emitir un certificado SSL válido y reconocido por los navegadores sin alertas de seguridad, se
vinculó un subdominio gratuito mediante DuckDNS y se automatizó el certificado con Certbot (Let's
Encrypt).
4.1 Registro del dominio y autorización en Django / Nginx
1. En DuckDNS se registró el subdominio sgr-muni-ls.duckdns.org apuntando a la IP Elástica
35.171.31.212 .
2. Se verificó la resolución DNS desde el servidor con getent hosts sgr-muni-ls.duckdns.org .
3. Se actualizó config/settings.py y el archivo de Nginx para aceptar el dominio y reconocer el
tráfico HTTPS detrás del proxy inverso:
Guía de Instalación Local y Despliegue en AWS — SGR Page 6 of 8
cat <<'EOF' >> ~/Proyecto-Municipalidad/config/settings.py
# === AJUSTES HTTPS ===
ALLOWED_HOSTS = ['35.171.31.212', 'sgr-muni-ls.duckdns.org', '127.0.0.1',
'localhost']
CSRF_TRUSTED_ORIGINS = ['https://sgr-muni-ls.duckdns.org', 'http://sgr-muni-
ls.duckdns.org', 'http://35.171.31.212']
SECURE_PROXY_SSL_HEADER = ('HTTP_X_FORWARDED_PROTO', 'https')
EOF
sudo sed -i "s/server_name .*/server_name 35.171.31.212 sgr-muni-ls.duckdns.org;/"
/etc/nginx/conf.d/sgr.conf
sudo nginx -t
sudo systemctl restart gunicorn nginx
4.2 Instalación de Certbot y emisión del certificado SSL
En Amazon Linux 2023 se instaló Certbot dentro de un entorno virtual aislado en /opt/certbot/ y
se generó el certificado para sgr-muni-ls.duckdns.org , configurando automáticamente la
redirección permanente de HTTP a HTTPS:
sudo dnf install -y augeas-libs
sudo python3.12 -m venv /opt/certbot/
sudo /opt/certbot/bin/pip install --upgrade pip
sudo /opt/certbot/bin/pip install certbot certbot-nginx
sudo ln -sf /opt/certbot/bin/certbot /usr/bin/certbot
sudo certbot --nginx -d sgr-muni-ls.duckdns.org
Finalizado el asistente, la aplicación quedó accesible de forma segura en https://sgr-muni-
ls.duckdns.org con el certificado activo.
5. Medidas de Seguridad Implementadas y Operación
La siguiente tabla resume los controles de seguridad activos en producción por cada capa de la
arquitectura:
Capa Controles Implementados
Red e Infraestructura Cifrado HTTPS (SSL/TLS) con Let's Encrypt y redirección automática desde HTTP;
AWS Security Groups restringidos a puertos 22, 80 y 443; acceso SSH exclusivo por
llave criptográfica SGR.pem ( chmod 400 ); aislamiento de Gunicorn en
127.0.0.1:8000 detrás de Nginx con límite de carga de 15M .
Aplicación Web
(Django)
Modo producción ( DEBUG = False ) con pantallas personalizadas de error
(incluyendo vista dedicada para fallos CSRF); validación de tokens CSRF con
CSRF_TRUSTED_ORIGINS ; restricción de ALLOWED_HOSTS ; prevención nativa
contra Inyección SQL (ORM parametrizado) y XSS (escape de plantillas); gestión de
credenciales fuera del código fuente mediante python-decouple y .env .
Guía de Instalación Local y Despliegue en AWS — SGR Page 7 of 8
Capa Controles Implementados
Base de Datos y
Auditoría
MariaDB accesible únicamente en red local ( 127.0.0.1 ); usuario dedicado
sgr_user con privilegios acotados exclusivamente a sgr_municipalidad ;
almacenamiento de contraseñas de usuarios mediante hashing seguro (PBKDF2 de
Django); control de acceso por roles y registro de acciones en
BitacoraAuditoria .
Operación de encendido y apagado en AWS: Debido a que mariadb , gunicorn y nginx están
habilitados con systemd y la instancia cuenta con IP Elástica fija, basta con Detener (Stop) e Iniciar
(Start) la instancia EC2 desde la consola de AWS sin ejecutar comandos adicionales. En caso
excepcional de requerir verificación manual tras reiniciar, ejecutar: sudo systemctl restart mariadb
gunicorn nginx .
Guía de Instalación Local y Despliegue en AWS — SGR Page 8 of 8
