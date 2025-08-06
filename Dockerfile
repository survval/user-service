# Use a lightweight OpenJDK image
FROM openjdk:17-jdk-slim

# Set working directory inside the container
WORKDIR /app

# Copy the JAR file(built by Maven) from host to container
COPY target/user-service.jar user-service.jar

# Expose the app port (must match server.port)
EXPOSE 8081

# Start and Run the Spring Boot app
ENTRYPOINT ["java", "-jar", "user-service.jar"]
