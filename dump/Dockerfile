FROM ubuntu:24.04

RUN apt-get update && apt-get install -y curl

COPY dump.sh /app/dump.sh

RUN ["chmod", "+x", "/app/dump.sh"]

ENTRYPOINT ["bash", "-c"]