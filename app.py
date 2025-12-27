from flask import Flask, request, jsonify
import tensorflow as tf
from tensorflow.keras.models import load_model
import json
import os

app = Flask(__name__)
model = load_model('potato_model.keras')

@app.route('/')
def home():
    # Affiche les métriques de succès (0.95) validées par DVC
    with open('metrics.json', 'r') as f:
        return jsonify(json.load(f))

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
