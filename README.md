# Web Framework Benchmark

A Docker-based benchmark comparing three web frameworks serving an identical ~900 byte JSON endpoint under high concurrency.

## Frameworks

| Framework | Language | Server Model |
|---|---|---|
| [Laravel](https://laravel.com) + Octane + FrankenPHP | PHP 8.3 | Process workers |
| [Laravel Rust](https://laravel.com/blog/laravel-rust-and-laravel-cloud-for-every-framework) | Rust | Tokio async runtime |
| [Caramel](https://github.com/caramelworks/framework) | C++ | libuv async I/O + thread pool |

## Quick Start

```bash
# Clone and run
git clone https://github.com/caramelworks/benchmark.git
cd benchmark
./run.sh
```

That's it. The script builds all three Docker containers, starts the services, runs the benchmark with [wrk](https://github.com/wg/wrk), and reports throughput, latency distribution, and memory usage.

## What It Measures

Each framework serves `GET /api/benchmark` returning the same JSON payload (~900 bytes) with 8 user objects and metadata. The benchmark uses **wrk** with:

- **4 threads**, **100 connections**, **30 seconds** per framework
- Latency percentiles (p50, p75, p90, p99)
- Memory tracking via `docker stats` (idle, peak under load, post-benchmark)

## Configuration

Override defaults with environment variables:

```bash
DURATION=60s THREADS=8 CONNECTIONS=200 ./run.sh
```

## Ports

| Service | Port |
|---|---|
| Laravel PHP | `localhost:8001` |
| Laravel Rust | `localhost:8002` |
| Caramel C++ | `localhost:8003` |

## Results

Measured on an 8-core machine (AMD Ryzen 7, Ubuntu 24.04):

| Framework | Req/sec | p50 | p75 | p99 | Idle Memory | Peak Memory |
|---|---|---|---|---|---|---|
| **Caramel C++** | **80,488** | 1.16ms | 1.29ms | 2.44ms | 50 MiB | 52 MiB |
| Laravel Rust | 79,189 | 1.14ms | 1.56ms | 3.52ms | 35 MiB | 40 MiB |
| Laravel PHP | 4,496 | 21.06ms | 26.45ms | 50.46ms | 144 MiB | 159 MiB |

## Requirements

- Docker and Docker Compose
- ~6 GB disk space (for building all three containers)

## License

MIT
