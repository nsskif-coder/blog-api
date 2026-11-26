# Сборка
FROM golang:1.27.3-alpine AS builder

WORKDIR /app

# Копируем файлы зависимостей
COPY go.mod go.sum ./
RUN go mod download

# Копируем исходный код
COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o main ./cmd/api/main.go

FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/main .

# папки для данных и логов
RUN mkdir -p /app/data /app/logs

EXPOSE 8080

# Запуск
CMD ["./main"]