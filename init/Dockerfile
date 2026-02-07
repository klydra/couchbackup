FROM alpine:3.23.3

RUN apk --no-cache add curl

COPY init.sh /app/init.sh

RUN ["chmod", "+x", "/app/init.sh"]

CMD ["sh", "/app/init.sh"]