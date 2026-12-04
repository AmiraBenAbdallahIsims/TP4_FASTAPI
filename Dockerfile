
# Image Python 
FROM python:3.10-alpine

# Répertoire de travail dans le conteneur
WORKDIR /code

# Copier le fichier des dépendances
COPY requirements.txt .

# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Copier le code source
COPY ./app ./app

# Copier les tests
COPY ./tests ./tests

# Port utilisé par FastAPI
EXPOSE 8000

# Démarrer le serveur FastAPI
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
