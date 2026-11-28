# Prometheus Traceroute exporter

This exporter for [prometheus](prometheus.io/) exposes traceroute information in
order to monitor the number of hops are needed to a given destination host.

## Usage

```
# Directly from source
$ go run ./cmd/traceroute-exporter --listen ':9094'

# Install the binary into $GOPATH/bin
$ go install github.com/j6s/traceroute-exporter/cmd/traceroute-exporter@latest

# Docker
$ docker run --rm -p 9094:9094 thej6s/traceroute-exporter --listen ':9094'
```

Now call `localhost:9094/metrics?destination=1.1.1.1`.
For multiple destinations, add the `destination` query parameter multiple times.

**Note:** Using the docker contains will always add an additional hop for the machine-internal
routing between the docker client and host.

## Docker images

Images are built for `linux/amd64` and `linux/arm64` and published to two registries:

| Registry                  | Image                                   |
|---------------------------|-----------------------------------------|
| Docker Hub                | `thej6s/traceroute-exporter`            |
| GitHub Container Registry | `ghcr.io/j6s/traceroute-exporter`       |

[![Docker Hub version](https://img.shields.io/docker/v/thej6s/traceroute-exporter?sort=semver&label=thej6s%2Ftraceroute-exporter)](https://hub.docker.com/r/thej6s/traceroute-exporter/tags)
[![Latest release](https://img.shields.io/github/v/tag/j6s/traceroute-exporter?sort=semver&label=ghcr.io%2Fj6s%2Ftraceroute-exporter)](https://github.com/j6s/traceroute-exporter/pkgs/container/traceroute-exporter)
[![Docker image size](https://img.shields.io/docker/image-size/thej6s/traceroute-exporter?sort=semver)](https://hub.docker.com/r/thej6s/traceroute-exporter)

### Tags

| Tag                     | Description                                                          |
|-------------------------|----------------------------------------------------------------------|
| `latest`                | The most recently released git tag                                   |
| `<git tag>` (`1.0.1`)   | Every git tag is published under its exact name                      |
| `1.0`                   | The latest `1.0.x` release                                           |
| `1`                     | The latest `1.x` release                                             |
| `dev`                   | The latest commit on `main`, regardless of releases. May be unstable |

Pre-releases (e.g. `1.1.0-rc1`) only get their own full version tag, not the `1.1` / `1` shortcuts.

`dev` and the tags of the most recent release (e.g. `latest`, `1`, `1.0`, `1.0.1`) are rebuilt
weekly to pick up updates to the base image and system packages. Older releases are not rebuilt.

## Example metrics

Called using `http://localhost:9094/metrics?destination=1.1.1.1&destination=8.8.8.8`

```
num_hops{destination="1.1.1.1"} 6
hop_roundtrip_time_ms{destination="1.1.1.1",hop="0",hostname="172.17.0.1",ip="172.17.0.1"} 0.025667
hop_roundtrip_time_ms{destination="1.1.1.1",hop="1",hostname="10.0.0.1",ip="10.0.0.1"} 0.587333
hop_roundtrip_time_ms{destination="1.1.1.1",hop="2",hostname="217.147.60.88",ip="217.147.60.88"} 6.153000
hop_roundtrip_time_ms{destination="1.1.1.1",hop="3",hostname="ae0-405.bas10.core-backbone.com",ip="5.56.19.1"} 7.243000
hop_roundtrip_time_ms{destination="1.1.1.1",hop="4",hostname="ae1-2053.prg10.core-backbone.com",ip="81.95.15.118"} 18.256000
hop_roundtrip_time_ms{destination="1.1.1.1",hop="5",hostname="nix4.cloudflare.com",ip="91.210.16.171"} 23.014333
hop_roundtrip_time_ms{destination="1.1.1.1",hop="6",hostname="one.one.one.one",ip="1.1.1.1"} 19.055333
num_hops{destination="8.8.8.8"} 7
hop_roundtrip_time_ms{destination="8.8.8.8",hop="0",hostname="172.17.0.1",ip="172.17.0.1"} 0.444000
hop_roundtrip_time_ms{destination="8.8.8.8",hop="1",hostname="10.0.0.1",ip="10.0.0.1"} 1.152000
hop_roundtrip_time_ms{destination="8.8.8.8",hop="2",hostname="217.147.60.88",ip="217.147.60.88"} 6.687000
hop_roundtrip_time_ms{destination="8.8.8.8",hop="3",hostname="217.147.60.125",ip="217.147.60.125"} 11.651333
hop_roundtrip_time_ms{destination="8.8.8.8",hop="4",hostname="sis-googl.stiegeler.com",ip="217.147.60.105"} 12.905333
hop_roundtrip_time_ms{destination="8.8.8.8",hop="5",hostname="108.170.251.193",ip="108.170.251.193"} 10.637000
hop_roundtrip_time_ms{destination="8.8.8.8",hop="6",hostname="108.170.235.245",ip="108.170.235.245"} 10.165333
hop_roundtrip_time_ms{destination="8.8.8.8",hop="7",hostname="dns.google",ip="8.8.8.8"} 10.542667
```