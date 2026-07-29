FROM nginxinc/nginx-unprivileged:1.27-alpine

COPY --chown=nginx:nginx outputs/index.html /usr/share/nginx/html/index.html

EXPOSE 8080

USER nginx
