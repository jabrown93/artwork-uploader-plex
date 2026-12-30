FROM dhi.io/python:3.15.3-alpine-dev@sha256:46232582ea5002cedab0ee484f59b9d9a2d43f043c692143e5b42c84f53d583c AS builder

RUN apk add --no-cache tini
COPY requirements.txt .
RUN python -m pip install --no-cache-dir --target /app/deps -r requirements.txt

FROM dhi.io/python:3.15.3-alpine@sha256:276e11faae4ab7e9be40834080639717b74fac6603c9d3821af0cdc0a563b647

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONPATH="/app/src:/app/deps"

COPY --from=builder /sbin/tini /sbin/tini
COPY --from=builder /app/deps /app/deps
COPY src/ /app/src/
COPY entrypoint.py /entrypoint.py

EXPOSE 4567
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD ["python", "-c", "import urllib.request; exit(0 if urllib.request.urlopen('http://localhost:4567/api/health').getcode() == 200 else 1)"]

# Only the launcher needs root to switch to the configured PUID and PGID.
USER 0
ENTRYPOINT ["/sbin/tini", "--", "python", "-I", "-S", "/entrypoint.py"]
