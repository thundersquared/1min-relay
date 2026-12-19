FROM python:3.15-slim@sha256:edf7a1601bb0a16398470e692a3461bd80d83507b1ca2b7a2715382d867478b4

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 5001

CMD ["python", "main.py"]
