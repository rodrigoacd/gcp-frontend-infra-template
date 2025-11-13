from flask import Flask, jsonify
import os
from datetime import datetime

app = Flask(__name__)

PROJECT_ID = os.getenv('PROJECT_ID', 'unknown')
ENVIRONMENT = os.getenv('ENVIRONMENT', 'unknown')

@app.route('/')
def index():
    return jsonify({
        'message': '¡Hola Mundo desde Agent Example!',
        'agent': 'agent-example',
        'environment': ENVIRONMENT,
        'project_id': PROJECT_ID,
        'timestamp': datetime.utcnow().isoformat()
    })

@app.route('/health')
def health():
    return jsonify({'status': 'healthy'}), 200

if __name__ == '__main__':
    port = int(os.getenv('PORT', 8080))
    app.run(host='0.0.0.0', port=port)
