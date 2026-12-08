ARG REPO=mcr.microsoft.com/dotnet/sdk
FROM $REPO:11.0.101-alpine3.25-arm64v8

RUN apk add --upgrade --no-cache \
        gcc \
        musl-dev \
        zlib-dev
