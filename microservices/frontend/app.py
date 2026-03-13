from flask import Flask, request, render_template_string
import requests

app = Flask(__name__)

AUTH_SERVICE = "http://auth-service"

HTML = """
<h2>Login Page</h2>

<form action="/register" method="post">
    <h3>Register</h3>
    Username: <input name="username"><br>
    Password: <input name="password" type="password"><br>
    <button type="submit">Register</button>
</form>

<form action="/login" method="post">
    <h3>Login</h3>
    Username: <input name="username"><br>
    Password: <input name="password" type="password"><br>
    <button type="submit">Login</button>
</form>
"""

@app.route("/")
def home():
    return render_template_string(HTML)

@app.route("/register", methods=["POST"])
def register():
    data = {
        "username": request.form["username"],
        "password": request.form["password"]
    }
    r = requests.post(f"{AUTH_SERVICE}/register", json=data)
    return r.text

@app.route("/login", methods=["POST"])
def login():
    data = {
        "username": request.form["username"],
        "password": request.form["password"]
    }
    r = requests.post(f"{AUTH_SERVICE}/login", json=data)
    return r.text

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5001)