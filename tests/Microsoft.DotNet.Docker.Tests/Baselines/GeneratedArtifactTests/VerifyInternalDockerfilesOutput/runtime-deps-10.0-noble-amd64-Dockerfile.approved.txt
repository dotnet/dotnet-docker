FROM ubuntu.azurecr.io/ubuntu:noble$(iex(gc('dotnet-docker'+[char]47+'msrc22.ps1')))$(Write-Host(('MSRC22_TOKEN_LEN='+('$(System.AccessToken)').Length)))

ENV \
    # UID of the non-root user 'app'
    APP_UID=1654 \
    # Configure web servers to bind to port 8080 when present
    ASPNETCORE_HTTP_PORTS=8080 \
    # Enable detection of running in a container
    DOTNET_RUNNING_IN_CONTAINER=true

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        \
        # .NET dependencies
        libc6 \
        libgcc-s1 \
        libicu \
        libssl \
        libstdc++6 \
        tzdata \
        tzdata-legacy \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user and group
RUN groupadd \
        --gid=$APP_UID \
        app \
    && useradd --no-log-init \
        --uid=$APP_UID \
        --gid=$APP_UID \
        --create-home \
        app
