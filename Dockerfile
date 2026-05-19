# =========================
# Stage 1 - Build Application
# =========================
FROM golang:1.25-alpine AS builder

WORKDIR /app

# Copy go mod
COPY app/go.mod .
COPY app/go.sum .

# Download dependencies
RUN go mod download

# Copy source code
COPY app/ .

# Build binary
RUN CGO_ENABLED=0 GOOS=linux go build -o main .

# =========================
# Stage 2 - Run Application
# =========================
FROM alpine:latest

WORKDIR /root/

# Copy binary from builder
COPY --from=builder /app/main .

# Expose application port
EXPOSE 8080

# Run application
CMD ["./main"]