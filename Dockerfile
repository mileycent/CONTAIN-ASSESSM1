# ========================================================
# STAGE 1: Build the Go binary
# ========================================================
FROM golang:1.25-alpine AS builder

# Install build dependencies
RUN apk add --no-cache git ca-certificates

# Set the working directory to the exact directory where go.mod lives
WORKDIR /app/Server/MuchToDo

# Copy the dependency files from your local subfolder into the container
COPY Server/MuchToDo/go.mod ./
COPY Server/MuchToDo/go.s[u]m ./ 

# Download dependencies
RUN go mod download

# Copy everything from your local directory into the container's root
COPY . /app

# Run the build directly inside the module directory context
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o /app/much-to-do ./cmd/api/main.go


# ========================================================
# STAGE 2: Final lightweight runtime environment
# ========================================================
FROM alpine:3.19

# Add system CA certificates
RUN apk add --no-cache ca-certificates

# Security Best Practice: Create a custom non-root system user and group
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Set an isolated runtime directory
WORKDIR /home/appuser

# Copy only the compiled binary from the builder stage
COPY --from=builder /app/much-to-do .

# HACK/FIX FOR VIPER: Create an empty template .env file.
# This forces Viper's AutomaticEnv() to register and bind incoming OS environment variables.
RUN touch .env && \
    echo "PORT=" >> .env && \
    echo "MONGO_URI=" >> .env && \
    echo "DB_NAME=" >> .env && \
    echo "JWT_SECRET_KEY=" >> .env && \
    echo "REDIS_ADDR=" >> .env

# Change ownership of the folder to the non-root user
RUN chown -R appuser:appgroup /home/appuser

# Switch execution context to the secure non-root user
USER appuser

# Document that the container processes listen on port 8080
EXPOSE 8080

# Configure an explicit container health check targeted at the application's /health endpoint
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost:8080/health || exit 1

# Execute the application binary
ENTRYPOINT ["./much-to-do"]