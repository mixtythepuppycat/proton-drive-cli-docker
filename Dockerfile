FROM debian:bookworm-slim

# Install dependencies
RUN apt-get update && apt-get install -y \
    ca-certificates \
    pass \
    gnupg \
     && rm -rf /var/lib/apt/lists/*

# Download the Proton Drive CLI binary
ADD --chmod=0755 \
    https://proton.me/download/drive/cli/0.9.0/linux-x64/proton-drive \
    /usr/local/bin/proton-drive

# Force headless pass storage instead of D-Bus/libsecret
ENV PROTON_DRIVE_CREDENTIALS_STORE="pass"
ENV HOME=/data

COPY --chmod=0755 entrypoint.sh /usr/local/bin/entrypoint.sh

VOLUME ["/data"]
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]