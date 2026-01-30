from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return "This is my first docker project!!"


if __name__ == "__main__":
    app.run(debug=True, host="0.0.0.0", port=5000)