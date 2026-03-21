FROM rust:slim AS build
WORKDIR /usr/src/app
COPY . .

RUN echo "[build]\nopt-level=\"z\"\nlto = true\nrustflags = [\"-C\", \"target-cpu=native\"]" >> ./Cargo.toml


RUN rustup target add x86_64-unknown-linux-musl
RUN cargo build --release --target x86_64-unknown-linux-musl

FROM slitaz/slitaz-base:2.19
WORKDIR /usr/src/app
COPY --from=build /usr/src/app/target/x86_64-unknown-linux-musl/release/calculadora_api .

EXPOSE 8080
CMD ["./calculadora_api"]
