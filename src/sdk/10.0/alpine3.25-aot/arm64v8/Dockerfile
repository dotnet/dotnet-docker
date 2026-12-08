ARG REPO=mcr.microsoft.com/dotnet/sdk
FROM $REPO:10.0.405-alpine3.25-arm64v8

RUN apk add --upgrade --no-cache \
        build-base \
        clang \
        zlib-dev
