FROM alpine:3.24

LABEL maintainer="Левченко Єгор Дмитрович, ПЗПІ-23-1"

ENV SERVER_NAME=localhost

# Встановлення Apache без кешу apk, створення директорії для PID-файлу,
# задання ServerName та власної сторінки 404 — в одному шарі
RUN apk add --no-cache apache2 && \
    mkdir -p /run/apache2 && \
    sed -i "s/^#ServerName .*/ServerName ${SERVER_NAME}/" /etc/apache2/httpd.conf && \
    echo "ErrorDocument 404 /404.html" >> /etc/apache2/httpd.conf

# Копіювання файлів статичного сайту
COPY public_html/ /var/www/localhost/htdocs/

EXPOSE 80

CMD ["httpd", "-D", "FOREGROUND"]
