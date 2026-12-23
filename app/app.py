import sqlite3
from flask import Flask, request

app = Flask(__name__)

@app.route("/user")
def get_user():
    name = request.args.get("name", "")
    conn = sqlite3.connect("users.db")
    # VULNERABLE: SQL built by string concatenation
    query = "SELECT * FROM users WHERE name = '" + name + "'"
    rows = conn.execute(query).fetchall()
    return str(rows)

if __name__ == "__main__":
    # VULNERABLE: debug mode exposes the Werkzeug debugger
    app.run(debug=True, host="0.0.0.0")
