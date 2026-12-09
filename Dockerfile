FROM python:3.12-slim
FROM python:3.12-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        libc6 libc-bin \
        libzstd1 libssl3t64 openssl openssl-provider-legacy \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /code
WORKDIR /code
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app ./app
RUN useradd --create-home appuser
USER appuser
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
