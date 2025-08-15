FROM golang:1.21-alpine AS builder

WORKDIR /app
COPY . .

RUN go mod init com.docker-challenge/m && \
    go build -o main .

FROM scratch
COPY --from=builder /app/main .
CMD [ "/main" ]


