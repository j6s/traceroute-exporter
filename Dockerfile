FROM golang:1.27 AS builder

COPY ./ /build
RUN go build -o /traceroute-exporter /build/main.go


FROM alpine:3.24

RUN apk add --no-cache tcptraceroute libc6-compat
COPY --from=builder /traceroute-exporter /usr/local/bin/traceroute-exporter

ENTRYPOINT traceroute-exporter
