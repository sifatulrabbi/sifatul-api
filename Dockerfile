FROM golang:1.27.4-alpine AS builder

RUN apk add --no-cache gcc musl-dev

WORKDIR /app

ENV CGO_ENABLED=1
ENV GOENV=production
ENV GIN_MODE=release
ENV PORT=9876
ENV SMTP_PORT_SSL=465
ENV SMTP_PORT_TLS=587

COPY go.mod go.sum ./

RUN go mod download

COPY . ./

RUN go build -o ./sifatul-api ./cmd/sifatul-api/main.go


FROM alpine:3.22

WORKDIR /app

ENV GOENV=production
ENV GIN_MODE=release
ENV PORT=9876
ENV SMTP_PORT_SSL=465
ENV SMTP_PORT_TLS=587

COPY --from=builder ./app/sifatul-api ./

EXPOSE 9876

CMD [ "./sifatul-api" ]
