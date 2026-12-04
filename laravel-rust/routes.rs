use laravel::prelude::*;
use serde::Serialize;

#[derive(Serialize)]
struct User {
    id: u32,
    name: &'static str,
    email: &'static str,
    role: &'static str,
    active: bool,
}

#[derive(Serialize)]
struct Metadata {
    total: u32,
    page: u32,
    per_page: u32,
    framework: &'static str,
    timestamp: String,
}

#[derive(Serialize)]
struct BenchmarkData {
    users: Vec<User>,
    metadata: Metadata,
}

#[derive(Serialize)]
struct BenchmarkResponse {
    status: &'static str,
    message: &'static str,
    data: BenchmarkData,
}

pub fn routes(route: &mut Router) {
    route.get("/api/benchmark", benchmark);
}

async fn benchmark() -> Json<BenchmarkResponse> {
    Json(BenchmarkResponse {
        status: "ok",
        message: "Benchmark response from Laravel Rust",
        data: BenchmarkData {
            users: vec![
                User { id: 1, name: "Alice Johnson", email: "alice@example.com", role: "admin", active: true },
                User { id: 2, name: "Bob Smith", email: "bob@example.com", role: "editor", active: true },
                User { id: 3, name: "Charlie Brown", email: "charlie@example.com", role: "viewer", active: false },
                User { id: 4, name: "Diana Prince", email: "diana@example.com", role: "admin", active: true },
                User { id: 5, name: "Edward Norton", email: "edward@example.com", role: "editor", active: true },
                User { id: 6, name: "Fiona Apple", email: "fiona@example.com", role: "viewer", active: false },
                User { id: 7, name: "George Lucas", email: "george@example.com", role: "admin", active: true },
                User { id: 8, name: "Hannah Montana", email: "hannah@example.com", role: "editor", active: true },
            ],
            metadata: Metadata {
                total: 8,
                page: 1,
                per_page: 10,
                framework: "Laravel Rust",
                timestamp: chrono::Utc::now().to_rfc3339(),
            },
        },
    })
}
