FROM python:3.12-slim

RUN pip install --no-cache-dir uv

COPY --from=packages . /packages

WORKDIR /app/api
COPY api/requirements.txt ./
RUN uv pip install --system -r requirements.txt

COPY api ./

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
