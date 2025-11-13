from flask import Flask, request, jsonify
import os
from datetime import datetime

app = Flask(__name__)

PROJECT_ID = os.getenv('PROJECT_ID', 'unknown')
ENVIRONMENT = os.getenv('ENVIRONMENT', 'unknown')
RAG_ENABLED = os.getenv('RAG_ENABLED', 'false').lower() == 'true'
DOCUMENTS_BUCKET = os.getenv('DOCUMENTS_BUCKET', '')

@app.route('/')
def index():
    return jsonify({
        'message': '¡Hola Mundo desde Agent RAG!',
        'agent': 'agent-rag',
        'environment': ENVIRONMENT,
        'rag_enabled': RAG_ENABLED,
        'documents_bucket': DOCUMENTS_BUCKET,
        'timestamp': datetime.utcnow().isoformat()
    })

@app.route('/health')
def health():
    return jsonify({'status': 'healthy', 'rag_enabled': RAG_ENABLED}), 200

@app.route('/process', methods=['POST'])
def process():
    data = request.get_json()
    query = data.get('query', '')
    return jsonify({
        'query': query,
        'answer': f'Respuesta con RAG para: {query}',
        'rag_used': RAG_ENABLED
    }), 200

if __name__ == '__main__':
    port = int(os.getenv('PORT', 8080))
    app.run(host='0.0.0.0', port=port)
