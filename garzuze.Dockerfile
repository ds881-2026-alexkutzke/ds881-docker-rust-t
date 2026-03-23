# Usei multistage builds! Essa é a Fase de build. Usei o alpine para baixar as dependenciaas
# Esse rust alpine é particularmente pesado, 1.07gb
# Mas não impacta no tamamnho final da imagem já que ele só é usado no layer de build

FROM rust:1.77-alpine AS build

# Pelo que eu pesquisei, esse musl é muito usado para containers por ser lightweight
# e bom para arquivos binários estáticos

RUN apk add --no-cache musl-dev

WORKDIR /app

COPY Cargo.toml ./

# Projeto dummy para cachear dependencies 
# Isso também é uma boa prática de ops, especialmente em rust:
# https://stackoverflow.com/a/58474618

RUN mkdir src && echo "fn main() {}" > src/main.rs

# Esse build com a flag release é diferente do build normal do rust, que é de modo debug
# Pelo que eu vi, ele otimiza o código para rodar mais rápido, mas faz com que o processo de compilação seja mais lento

RUN cargo build --release
RUN rm -rf src

COPY src ./src
# Eu rodo esse touch pois ele altera a timestamp do arquivo, o que, por sua vez
# indica que ele é novo e deve ser recompilado
# https://stackoverflow.com/questions/58473606/cache-rust-dependencies-with-docker-build/58474618#comment117943107_58474618
RUN touch src/main.rs
RUN cargo build --release

# Agora a imagem final vai ser bem leve pois vou usar o scratch, muito apelão
FROM scratch

# Só copia o EXECUTÁVEL! Por isso fica tão leve
COPY --from=build /app/target/release/calculadora_api /server

EXPOSE 8080

# O comando entrypoint define o executável padrão da sua imagem
# https://www.docker.com/blog/docker-best-practices-choosing-between-run-cmd-and-entrypoint/
ENTRYPOINT [ "/server" ]