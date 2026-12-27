ARG BUILD_FROM
FROM ${BUILD_FROM}

# Copy entrypoint wrapper that configures persistent storage before application startup.
# The wrapper creates a symlink from /homey/user to /data to map the application's expected
# data location to Home Assistant's persistent storage directory.
COPY rootfs/usr/local/bin/entrypoint-wrapper.sh /usr/local/bin/entrypoint-wrapper.sh
RUN chmod a+x /usr/local/bin/entrypoint-wrapper.sh

# Copy wrapper script that intercepts rrdcached calls to handle path resolution issues.
# Baked into the image to avoid runtime script generation.
COPY rootfs/usr/local/bin/rrdcached /usr/local/bin/rrdcached
RUN chmod a+x /usr/local/bin/rrdcached

# Proxy that makes the Homey Web App work with Home Assistant Ingress.
RUN apt-get update \
  && apt-get install -y --no-install-recommends nginx \
  && rm -rf /var/lib/apt/lists/*
COPY rootfs/etc/nginx/ingress.conf.template /etc/nginx/ingress.conf.template
COPY rootfs/usr/local/bin/ingress-proxy.sh /usr/local/bin/ingress-proxy.sh
RUN chmod a+x /usr/local/bin/ingress-proxy.sh

# Override ENTRYPOINT so the wrapper runs before the base image's CMD.
# The base image's CMD will be passed as arguments to the wrapper.
ENTRYPOINT ["/usr/local/bin/entrypoint-wrapper.sh"]

