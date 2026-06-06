# Use the base image
FROM localhost:5000/25-jdk-local:latest

# Set the working directory inside the container
WORKDIR /app

# Copy the packaged JAR file into the container
COPY target/demo-k8-1.0.0.jar /app/app.jar

# Specify the command to run your application
CMD ["java", "-jar", "app.jar"]