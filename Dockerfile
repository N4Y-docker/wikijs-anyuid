FROM ghcr.io/requarks/wiki:3.15@sha256:4212c1c4ff77a6d52c74ace9dec8db69a54860f8bdd0bb9d8cd35bcbfab26f56

LABEL org.opencontainers.image.source https://github.com/N4Y-docker/wikijs-anyuid

USER 0:0

RUN find . -type d -exec chmod 0555 {} \; \
&& find . -type f -exec chmod a+r-w {} \;
