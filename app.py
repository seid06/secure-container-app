from flask import Flask, jsonify
import os
import socket
 
app = Flask(__name__)
 
 
@app.route("/")
def index():
    return jsonify(
        service="secure-container-app",
        version=os.getenv("APP_VERSION", "1.0.0"),
        host=socket.gethostname(),
    )
 
 
@app.route("/health")
def health():
    return jsonify(status="ok")
