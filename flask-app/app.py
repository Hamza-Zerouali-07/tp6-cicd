from flask import Flask
import socket

app = Flask(__name__)

@app.route("/")
def index():
    return f"message changé\n"

@app.route("/health")
def health():
    return "ok\n"

@app.route("/charge")
def charge():
    s = 0
    for i in range(3_000_000):
        s += i * i
    return f"{socket.gethostname()} : {s}\n"


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
