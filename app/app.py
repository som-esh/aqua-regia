from flask import Flask, jsonify
import random
import os

app = Flask(__name__)

STRINGS = ["Investments", "Smallcase", "Stocks", "buy-the-dip", "TickerTape"]

@app.route('/health', methods=['GET'])
def health_check():
    return jsonify({"status": "healthy"}), 200

@app.route('/api/v1', methods=['GET'])
def get_random_term():
    return jsonify({"result": random.choice(STRINGS)}), 200

if __name__ == '__main__':
    app.run(host="0.0.0.0", port=8081)