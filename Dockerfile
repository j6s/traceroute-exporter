FROM golang:1.27 AS builder

WORKDIR /build

# Download dependencies first so this layer is reusable when only sources change
COPY go.mod ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /traceroute-exporter ./cmd/traceroute-exporter


FROM alpine:3.24

RUN apk add --no-cache tcptraceroute
COPY --from=builder /traceroute-exporter /usr/local/bin/traceroute-exporter

ENTRYPOINT ["traceroute-exporter"]
