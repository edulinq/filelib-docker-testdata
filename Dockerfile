FROM alpine:3.24.4

USER root
WORKDIR /work

EXPOSE 22
EXPOSE 80

RUN \
    apk update \
    && apk add --no-cache \
        bash \
        curl \
        git \
        lighttpd \
        openssh \
        vim \
        wget \
    && rm -rf /tmp/* /var/cache/apk/*

# Generate SSH host keys.
RUN ssh-keygen -A

# Setup root ssh credentials.
RUN \
    mkdir /root/.ssh \
    && chmod 0700 /root/.ssh

COPY scripts /work/scripts
COPY config /work/config

COPY testdata/http /work/http
RUN chown -R lighttpd:lighttpd /work/http

ENTRYPOINT ["/bin/bash", "/work/scripts/entrypoint.sh"]
