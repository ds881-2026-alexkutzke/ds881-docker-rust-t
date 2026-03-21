#!/bin/bash
docker build -t calc-mafer:teste -f mafer.Dockerfile .
docker images calc-mafer:teste
docker run -p 8080:8080 calc-mafer:teste
