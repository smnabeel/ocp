# Use the base image
FROM localhost:5000/25-jdk-local:latest

# Set the working directory inside the container
WORKDIR /app

# Create a non-root system user
RUN useradd -ms /bin/bash appuser

# Pre-create the log directory and assign ownership to appuser
RUN mkdir -p /app/logs && chown -R appuser:appuser /app/logs

# Switch security context
USER appuser

# Copy the packaged JAR file into the container
COPY target/demo-k8-1.0.0.jar /app/app.jar

# Specify the command to run your application
CMD ["java", "-jar", "app.jar"]

# podman run -d -p 8880:8081 -v C:\Users\hp\logs\demo-k8-1.0.0:/app/logs:Z localhost/demo-k8-1.0.0