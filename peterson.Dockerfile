FROM rust:bullseye

WORKDIR /docker/rust_build

COPY . .

EXPOSE 8080

CMD ["cargo", "run"]

