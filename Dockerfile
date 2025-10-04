FROM golang:1.24.5 AS builder

WORKDIR /app

COPY go.mod ./

# download dependencies
RUN go mod download

# cp the rest of the files
COPY . .

# Build the Go binary
RUN go build -o url_shortener main.go

# STEP 2: Create a lightweight runtime image
FROM alpine:latest

# Set working directory in runtime container
WORKDIR /root/

# Copy only the compiled binary from the builder stage
COPY --from=builder /app/url_shortener .

# Expose the port your Go app listens on
EXPOSE 3000

# Command to run the application
CMD ["./url_shortener"]
