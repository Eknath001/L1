# Stage 1: Build with Maven
FROM maven:3.9.6-eclipse-temurin-21-alpine AS builder

WORKDIR /app
# Copy pom.xml separately to leverage Docker layer caching
COPY pom.xml .
# Download dependencies first (will be cached if pom.xml doesn't change)
RUN mvn dependency:go-offline -B

# Copy source code and build
COPY src ./src
RUN mvn clean package -DskipTests -B

# Extract the JAR layers for better caching in the final image
RUN mkdir -p target/extracted
RUN java -Djarmode=layertools -jar target/*.jar extract --destination target/extracted

# Stage 2: Use lightweight JRE-slim image
FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

# Create a non-root user
RUN addgroup --system --gid 1001 appgroup && \
    adduser --system --uid 1001 --ingroup appgroup appuser

# Copy the extracted layers in the correct order for better caching
COPY --from=builder /app/target/extracted/dependencies/ ./
COPY --from=builder /app/target/extracted/spring-boot-loader/ ./
COPY --from=builder /app/target/extracted/snapshot-dependencies/ ./
COPY --from=builder /app/target/extracted/application/ ./

# Set ownership to non-root user
RUN chown -R appuser:appgroup /app
USER appuser

# Expose the port (adjust to match your application)
EXPOSE 8081

# Set JVM options for containers
ENV JAVA_OPTS="-Xms128m -Xmx256m -XX:+UseContainerSupport -Djava.security.egd=file:/dev/./urandom"

# Run the application
ENTRYPOINT ["java", "org.springframework.boot.loader.launch.JarLauncher"]

RUN mvn clean package -DskipTests

# Stage 2: Use lightweight distroless base
FROM gcr.io/distroless/java21-debian12

WORKDIR /app
COPY --from=builder /app/target/*.jar app.jar

EXPOSE 8081
CMD ["app.jar"]
