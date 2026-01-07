FROM python:latest

WORKDIR /app

COPY requirements.txt .
COPY memory_info.py .
COPY data ./data

RUN python3 -m pip install --upgrade pip
RUN python3 -m pip install psutil -U

ENTRYPOINT ["python3", "memory_info.py"]
