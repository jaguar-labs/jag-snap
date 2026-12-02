FROM openresty/openresty:1.31.9.1-alpine

# Where snapshot downloads are proxied: the validator's RPC port for Agave
# (default), the [snapshots.server] port for Firedancer (127.0.0.1:8902).
ARG SNAPSHOT_UPSTREAM=127.0.0.1:8899

# Copy NGINX configuration, then fill in the snapshot upstream
COPY nginx.conf /usr/local/openresty/nginx/conf/nginx.conf
RUN sed -i "s/@SNAPSHOT_UPSTREAM@/${SNAPSHOT_UPSTREAM}/" /usr/local/openresty/nginx/conf/nginx.conf \
 && ! grep -q "@SNAPSHOT_UPSTREAM@" /usr/local/openresty/nginx/conf/nginx.conf

# Expose port for RPC and snapshot access
EXPOSE 18899

# Run OpenResty in foreground
CMD ["/usr/local/openresty/bin/openresty", "-g", "daemon off;"]
