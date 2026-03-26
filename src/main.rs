use tiny_http::{Server, Response, Method};
use nanoserde::{DeJson, SerJson};
use std::env;

#[derive(DeJson)]
struct CalcReq {
    operador: String,
    op1: f32,
    op2: f32,
}

#[derive(SerJson)]
struct CalcRes {
    container_host: String,
    resultado: f32,
}

fn main() {
    // Escutando na porta 8080 conforme definido anteriormente [cite: 47]
    let server = Server::http("0.0.0.0:8080").unwrap();
    let host = env::var("HOSTNAME").unwrap_or_else(|_| "docker-container".into());

    for mut request in server.incoming_requests() {
        if let (&Method::Post, "/calcular") = (request.method(), request.url()) {
            let mut content = String::new();
            if request.as_reader().read_to_string(&mut content).is_ok() {
                // nanoserde é muito mais leve que o serde_json padrão
                if let Ok(payload) = CalcReq::deserialize_json(&content) {
                    let res = match payload.operador.as_str() {
                        "soma" => payload.op1 + payload.op2,
                        "subtracao" => payload.op1 - payload.op2,
                        "multiplicacao" => payload.op1 * payload.op2,
                        "divisao" => if payload.op2 != 0.0 { payload.op1 / payload.op2 } else { 0.0 },
                        _ => 0.0,
                    };

                    let response_data = CalcRes { 
                        container_host: host.clone(), 
                        resultado: res 
                    };
                    
                    let json = SerJson::serialize_json(&response_data);
                    let response = Response::from_string(json).with_header(
                        tiny_http::Header::from_bytes(&b"Content-Type"[..], &b"application/json"[..]).unwrap()
                    );
                    let _ = request.respond(response);
                    continue;
                }
            }
        }
        let _ = request.respond(Response::from_string("Not Found").with_status_code(404));
    }
}