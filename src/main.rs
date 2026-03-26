// use axum::{routing::post, Json, Router};
use tiny_http::{Server, Response, Method};
use serde::{Deserialize, Serialize};
use std::env;
// use gethostname::gethostname;
// use std::net::SocketAddr;

#[derive(Deserialize)]
struct CalcReq {
    operador: String,
    op1: f64,
    op2: f64,
}

#[derive(Serialize)]
struct CalcRes {
    container_host: String,
    resultado: f64,
}

fn main() {
    let server = Server::http("0.0.0.0:8080").unwrap();
    let host = env::var("HOSTNAME").unwrap_or_else(|_| "docker-container".into());

    for mut request in server.incoming_requests() {
        if let (&Method::Post, "/calcular") = (request.method(), request.url()) {
            let mut content = String::new();
            request.as_reader().read_to_string(&mut content).unwrap();
            
            if let Ok(payload) = serde_json::from_str::<CalcReq>(&content) {
                let res = match payload.operador.as_str() {
                    "soma" => payload.op1 + payload.op2,
                    "subtracao" => payload.op1 - payload.op2,
                    "multiplicacao" => payload.op1 * payload.op2,
                    "divisao" => if payload.op2 != 0.0 { payload.op1 / payload.op2 } else { 0.0 },
                    _ => 0.0,
                };

                let response_data = CalcRes { container_host: host.clone(), resultado: res };
                let json = serde_json::to_string(&response_data).unwrap();
                let response = Response::from_string(json).with_header(
                    tiny_http::Header::from_bytes(&b"Content-Type"[..], &b"application/json"[..]).unwrap()
                );
                request.respond(response).unwrap();
                continue;
            }
        }
        request.respond(Response::from_string("Not Found").with_status_code(404)).unwrap();
    }
}
