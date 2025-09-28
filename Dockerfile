# Use OpenJDK base image
FROM openjdk:11-jdk-slim

WORKDIR /app

COPY spring-boot-app/target/demo-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
