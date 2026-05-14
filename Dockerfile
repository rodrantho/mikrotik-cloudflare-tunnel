# Etapa 1: Compilación
FROM golang:latest AS builder
RUN apt-get update && apt-get install -y git
WORKDIR /app
RUN git clone https://github.com/cloudflare/cloudflared.git .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=arm GOARM=5 go build -a -installsuffix cgo -v -o cloudflared ./cmd/cloudflared

# Etapa 2: Imagen Final (Busybox)
FROM arm32v5/busybox:latest
COPY --from=builder /app/cloudflared /bin/cloudflared
RUN chmod +x /bin/cloudflared
ENTRYPOINT ["/bin/cloudflared", "tunnel", "--no-autoupdate", "run"]
