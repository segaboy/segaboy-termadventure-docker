# Stage 1: Build TeamAdventure for source
FROM golang:1.22 AS builder
WORKDIR /app

#Download source
RUN git clone https://github.com/NaiveNeuron/TermAdventure.git 

#Build it
RUN go build -o termadventure main.go

# Stage 2: Build an environment for play
FROM ubuntu:20.04

# Install dependencies
RUN apt-get update && \
    apt-get install -y ca-certificates

# Change into directory for binary to be copied
WORKDIR /app

# Copy binary
COPY --from=builder /app/termadventure .

# Change permissions, just in case
RUN chmod +x ./termadventure

# Run it
ENTRYPOINT ["./termadventure"]
