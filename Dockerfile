FROM dhi.io/python:3.15.3-alpine-dev@sha256:9ae452d4fbb08b00bc1e7f2ee829baae3b0a6e137f337586754eb00b78636de1 AS builder

RUN apk add --no-cache tini
COPY requirements.txt .
RUN python -m pip install --no-cache-dir --target /app/deps -r requirements.txt

FROM dhi.io/python:3.15.3-alpine@sha256:9f221ee35e97b3e88d55a7e38c15d84e2f3478e73b692a89f974f3d46e865126

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONPATH="/app/src:/app/deps"

COPY --from=builder /sbin/tini /usr/bin/tini
COPY --from=builder /app/deps /app/deps
COPY src/ /app/src/

EXPOSE 4567
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD ["python", "-c", "import urllib.request; exit(0 if urllib.request.urlopen('http://localhost:4567/api/health').getcode() == 200 else 1)"]

ENTRYPOINT ["/usr/bin/tini", "--", "python", "/app/src/artwork_uploader.py"]
