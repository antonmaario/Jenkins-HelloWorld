
FROM busybox:1.37.0-glibc

ENV PORT=8000

COPY index.html /www/index.html

EXPOSE 8000

HEALTHCHECK CMD wget -q -O /dev/null "http://127.0.0.1:${PORT}/" || exit 1

CMD ["sh", "-c", "exec httpd -v -p \"$PORT\" -h /www -f"]
