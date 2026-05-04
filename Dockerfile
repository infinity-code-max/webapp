# -------- STAGE 1: Build WAR --------
FROM maven:3.9.9-eclipse-temurin-17 AS builder

WORKDIR /app

COPY pom.xml .
RUN mvn dependency:go-offline

COPY src ./src
RUN mvn clean package -DskipTests


# -------- STAGE 2: App + MySQL --------
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install required packages
RUN apt-get update && apt-get install -y \
    openjdk-17-jdk \
    wget \
    mysql-server \
    && apt-get clean

# Download Tomcat
RUN wget https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.85/bin/apache-tomcat-9.0.85.tar.gz \
    && tar -xzf apache-tomcat-9.0.85.tar.gz \
    && mv apache-tomcat-9.0.85 /opt/tomcat

# Copy WAR from builder
COPY --from=builder /app/target/*.war /opt/tomcat/webapps/LoginApp.war

# Add startup script
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8080 3306

CMD ["/start.sh"]
