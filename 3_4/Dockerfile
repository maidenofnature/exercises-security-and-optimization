FROM docker:27-cli
RUN apk add --no-cache git
COPY --chmod=755 builder.sh /usr/local/bin/builder.sh
ENTRYPOINT ["/usr/local/bin/builder.sh"]
