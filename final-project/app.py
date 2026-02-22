from flask import Flask, render_template, request, redirect, session
from cs50 import SQL
from datetime import datetime, timedelta
from helpers import apology, login_required, valid_password
from werkzeug.security import check_password_hash, generate_password_hash
import re

app = Flask(__name__)
app.secret_key = "your-secret-key"

db = SQL("sqlite:///db.sqlite")

@app.route("/")
def index():
    if session.get("used_id"):
        return redirect("/dashboard")
    return redirect("/login")

@app.route("/dashboard")
@login_required
def dashboard():
    user_id = session["user_id"]

    # Total minutes focused today
    today_minutes = db.execute(
        """
        SELECT COALESCE(SUM(duration), 0) AS total
        FROM sessions
        WHERE user_id = ?
        AND date(start_time) = date('now')
        AND completed = 1
        """,
        user_id
    )[0]["total"]

    # Current streak (example: count of consecutive days with sessions)
    # For simplicity, you can calculate this in Python as needed
    streak = db.execute(
        """
        SELECT COUNT(DISTINCT date(start_time)) AS streak_count
        FROM sessions
        WHERE user_id = ?
        AND completed = 1
        AND date(start_time) >= date('now', '-7 days')
        """,
        user_id
    )[0]["streak_count"]

    # Last 7 days for chart
    labels = []
    minutes = []

    for i in range(6, -1, -1):  # 6 days ago -> today
        day = datetime.now() - timedelta(days=i)
        day_str = day.strftime("%a")  # Mon, Tue, etc.
        labels.append(day_str)

        day_total = db.execute(
            """
            SELECT COALESCE(SUM(duration), 0) AS total
            FROM sessions
            WHERE user_id = ?
            AND date(start_time) = date(?)
            AND completed = 1
            """,
            user_id, day.strftime("%Y-%m-%d")
        )[0]["total"]

        minutes.append(day_total)

    return render_template(
        "dashboard.html",
        today_minutes=today_minutes,
        labels=labels,
        minutes=minutes,
        streak=streak
    )


@app.route("/start", methods=["GET", "POST"])
@login_required
def start():
    if request.method == "POST":
        category = request.form.get("category")
        duration = int(request.form.get("duration"))

        db.execute(
            """
            INSERT INTO sessions (user_id, category, duration)
            VALUES (?, ?, ?)
            """,
            session["user_id"], category, duration
        )

        session_id = db.execute("SELECT last_insert_rowid() AS id")[0]["id"]

        return redirect(f"/session/{session_id}")

    return render_template("start.html")


@app.route("/complete", methods=["POST"])
@login_required
def complete():
    session_id = request.form.get("session_id")

    db.execute(
        """
        UPDATE sessions
        SET completed = 1
        WHERE id = ?
        """,
        session_id
    )

    return redirect(f"/reflect/{session_id}")


@app.route("/reflect/<int:session_id>", methods=["GET", "POST"])
@login_required
def reflect(session_id):
    if request.method == "POST":
        note = request.form.get("note")

        db.execute(
            "UPDATE sessions SET note = ? WHERE id = ?",
            note, session_id
        )

        return redirect("/dashboard")

    return render_template("reflect.html", session_id=session_id)


@app.route("/login", methods=["GET", "POST"])
def login():
    """Log user in"""

    # Forget any user_id
    session.clear()

    # User reached route via POST (as by submitting a form via POST)
    if request.method == "POST":
        # Ensure username was submitted
        if not request.form.get("username"):
            return apology("must provide username", 403)

        # Ensure password was submitted
        elif not request.form.get("password"):
            return apology("must provide password", 403)

        # Query database for username
        rows = db.execute(
            "SELECT * FROM users WHERE username = ?", request.form.get("username")
        )

        # Ensure username exists and password is correct
        if len(rows) != 1 or not check_password_hash(
            rows[0]["hash"], request.form.get("password")
        ):
            return apology("invalid username and/or password", 400)

        # Remember which user has logged in
        session["user_id"] = rows[0]["id"]

        # Redirect user to home page
        return redirect("/dashboard")

    # User reached route via GET (as by clicking a link or via redirect)
    else:
        return render_template("login.html")


@app.route("/logout")
def logout():
    """Log user out"""

    # Forget any user_id
    session.clear()

    # Redirect user to login form
    return redirect("/")


@app.route("/register", methods=["GET", "POST"])
def register():
    """Register user"""

    session.clear()

    password = request.form.get("password")
    if request.method == "POST":
        if not request.form.get("username"):
            return apology("Username required. Please provide username.", 400)
        elif not request.form.get("password"):
            return apology("Password required. Please provide password.", 400)
        elif not request.form.get("confirmation"):
            return apology("Username and password must be confirmed.", 400)
        elif request.form.get("password") != request.form.get("confirmation"):
            return apology("Password and confirmed password do not match.", 400)
        if not valid_password(password):
            return apology("Password must be at least 8 characters long and include uppercase, lowercase, number and symbol", 400)


        rows = db.execute("SELECT * FROM users WHERE username = ?", request.form.get("username"))
        # if duplicate is found
        if len(rows) != 0:
            return apology("Username already in use.", 400)
        # if no duplicates
        db.execute("INSERT INTO users (username, hash) VALUES (?, ?)", request.form.get(
            "username"), generate_password_hash(request.form.get("password")))

        rows = db.execute("SELECT * FROM users WHERE username = ?", request.form.get("username"))

        session["user_id"] = rows[0]["id"]

        return redirect("/")
    else:
        return render_template("register.html")


@app.route("/session/<int:session_id>")
@login_required
def session_view(session_id):
    row = db.execute(
        "SELECT duration FROM sessions WHERE id =?",
        session_id
    )[0]

    return render_template("session.html", session_id=session_id, duration=row["duration"])

@app.route("/history")
@login_required
def history():
    sessions = db.execute(
        """
        SELECT category, duration, start_time, note
        FROM sessions
        WHERE user_id = ?
        AND completed = 1
        ORDER BY start_time DESC
        """,
        session["user_id"]
    )

    return render_template("history.html", sessions=sessions)


