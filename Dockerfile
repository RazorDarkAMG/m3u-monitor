# --- ÉTAPE 1 : Construction des dépendances ---
FROM python:3.13-alpine AS builder

WORKDIR /app

RUN apk update && apk upgrade --no-cache && \
    apk add --no-cache gcc libffi-dev musl-dev

COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# --- ÉTAPE 2 : Image finale propre et sécurisée ---
FROM python:3.13-alpine

WORKDIR /app

RUN apk update && apk upgrade --no-cache

# Copie des bibliothèques Python compilées depuis l'étape 1
COPY --from=builder /install /usr/local

# Copie du code source complet de l'application
COPY . .

EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
