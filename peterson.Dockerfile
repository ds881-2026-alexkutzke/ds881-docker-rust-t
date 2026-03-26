FROM rust:alpine AS builder

RUN apk add --no-cache musl-dev upx

WORKDIR /docker/rust_build

COPY . .

RUN rustup target add x86_64-unknown-linux-musl
RUN cargo build --release --target x86_64-unknown-linux-musl

RUN upx -9 target/x86_64-unknown-linux-musl/release/calculadora_api

FROM scratch

COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs

COPY --from=builder /docker/rust_build/target/x86_64-unknown-linux-musl/release/calculadora_api .

EXPOSE 8080

ENTRYPOINT [ "./calculadora_api"]

