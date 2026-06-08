# Multi-stage build for Flowable
FROM maven:3.9-eclipse-temurin-17-alpine AS builder

WORKDIR /build

# Copy only pom files first for better caching
COPY pom.xml .
COPY .mvn .mvn
COPY modules modules
COPY build-tools build-tools
COPY distro distro

# Build with distro profile to create distribution
RUN mvn clean install -DskipTests -P distro -q

# Extract and prepare the application
RUN cd distro/target && \
    for file in *.zip; do unzip -q "$file" && break; done && \
    ls -la

# Runtime stage
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Copy built artifacts from builder
COPY --from=builder /build/distro/target/flowable-*/ .

# Expose port
EXPOSE 8080

# Set environment for PostgreSQL
ENV SPRING_DATASOURCE_URL=jdbc:postgresql://postgres:5432/flowable
ENV SPRING_DATASOURCE_USERNAME=flowable
ENV SPRING_DATASOURCE_PASSWORD=flowable
ENV SPRING_DATASOURCE_DRIVER_CLASS_NAME=org.postgresql.Driver

# Start the application
CMD ["./flowable-rest.sh"]
