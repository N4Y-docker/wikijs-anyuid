FROM ghcr.io/requarks/wiki:2.5@sha256:46ac4884805b0ebb2101659024890f9a280a9d65bc35767585f859698a5f01ad

LABEL org.opencontainers.image.source https://github.com/N4Y-docker/wikijs-anyuid

USER 0:0

RUN find . -type d -exec chmod 0555 {} \; \
&& find . -type f -exec chmod a+r-w {} \;
