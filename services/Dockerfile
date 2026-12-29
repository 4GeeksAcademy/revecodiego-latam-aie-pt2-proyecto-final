FROM python:3.12-slim

WORKDIR /app

RUN pip install --no-cache-dir uv

COPY packages /app/packages

COPY services/api /app/api

WORKDIR /app/api

RUN uv pip install --system fastapi uvicorn python-multipart && \
    uv pip install --system -e /app/packages/incidents-analysis

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
