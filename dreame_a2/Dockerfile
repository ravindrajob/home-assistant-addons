FROM ghcr.io/ravindrajob/dreamea2:latest

USER root
COPY run.sh /usr/local/bin/addon-run.sh
RUN chmod +x /usr/local/bin/addon-run.sh

USER appuser
WORKDIR /app/backend
ENTRYPOINT ["/usr/local/bin/addon-run.sh"]
