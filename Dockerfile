
FROM ubuntu:22.04

FROM eclipse-temurin:21-jre-jammy

WORKDIR /app


# Argument to pass the path of the generated JAR file
ARG JAR_FILE=target/*.jar

# Copy the application's JAR file into the container
COPY ${JAR_FILE} app.jar

# Expose port 8081 to the outside world
EXPOSE 8081

# Execute the application
ENTRYPOINT ["java", "-jar", "app.jar"]
