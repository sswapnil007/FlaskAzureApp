from flask import Flask, jsonify

app = Flask(__name__)


@app.route("/")
def home():
    return jsonify({
        "message": "Welcome to Production DevOps Application",
        "status": "Running"
    })


@app.route("/health")
def health():
    return jsonify({"status": "UP"}), 200


@app.route("/version")
def version():
    return jsonify({"version": "1.0.0"}), 200


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)