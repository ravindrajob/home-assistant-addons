FROM ghcr.io/ravindrajob/thread2mqtt:latest

USER root
RUN apk add --no-cache jq su-exec
COPY run.sh /usr/local/bin/addon-run.sh
RUN chmod +x /usr/local/bin/addon-run.sh

ENTRYPOINT ["/usr/local/bin/addon-run.sh"]
