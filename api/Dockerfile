FROM python:3.12-slim AS build
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

FROM python:3.12-slim
RUN useradd -m appuser
WORKDIR /app
<<<<<<< HEAD
COPY --from=build /usr/local/lib/python3.12 /usr/local/lib/python3.12
COPY app ./app
USER appuser
=======
COPY --from=build /usr/local /usr/local
COPY app ./app
USER appuser
EXPOSE 8000
>>>>>>> 600d60b (TP Docker : API FastAPI + PostgreSQL + Front Nginx)
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
