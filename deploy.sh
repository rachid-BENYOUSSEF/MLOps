#!/bin/bash

echo "🚀 Démarrage du déploiement MLOps..."

# 1. Synchronisation du code (Git)
echo "📥 Récupération du dernier code depuis GitHub..."
git pull origin main

# 2. Synchronisation du modèle (DVC)
# Récupère potato_model.keras (96,6 Mo) depuis le stockage distant
echo "📦 Récupération du modèle validé via DVC..."
dvc pull

# 3. Vérification des métriques
STATUS=$(python3 -c "import json; print(json.load(open('metrics.json'))['model_status'])")
if [ "$STATUS" == "Succès" ]; then
    echo "✅ Modèle validé avec succès. Passage au build Docker."
else
    echo "❌ Erreur : Le modèle actuel n'a pas passé la validation DVC."
    exit 1
fi

# 4. Build de l'image Docker
echo "🏗️ Construction de l'image Docker 'potato-app:latest'..."
docker build -t potato-app:latest .

# 5. Nettoyage
echo "🧹 Nettoyage des images inutilisées..."
docker image prune -f

echo "✨ Déploiement terminé ! Vous pouvez lancer le conteneur avec : docker run -p 5000:5000 potato-app:latest"
