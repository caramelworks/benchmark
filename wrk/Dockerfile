FROM ubuntu:24.04

RUN apt-get update && apt-get install -y wrk curl docker.io && rm -rf /var/lib/apt/lists/*

COPY benchmark.sh /benchmark.sh
RUN chmod +x /benchmark.sh

CMD ["/benchmark.sh"]
