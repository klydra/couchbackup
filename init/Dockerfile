FROM ubuntu:24.04

RUN apt-get update && apt-get install -y curl

COPY init.sh /app/init.sh

RUN ["chmod", "+x", "/app/init.sh"]

CMD ["bash", "/app/init.sh"]