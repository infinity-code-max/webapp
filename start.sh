#!/bin/bash

# Start MySQL
service mysql start

# Wait for MySQL to initialize
sleep 10

# Create DB and table (optional init)
mysql -u root <<EOF
CREATE DATABASE IF NOT EXISTS userdb;
USE userdb;
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50),
  email VARCHAR(100),
  password VARCHAR(255)
);
EOF

# Start Tomcat
/opt/tomcat/bin/catalina.sh run
