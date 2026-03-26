sudo docker build -t peter-program -f peterson.Dockerfile .
sudo docker run -d -p 8080:8080 --name peter-build peter-program
curl -X POST http://localhost:8080/calcular \
     -H "Content-Type: application/json" \
     -d '{"operador": "multiplicacao", "op1": 7, "op2": 6}'
