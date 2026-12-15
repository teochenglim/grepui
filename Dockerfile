# syntax=docker/dockerfile:1.7
#
# grepui image: one binary (UI embedded), non-root, no volume needed (state lives in GreptimeDB).
#   docker build -t grepui --build-arg VERSION=v0.1.0 .
#   docker run -p 8080:8080 -e GREPTIME_MYSQL=mysql://root@host.docker.internal:4002/public grepui

# ---- binary -----------------------------------------------------------------
# Build and runtime stay on the same Debian release: the binary links the builder's glibc.
FROM rust:1-trixie AS build
WORKDIR /src
COPY Cargo.toml Cargo.lock build.rs ./
COPY src ./src
COPY web ./web
ARG VERSION=dev
ENV GREPUI_VERSION=${VERSION}
RUN cargo build --release --locked && cp target/release/grepui /grepui

# ---- runtime: distroless without OpenSSL, uid 65532 ----------------------------
# grepui's TLS client (OpenID Connect) is rustls with the ring provider and bundled roots, so
# base-nossl still keeps libssl (and its CVEs) out of the image.
FROM gcr.io/distroless/base-nossl-debian13:nonroot
ARG VERSION=dev
LABEL org.opencontainers.image.title="grepui" \
      org.opencontainers.image.description="Multi-tenant observability UI for GreptimeDB" \
      org.opencontainers.image.source="https://github.com/teochenglim/grepui" \
      org.opencontainers.image.licenses="Apache-2.0" \
      org.opencontainers.image.version="${VERSION}"
# The binary needs libgcc_s (stack unwinding) besides glibc; base-nossl has neither it nor OpenSSL.
COPY --from=build /lib/*-linux-gnu/libgcc_s.so.1 /usr/lib/
COPY --from=build /grepui /usr/local/bin/grepui
ENV GREPUI_LISTEN=0.0.0.0:8080
EXPOSE 8080
USER nonroot
HEALTHCHECK --interval=15s --timeout=3s --start-period=5s --retries=3 \
  CMD ["/usr/local/bin/grepui", "healthcheck"]
ENTRYPOINT ["/usr/local/bin/grepui"]
CMD ["serve"]
