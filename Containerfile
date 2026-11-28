FROM docker.io/library/fedora:latest

RUN dnf upgrade -y && \
    dnf install -y tuxpaint vim httpd && \
    dnf clean all
COPY myinfo.html /var/www/html/myinfo.html

EXPOSE 80
CMD ["httpd", "-D", "FOREGROUND"]