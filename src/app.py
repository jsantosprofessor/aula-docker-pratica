import os
from flask import Flask, jsonify

app = Flask(__name__)

# Lê a variável de ambiente (definida no Dockerfile)
ambiente = os.environ.get('APP_ENV', 'Desenvolvimento')

@app.route('/')
def home():
    return jsonify({
        "mensagem": "Bem-vindo à nossa API Dockerizada!",
        "ambiente_atual": ambiente,
        "status": "Executando com sucesso em um container Docker."
    })

if __name__ == '__main__':
    # A porta também pode ser configurada via ambiente
    port = int(os.environ.get('APP_PORT', 5000))
    app.run(host='0.0.0.0', port=port)