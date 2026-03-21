#!/bin/bash
docker build -t calc-mafer:teste -f mafer.Dockerfile .
echo "Servidor Iniciado"
docker run -p 8080:8080 calc-mafer:teste
