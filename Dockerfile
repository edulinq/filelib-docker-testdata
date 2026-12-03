FROM alpine:3.24.4

ARG ROOT_PASS=password123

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
        git-daemon \
        lighttpd \
        lighttpd-mod_auth \
        openssh \
        vim \
        wget \
    && rm -rf /tmp/* /var/cache/apk/*

COPY scripts /work/scripts
COPY config /work/config

# Setup SSH
RUN \
    ssh-keygen -A \
    && echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config \
    && sed -i 's/^#PasswordAuthentication/PasswordAuthentication/' /etc/ssh/sshd_config

# Setup root
RUN \
    echo "root:${ROOT_PASS}" | chpasswd \
    && mkdir -p ~/.ssh \
    && chmod 700 ~/.ssh \
    && cp /work/config/id_* ~/.ssh/ \
    && cat ~/.ssh/id_*.pub > ~/.ssh/authorized_keys \
    && chmod 600 ~/.ssh/authorized_keys

# Setup HTTP
COPY testdata/http /work/http
RUN \
    cp /work/config/lighttpd-plain.user /srv/ \
    && chown -R lighttpd:lighttpd /work/http /srv \
    && lighttpd -tt -f /work/config/lighttpd-http.conf

# Setup Git
COPY testdata/git /work/git-testdata
RUN \
    bash /work/scripts/setup-git.sh

ENTRYPOINT ["/bin/bash", "/work/scripts/entrypoint.sh"]
