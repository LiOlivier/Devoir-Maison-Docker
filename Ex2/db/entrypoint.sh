#!/bin/sh
set -e

# Initialisation uniquement si la base n'existe pas
if [ ! -d "/var/lib/mysql/mysql" ]; then
  echo "Initialisation de MariaDB..."
  mysql_install_db --user=mysql --datadir=/var/lib/mysql --auth-root-authentication-method=normal

  echo "Démarrage temporaire de MariaDB..."
  mysqld_safe --user=mysql --datadir=/var/lib/mysql --skip-networking &
  TEMP_PID=$!

  echo "⏳ Attente de la création du socket..."
  while [ ! -e /run/mysqld/mysqld.sock ]; do
    sleep 1
  done
  mariadb -uroot <<-EOF
    CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
    CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
    GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
    ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
    FLUSH PRIVILEGES;
EOF

  mysqladmin -uroot -p"${MYSQL_ROOT_PASSWORD}" shutdown || true
  rm -f /var/lib/mysql/*.pid /var/lib/mysql/*.err || true
fi

exec mysqld_safe --user=mysql --datadir=/var/lib/mysql --bind-address=0.0.0.0 --port=3306
