# Image Python officielle allégée
FROM python:3.11-slim

# Repertoire de travail dans le conteneur
WORKDIR /app

# Installer les dépendances en premier (meilleure utilisation du cache Docker)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copier le code de l'application
COPY app.py .

# Lancer l'application
CMD ["python", "app.py"]

