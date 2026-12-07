ARG REPO=mcr.microsoft.com/dotnet/sdk
FROM $REPO:10.0.404-azurelinux4.0-amd64

RUN dnf install -y --setopt=install_weak_deps=False \
        gcc \
    && dnf clean all
