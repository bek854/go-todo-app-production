FROM golang:1.21-alpine AS builder
WORKDIR /app
COPY go.mod ./
COPY main.go ./
RUN go build -o app .
FROM alpine:latest  
WORKDIR /root/
COPY --from=builder /app/app .
CMD ["./app"]
