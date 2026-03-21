FROM rust:slim
WORKDIR /usr/src/app
COPY . .

RUN cargo build --release

EXPOSE 8080
CMD ["./target/release/calculadora_api"]
