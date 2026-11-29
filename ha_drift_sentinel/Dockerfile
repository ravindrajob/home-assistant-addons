FROM ghcr.io/ravindrajob/ha-drift-sentinel:latest

USER root
COPY run.sh /usr/local/bin/addon-run.sh
RUN chmod +x /usr/local/bin/addon-run.sh

ENTRYPOINT ["/usr/local/bin/addon-run.sh"]
