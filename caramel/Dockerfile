FROM ubuntu:24.04 AS builder

RUN apt-get update && apt-get install -y \
    g++ make git libsqlite3-dev libssl-dev pkg-config python3-pip \
    && pip3 install --break-system-packages cmake \
    && rm -rf /var/lib/apt/lists/*

# Clone and build the Caramel framework
RUN git clone --depth 1 https://github.com/caramelworks/framework.git /build/framework
WORKDIR /build/framework
RUN cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF \
    && cmake --build build -j$(nproc) \
    && cmake --install build --prefix /usr/local

# Build the benchmark app
COPY app.cpp /build/app/main.cpp
COPY CMakeLists.txt /build/app/CMakeLists.txt
WORKDIR /build/app
RUN cmake -S . -B build -DCMAKE_BUILD_TYPE=Release \
    && cmake --build build -j$(nproc)

# --- Runtime ---
FROM ubuntu:24.04
RUN apt-get update && apt-get install -y libsqlite3-0 libssl3t64 && rm -rf /var/lib/apt/lists/*
COPY --from=builder /build/app/build/benchmark-app /app/server
WORKDIR /app

EXPOSE 8000

CMD ["/app/server", "--host", "0.0.0.0", "--port", "8000", "--server", "async"]
