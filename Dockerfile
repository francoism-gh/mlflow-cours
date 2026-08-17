FROM continuumio/miniconda3

WORKDIR /home/app

RUN apt-get update
RUN apt-get install -y nano unzip curl

# 👉 Dépendances nécessaires pour psycopg2
RUN apt-get update && apt-get install -y \
    libpq-dev \
    gcc \
    python3-dev

RUN curl -fsSL https://get.deta.dev/cli.sh | sh

RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
RUN unzip awscliv2.zip
RUN ./aws/install

COPY requirements.txt /dependencies/requirements.txt
RUN pip install -r /dependencies/requirements.txt

CMD ["bash","-lc","mlflow server --host 0.0.0.0 --port ${PORT} \
  --backend-store-uri ${BACKEND_STORE_URI} \
  --default-artifact-root ${ARTIFACT_STORE_URI} \
  --serve-artifacts \
  --allowed-hosts ${MLFLOW_ALLOWED_HOSTS} \
  --cors-allowed-origins ${MLFLOW_CORS_ALLOWED_ORIGINS}"]

