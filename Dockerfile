FROM dhi.io/python:3.15.3-alpine-dev@sha256:781057a55f45b423a517d64b1051aacc4a78223f8a7c6a0f928a8fef0e64ba85 AS builder

RUN apk add --no-cache tini
COPY requirements.txt .
RUN python -m pip install --no-cache-dir --target /app/deps -r requirements.txt

FROM dhi.io/python:3.15.3-alpine@sha256:cfe9265f0f2d394d0e7efbaae0b9aa704bb62b644457d1d6180dc8d3a519a3cd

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
