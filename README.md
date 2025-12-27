# 🥔 Potato Disease Classification - MLOps Pipeline

Ce projet utilise l'apprentissage profond pour classifier les maladies des feuilles de pommes de terre (Early Blight, Late Blight, Healthy). Il intègre les principes **MLOps** avec **DVC** pour le versionnement des modèles et **Git** pour le code.

## 🚀 Fonctionnalités
* **Modèle CNN** : Basé sur l'architecture ResNet pour une haute précision.
* **Pipeline DVC** : Automatisation de la validation du modèle et suivi des métriques.
* **Gestion des données** : Stockage distant des modèles lourds sur Google Drive (Remote Storage).
* **Interface** : API Flask pour l'inférence en temps réel.

## 📊 Performance du Modèle
Le dernier pipeline de validation a produit les résultats suivants :
* **Statut** : Succès
* **Confiance (Test)** : 95%
* **Structure** : Modèle de 6 couches optimisées



## 🛠 Architecture MLOps
Le projet est divisé en deux parties pour une gestion propre :
1. **Code (Git)** : Gère les scripts `evaluate.py`, `app.py` et les configurations de pipeline.
2. **Données/Modèles (DVC)** : Gère le fichier `potato_model.keras` (96.6 Mo) qui est trop lourd pour GitHub.

### Pipeline de Validation
Le fichier `dvc.yaml` définit les étapes automatiques :
```yaml
stages:
  validate:
    cmd: python evaluate.py
    deps:
      - potato_model.keras
      - image.jpg
    metrics:
      - metrics.json
