FROM alpine:3.24.2

COPY --chown=100:101 rootfs /

RUN apk add --no-cache clamav rsyslog clamav-libunrar && \
    mkdir /clamav /run/clamav && \
    chown clamav:clamav /clamav /run/clamav && \
    chmod +x /start.sh /usr/local/bin/clamdscan2 && \
    rm -rf /apk /tmp/* /var/cache/apk/*

USER clamav

ENTRYPOINT ["/start.sh"]
CMD []
