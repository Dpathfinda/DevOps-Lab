FROM ubuntu:24.04

# Install minimal tools the script uses
RUN apt-get update && apt-get install -y procps coreutils && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY scripts/system_health.sh /app/system_health.sh
RUN chmod +x /app/system_health.sh

CMD ["/app/system_health.sh"]
