FROM scratch

COPY bin/static-server /static-server
COPY outputs/index.html /public/index.html

EXPOSE 8080

USER 65532:65532

ENTRYPOINT ["/static-server"]
