FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends git curl ca-certificates binutils file && rm -rf /var/lib/apt/lists/*
RUN git clone --depth 1 https://github.com/morluto/rea /opt/rea || true
RUN if [ -f /opt/rea/requirements.txt ]; then pip install --no-cache-dir -r /opt/rea/requirements.txt; fi || true
COPY . /app
ENV PORT=8787
EXPOSE 8787
CMD ["sh", "-c", "python3 cloud_mcp_server.py --host 0.0.0.0 --port ${PORT:-8787}"]
