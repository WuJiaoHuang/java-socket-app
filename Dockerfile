# Use official OpenJDK with development tools (JDK)
FROM openjdk:8-jdk-alpine

# Set the working directory in the container
WORKDIR /app

# Copy the current directory contents to the container at /app
COPY . /app

# Compile Java source files
RUN javac Server.java Client.java

# Make port 8080 available to the world outside this container
EXPOSE 8080

# Run Server when the container launches
CMD ["java", "Server"]
