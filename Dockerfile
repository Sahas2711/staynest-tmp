# Use OpenJDK 17 as base
FROM openjdk:17-jdk-slim

WORKDIR /app

# Copy backend code and build using Maven
COPY StayNest/ ./
RUN apt-get update && apt-get install -y maven && mvn clean package -DskipTests

# Copy built JAR
COPY target/*.jar app.jar

# Environment variables (optional – can also set via docker-compose)
ENV SPRING_DATASOURCE_URL=jdbc:mysql://db:3306/StayNest
ENV SPRING_DATASOURCE_USERNAME=root
ENV SPRING_DATASOURCE_PASSWORD=Pass@12345
ENV SERVER_PORT=8086

EXPOSE 8086

CMD ["java", "-jar", "/app/app.jar"]
