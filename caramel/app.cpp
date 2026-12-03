#include <caramel/http.hpp>
#include <string>

static const std::string BENCHMARK_JSON =
    R"({"status":"ok","message":"Benchmark response from Caramel C++","data":{"users":[)"
    R"({"id":1,"name":"Alice Johnson","email":"alice@example.com","role":"admin","active":true},)"
    R"({"id":2,"name":"Bob Smith","email":"bob@example.com","role":"editor","active":true},)"
    R"({"id":3,"name":"Charlie Brown","email":"charlie@example.com","role":"viewer","active":false},)"
    R"({"id":4,"name":"Diana Prince","email":"diana@example.com","role":"admin","active":true},)"
    R"({"id":5,"name":"Edward Norton","email":"edward@example.com","role":"editor","active":true},)"
    R"({"id":6,"name":"Fiona Apple","email":"fiona@example.com","role":"viewer","active":false},)"
    R"({"id":7,"name":"George Lucas","email":"george@example.com","role":"admin","active":true},)"
    R"({"id":8,"name":"Hannah Montana","email":"hannah@example.com","role":"editor","active":true})"
    R"(],"metadata":{"total":8,"page":1,"per_page":10,"framework":"Caramel C++","timestamp":"2026-12-03T00:00:00Z"}}})";

int main(int argc, char **argv) {
    caramel::Application app;

    app.get("/api/benchmark", [](const caramel::Request &) {
        return caramel::Response::json(BENCHMARK_JSON, 200);
    });

    return app.run(argc, argv);
}
