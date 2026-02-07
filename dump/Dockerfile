FROM alpine:3.23.3

RUN apk --no-cache add bash curl grep coreutils

COPY dump.sh /app/dump.sh

RUN ["chmod", "+x", "/app/dump.sh"]

ENTRYPOINT ["bash", "-c"]