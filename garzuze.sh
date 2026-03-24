#!/bin/bash
echo "target
.git
.gitignore
*.md" > .dockerignore

# Altera o perfil de release para maximizar as otimizações

echo "[profile.release]
lto = \"fat\"
codegen-units = 1
panic = \"abort\"
strip = \"symbols\"" >> Cargo.toml

docker build -f garzuze.Dockerfile -t calculadora-api-rust-garzuze:latest .

docker run -d -p 8080:8080 --name calculadora-api-rust-garzuze calculadora-api-rust-garzuze:latest