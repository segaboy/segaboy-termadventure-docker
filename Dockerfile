# Clone it
FROM alpine/git:latest AS cloner
WORKDIR /src
RUN git clone https://github.com/NaiveNeuron/TermAdventure.git .

# Built it
FROM golang:1.17-bullseye AS builder
ENV GO111MODULE=off
WORKDIR /go/src/github.com/NaiveNeuron/TermAdventure
COPY --from=cloner /src .
RUN sed -i 's|"./levels"|"github.com/NaiveNeuron/TermAdventure/levels"|g' main.go
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates && rm -rf /var/lib/apt/lists/*
ARG ENCRYPTION_KEY=example_key_1234
RUN go get ./... && \
    CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -trimpath -ldflags="-s -w -X main.encryption_key=${ENCRYPTION_KEY}" \
    -o /out/termadventure

# Run it
FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends bash ca-certificates && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Binary and a convenience symlink (some scripts say term-adventure)
COPY --from=builder /out/termadventure /usr/local/bin/termadventure
RUN ln -s /usr/local/bin/termadventure /usr/local/bin/term-adventure

# Scripts and plaintext challenge
COPY --from=builder /go/src/github.com/NaiveNeuron/TermAdventure/sample_challenge.sh /app/sample_challenge.sh
COPY --from=builder /go/src/github.com/NaiveNeuron/TermAdventure/challenger.sh      /app/challenger.sh
COPY --from=builder /go/src/github.com/NaiveNeuron/TermAdventure/sample_challenge.ta /app/sample_challenge.ta

# Make scripts executable and fix references
RUN chmod +x /app/sample_challenge.sh /app/challenger.sh && \
    sed -i 's/sample_challenge\.ta\.enc/sample_challenge\.ta/g' /app/sample_challenge.sh && \
    sed -i 's|./challenger.sh|/app/challenger.sh|g' /app/sample_challenge.sh

# Run directly (no shell wrapper)
ENTRYPOINT ["/app/sample_challenge.sh"]

