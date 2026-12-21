FROM golang:1.26-bookworm AS build
WORKDIR /build
COPY backend-go/go.mod backend-go/go.sum ./
RUN go mod download
COPY backend-go/ ./
RUN CGO_ENABLED=0 go build -trimpath -o /out/livina-api ./cmd/api
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates ffmpeg && rm -rf /var/lib/apt/lists/* && useradd -u 10001 -m livina && mkdir -p /var/lib/livina/media && chown -R livina:livina /var/lib/livina
WORKDIR /app
COPY --from=build /out/livina-api /usr/local/bin/livina-api
COPY backend-go/migrations ./migrations
COPY supabase/migrations ./organizer-migrations
ENV ORGANIZER_MIGRATIONS_DIR=/app/organizer-migrations MEDIA_DIR=/var/lib/livina/media
USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["livina-api"]
