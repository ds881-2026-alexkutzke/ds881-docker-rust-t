# Versões

1. (commit 9f32714) Apenas uma stage que compilava a source e rodava o projeto [1.48GB | 377MB]
2. (commit ca5940f) Separa a compilação da execução em uma nova stage com base alpine:latest [15.7MB | 4.67MB]
3. (commit a16ba51) Troca a base da execução de alpine por slitaz-base [15.1MB | 4.31MB]
4. (commit 4d0e7e5) Adiciona configurações para o compilador do Cargo [15.1MB | 4.31MB]
5. (commit ca9a325) Adiciona uma stage com base alpine:latest pra comprimir o binário gerado com UPX [13.6MB | 4.11MB]
6. (commit 5af6af7) Corrige as configurações para o compilador do Cargo [13.1MB | 3.89MB]
7. (commit e9d6149) Substitui slitaz-base por scratch e altera a flag --best para --ultra-brute do UPX [797kB | 384kB]

```
IMAGE          ID             DISK USAGE   CONTENT SIZE   EXTRA
calc-mafer:1   5d612c212d4d       1.48GB          377MB    U
calc-mafer:2   7bbe4c6bdcf4       15.7MB         4.67MB    U
calc-mafer:3   9814be048cd6       15.1MB         4.31MB    U
calc-mafer:4   c80db69226ad       15.1MB         4.31MB    U
calc-mafer:5   3dacd50dd1ae       13.6MB         4.11MB    U
calc-mafer:6   8f9d88dfe6f4       13.1MB         3.89MB    U
calc-mafer:7   bc99b2ab3733        797kB          384kB    U
```

# Referências

## Otimizando Rust (geral)
- [Otimização](https://github.com/johnthagen/min-sized-rust?tab=readme-ov-file)

## Compilando Rust com Cargo
- [Primeiros Passos do cargo](https://doc.rust-lang.org/cargo/getting-started/first-steps.html) 
- [Referência do cargo build](https://doc.rust-lang.org/cargo/commands/cargo-build.html#name)
- [Compilando para Alpine e SliTaz GNU](https://users.rust-lang.org/t/building-executable-for-alpine-linux/13568)

## Comprimindo Arquivos Binários
- [Repositório do UPX](https://github.com/upx/upx/blob/devel/doc/upx-doc.txt)

## SliTaz GNU/Linux
- [Site Oficial](https://slitaz.org/pt/get/)
- [Imagem Docker Hub](https://hub.docker.com/r/slitaz/slitaz-base)
- [Comparação de Linux Lightweight](https://en.wikipedia.org/wiki/Comparison_of_lightweight_Linux_distributions)
- [Mirrors hosteados pela UFPR](https://slitaz.c3sl.ufpr.br/iso/rolling/)
