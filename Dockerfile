FROM python:3.10-slim

WORKDIR /home/app

# Dépendances système nécessaires pour psycopg2 + unzip + curl
RUN apt-get update && apt-get install -y \
    libpq-dev \
    gcc \
    python3-dev \
    unzip \
    curl

# Installer AWS CLI (si tu en as besoin)
RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" \
    && unzip awscliv2.zip \
    && ./aws/install

# Installer dépendances Python
COPY requirements.txt /requirements.txt
RUN pip install --no-cache-dir -r /requirements.txt

# Copier ton code
COPY . .

# Lancer MLflow
CMD ["bash","-lc","mlflow db upgrade ${BACKEND_STORE_URI} && mlflow server \
  --host 0.0.0.0 \
  --port ${PORT} \
  --backend-store-uri ${BACKEND_STORE_URI} \
  --default-artifact-root ${ARTIFACT_STORE_URI} \
  --no-serve-artifacts \
  --allowed-hosts mlflow-cours.onrender.com \
  --workers 1"]
