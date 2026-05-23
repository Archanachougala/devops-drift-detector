from flask import Flask, render_template, jsonify
import os
import socket
import datetime
import platform

app = Flask(__name__)

@app.route('/')
def home():
    return render_template('index.html',
        version=os.getenv('APP_VERSION', 'v1.0-local'),
        host=socket.gethostname(),
        env=os.getenv('ENV', 'development'),
        time=datetime.datetime.utcnow().strftime('%Y-%m-%d %H:%M UTC'),
        platform=platform.system() + ' ' + platform.release()
    )

@app.route('/health')
def health():
    return jsonify({
        'status': 'healthy',
        'version': os.getenv('APP_VERSION', 'v1.0-local'),
        'timestamp': datetime.datetime.utcnow().isoformat()
    }), 200

@app.route('/info')
def info():
    return jsonify({
        'app': 'DevOps Drift Detection Dashboard',
        'version': os.getenv('APP_VERSION', 'v1.0-local'),
        'environment': os.getenv('ENV', 'development'),
        'host': socket.gethostname(),
        'uptime': str(datetime.datetime.utcnow())
    }), 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
