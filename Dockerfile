FROM python:3.10-slim
WORKDIR /app
RUN apt-get update && apt-get install -y libgl1-mesa-glx libglib2.0-0 && rm -rf /var/lib/apt/lists/*
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
# Copie les fichiers validés présents sur le Drive
COPY potato_model.keras .
COPY metrics.json .
COPY app.py .
EXPOSE 5000
CMD ["python", "app.py"]
