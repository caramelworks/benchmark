#!/bin/bash
set -e

DURATION=${DURATION:-30s}
THREADS=${THREADS:-4}
CONNECTIONS=${CONNECTIONS:-100}

echo "============================================"
echo "  Caramel Lab Benchmark Suite"
echo "  Duration: $DURATION | Threads: $THREADS | Connections: $CONNECTIONS"
echo "============================================"
echo ""

# Wait for all services to be ready
echo "Waiting for services..."
for port in 8001 8002 8003; do
    for i in $(seq 1 30); do
        if curl -sf "http://localhost:${port}/api/benchmark" > /dev/null 2>&1; then
            echo "  Port $port: ready"
            break
        fi
        if [ "$i" -eq 30 ]; then
            echo "  Port $port: TIMEOUT - skipping"
        fi
        sleep 1
    done
done
echo ""

# Verify responses
echo "--- Response Verification ---"
for entry in "8001:Laravel PHP" "8002:Laravel Rust" "8003:Caramel C++"; do
    port="${entry%%:*}"
    name="${entry#*:}"
    resp=$(curl -sf "http://localhost:${port}/api/benchmark" 2>/dev/null || echo "FAILED")
    size=$(echo -n "$resp" | wc -c)
    echo "$name (port $port): ${size} bytes"
done
echo ""

# Idle memory baseline
echo "--- Memory Usage (idle) ---"
for entry in "benchmark-laravel-1:Laravel PHP" "benchmark-laravel-rust-1:Caramel Rust" "benchmark-caramel-1:Caramel C++"; do
    cname="${entry%%:*}"
    name="${entry#*:}"
    mem=$(docker stats --no-stream --format "{{.MemUsage}}" "$cname" 2>/dev/null | cut -d'/' -f1 | xargs)
    echo "  $name: $mem (idle)"
done
echo ""

# Run benchmarks with memory tracking
for entry in "8001:Laravel PHP (Octane + FrankenPHP):benchmark-laravel-1" "8002:Laravel Rust:benchmark-laravel-rust-1" "8003:Caramel C++ (async):benchmark-caramel-1"; do
    port="${entry%%:*}"
    rest="${entry#*:}"
    name="${rest%%:*}"
    cname="${rest#*:}"

    echo "============================================"
    echo "  Benchmarking: $name"
    echo "  URL: http://localhost:${port}/api/benchmark"
    echo "============================================"

    # Capture memory during the benchmark in background
    peak_mem="0"
    mem_log=$(mktemp)
    (
        while true; do
            mem=$(docker stats --no-stream --format "{{.MemUsage}}" "$cname" 2>/dev/null | cut -d'/' -f1 | xargs)
            echo "$mem" >> "$mem_log"
            sleep 2
        done
    ) &
    mem_pid=$!

    wrk -t"$THREADS" -c"$CONNECTIONS" -d"$DURATION" --latency "http://localhost:${port}/api/benchmark"

    kill $mem_pid 2>/dev/null || true
    wait $mem_pid 2>/dev/null || true

    # Get peak memory from log
    peak=$(sort -h "$mem_log" | tail -1)
    after=$(docker stats --no-stream --format "{{.MemUsage}}" "$cname" 2>/dev/null | cut -d'/' -f1 | xargs)
    echo "  Memory — peak: $peak | after: $after"
    rm -f "$mem_log"
    echo ""
done

echo "============================================"
echo "  Final Memory Usage (post-benchmark)"
echo "============================================"
printf "  %-40s %s\n" "Framework" "Memory"
printf "  %-40s %s\n" "--------" "------"
for entry in "benchmark-laravel-1:Laravel PHP (Octane + FrankenPHP)" "benchmark-laravel-rust-1:Laravel Rust" "benchmark-caramel-1:Caramel C++ (async)"; do
    cname="${entry%%:*}"
    name="${entry#*:}"
    mem=$(docker stats --no-stream --format "{{.MemUsage}}" "$cname" 2>/dev/null | cut -d'/' -f1 | xargs)
    printf "  %-40s %s\n" "$name" "$mem"
done
echo ""
echo "============================================"
echo "  Benchmark Complete!"
echo "============================================"
