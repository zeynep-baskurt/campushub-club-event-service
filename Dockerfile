FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY ./app ./app
EXPOSE 8003
# UVICORN_WORKERS: ayni anda calisan surec sayisi (varsayilan 4)
ENV UVICORN_WORKERS=4
CMD ["sh", "-c", "exec uvicorn app.main:app --host 0.0.0.0 --port 8003 --workers ${UVICORN_WORKERS}"]
