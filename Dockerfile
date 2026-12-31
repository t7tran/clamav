FROM alpine:3.25.1

COPY --chown=100:101 rootfs /

# the base image waits for its next release, so take the fixes Alpine has published since
RUN apk upgrade --no-cache && \
    apk add --no-cache clamav rsyslog clamav-libunrar && \
    mkdir /clamav /run/clamav && \
    chown clamav:clamav /clamav /run/clamav && \
    chmod +x /start.sh /usr/local/bin/clamdscan2 && \
    rm -rf /apk /tmp/* /var/cache/apk/*

USER clamav

ENTRYPOINT ["/start.sh"]
CMD []
