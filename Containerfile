FROM docker.io/alpine@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

ARG VCS_VERSION=edge
ARG VCS_REVISION=unknown

ENV USER=named
ENV GROUP=named

# https://snyk.io/de/blog/how-and-when-to-use-docker-labels-oci-container-annotations/
LABEL org.opencontainers.image.title="k8s-dns"
LABEL org.opencontainers.image.description="BIND9 on Alpine"
LABEL org.opencontainers.image.source="https://github.com/georglauterbach/k8s-dns"
LABEL org.opencontainers.image.revision="${VCS_REVISION}"
LABEL org.opencontainers.image.base.digest="69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc"
LABEL org.opencontainers.image.base.name="docker.io/alpine:3.25.0"
LABEL org.opencontainers.image.version="${VCS_VERSION}"

WORKDIR /

# The `bind` package generates `rndc.key` during installation. Published
# with the image, everyone would share this key.
# hadolint ignore=DL3018
RUN apk add --no-cache bind bind-tools            \
    && rm -f /etc/bind/rndc.key                   \
    && mkdir -p /etc/bind/       /var/cache/named \
    && chown -R ${USER}:${GROUP} /var/cache/named

COPY ./configuration/named.conf /etc/bind/named.conf
COPY ./scripts/entrypoint.sh /usr/local/bin/entrypoint.sh

USER 100
EXPOSE 53/tcp 53/udp 8053/tcp 8053/udp

ENTRYPOINT ["/bin/sh", "/usr/local/bin/entrypoint.sh"]
