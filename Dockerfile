FROM node:22-bookworm

# Install browser dependencies (the slow part we're pre-baking)
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      chromium \
      dbus \
      xvfb \
      ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Pre-create directories
RUN mkdir -p /var/run/dbus /data /root/.openclaw/workspace

# Default to bash
CMD ["/bin/bash"]
