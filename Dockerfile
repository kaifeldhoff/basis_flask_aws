# Use the official Python image from the Docker Hub
FROM python:3.13-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
RUN rm requirements.txt

COPY app.py .

EXPOSE 5000

RUN adduser --no-create-home --disabled-password --disabled-login worker
USER worker
CMD ["python", "app.py"]
