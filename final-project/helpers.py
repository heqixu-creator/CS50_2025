import requests
import datetime
from flask import redirect, render_template, session
from functools import wraps

def login_required(f):
    """
    Decorate routes to require login.

    https://flask.palletsprojects.com/en/latest/patterns/viewdecorators/
    """

    @wraps(f)
    def decorated_function(*args, **kwargs):
        if session.get("user_id") is None:
            return redirect("/login")
        return f(*args, **kwargs)

    return decorated_function


def apology(message, code=400):
    """Render message as an apology to user."""

    def escape(s):
        """
        Escape special characters.

        https://github.com/jacebrowning/memegen#special-characters
        """
        for old, new in [
            ("-", "--"),
            (" ", "-"),
            ("_", "__"),
            ("?", "~q"),
            ("%", "~p"),
            ("#", "~h"),
            ("/", "~s"),
            ('"', "''"),
        ]:
            s = s.replace(old, new)
        return s

    return render_template("apology.html", top=code, bottom=escape(message)), code


def calculate_streak(user_id):
    rows = db.execute(
        """
        SELECT DISTINCT date(start_time) AS day
        FROM sessions
        WHERE used_id = ?
        AND completed = 1
        ORDER BY day DESC
        """,
        user_id
    )

    streak = 0
    today = datetime.date.today()

    for row in rows:
        session_day = datetime.date.fromisoformat(row["day"])
        if session_day == today:
            streak += 1
        elif session_day == today - datetime.timedelta(days=streak):
            streak += 1
        else:
            break

    return streak

def valid_password(password):
    return (
        len(password) >= 8 and
        re.search(r"[A-Z]", password) and
        re.search(r"[a-z]", password) and
        re.search(r"[0-9]", password) and
        re.search(r"[^\w]", password)
    )
