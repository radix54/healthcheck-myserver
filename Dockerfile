FROM python:3.14.8-alpine
WORKDIR /app
RUN pip install --upgrade pip
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY src .
ENTRYPOINT ["python", "healthcheck.py"]
