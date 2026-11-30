FROM ghcr.io/requarks/wiki:3.7@sha256:471bfce0dad2d0826616c75d54c33c53dbddae4a38a3608aa3655b596bb3fdd5

LABEL org.opencontainers.image.source https://github.com/N4Y-docker/wikijs-anyuid

USER 0:0

RUN find . -type d -exec chmod 0555 {} \; \
&& find . -type f -exec chmod a+r-w {} \;
