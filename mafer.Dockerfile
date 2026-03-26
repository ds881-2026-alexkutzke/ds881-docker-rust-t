FROM rust:slim AS build
WORKDIR /usr/src/app
COPY . .

RUN echo "\n[profile.release]\nstrip = true\nopt-level=\"z\"\nlto = true\ncodegen-units = 1" >> ./Cargo.toml
RUN rustup target add x86_64-unknown-linux-musl
RUN cargo build --release --target x86_64-unknown-linux-musl

FROM alpine:latest AS compress
WORKDIR /usr/src/app
RUN apk add upx
COPY --from=build /usr/src/app/target/x86_64-unknown-linux-musl/release/calculadora_api .
RUN upx --ultra-brute --lzma ./calculadora_api -o ./mafer-final

FROM scratch
WORKDIR /usr/src/app
COPY --from=compress /usr/src/app/mafer-final .

EXPOSE 8080
CMD ["./mafer-final"]
