FROM alpine:3.16

RUN apk update && apk add --no-cache php8 php8-session php8-pdo_mysql php8-mysqli wget

RUN mkdir -p /var/www/html && \
    wget "https://www.adminer.org/latest.php" -O /var/www/html/index.php

WORKDIR /var/www/html

EXPOSE 8080

CMD ["php", "-S", "0.0.0.0:8080", "-t", "/var/www/html"]
