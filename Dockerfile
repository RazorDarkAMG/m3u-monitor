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

# Suppression des outils de packaging inutiles au runtime (pip, setuptools, wheel, ensurepip)
# afin d'éliminer les CVE liées à setuptools, msgpack et urllib3 vendored
RUN rm -rf \
    /usr/local/lib/python3.13/ensurepip \
    /usr/local/lib/python3.13/site-packages/pip* \
    /usr/local/lib/python3.13/site-packages/setuptools* \
    /usr/local/lib/python3.13/site-packages/wheel* \
    /usr/local/lib/python3.13/site-packages/pkg_resources* \
    /usr/local/lib/python3.13/site-packages/_distutils_hack* \
    /usr/local/lib/python3.13/site-packages/distutils-precedence.pth \
    /usr/local/bin/pip* \
    /usr/local/bin/wheel* \
    /root/.cache

# Copie du code source complet de l'application
COPY . .

EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
