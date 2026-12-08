ARG REPO=mcr.microsoft.com/dotnet/sdk
FROM $REPO:10.0.405-azurelinux4.0-arm64v8

RUN dnf install -y --setopt=install_weak_deps=False \
        gcc \
    && dnf clean all
