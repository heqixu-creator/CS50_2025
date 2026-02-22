# CS50 2025 — Problem Sets & Final Project

This repository contains my submissions for Harvard University's **CS50 Introduction to Computer Science (2025)** (https://cs50.harvard.edu/x/). Each folder corresponds to a problem set or project as specified in the course.

---

## Relevant skills

| Skill area | Where it appears in this repository |
|------------|-------------------------------------|
| **Python programming** | Multiple problem sets: `sentimental-*` (hello, mario, cash, readability), `dna`, `trivia`, and full-stack Flask apps in `birthdays/`, `finance/`, and `final-project/`. |
| **Text / pattern interpretation** | **Readability** and **sentimental-readability**: analysing text to infer characteristics. **DNA**: pattern matching over sequences — detecting patterns in structured or text-like data. |
| **Data handling & storage** | **SQL** (`movies/`, `fiftyville/`) and **SQLite** in Flask apps: storing, querying, and structuring data. |
| **Web interfaces** | **Flask** apps (birthdays, finance, final project): back-end logic and simple UIs — dashboards or web-based tools. |
| **Algorithmic thinking** | C and Python (e.g. **speller**, **runoff**, **recover**, **dna**): designing and implementing efficient algorithms. |

---

## Overview for reviewers

- **Structure:** One directory per assignment; folder names match the CS50 problem set names (e.g. `cash`, `readability`, `finance`).
- **Running code:** C programs use `make` where a `Makefile` is provided; Python/Flask apps are run from their folder (see below).
- **Dependencies:** Flask apps list requirements in `requirements.txt` (e.g. in `finance/` and `birthdays/`). The course uses the CS50 library (`cs50`) and Flask.

---

## Repository structure

### C (Weeks 1–5)

| Folder | Description |
|--------|-------------|
| `me/` | Hello, World (Week 1) |
| `cash/` | Greedy cash (Week 1) |
| `caesar/` | Caesar cipher (Week 2) |
| `readability/` | Coleman–Liau readability (Week 2) |
| `runoff/` | Runoff election (Week 3) |
| `volume/` | WAV volume (Week 4) |
| `recover/` | Recover JPEGs from card (Week 4) |
| `filter-less/` | Image filters (Week 4) |
| `inheritance/` | Blood type inheritance (Week 5) |
| `dna/` | DNA matching (Week 5) |
| `speller/` | Spell-checker (hash table, trie, or equivalent) (Week 5) |

### Python (Weeks 6–7)

| Folder | Description |
|--------|-------------|
| `sentimental-hello/` | Hello in Python |
| `sentimental-mario-less/` | Mario (less) in Python |
| `sentimental-cash/` | Cash in Python |
| `sentimental-readability/` | Readability in Python |
| `dna/` | DNA (Python version) |
| `trivia/` | Trivia (HTML/CSS/JS) |

### SQL (Week 7)

| Folder | Description |
|--------|-------------|
| `movies/` | SQL queries (1–13) on the Movies database |
| `fiftyville/` | Fiftyville mystery (SQL) — `log.sql` and `answers.txt` |

### Web (Weeks 8–9)

| Folder | Description |
|--------|-------------|
| `homepage/` | Personal homepage (HTML, CSS, JavaScript) |
| `birthdays/` | Birthdays — Flask app with SQLite (add/list birthdays) |
| `finance/` | Finance — Flask app (register, quote, buy, sell, history) |

### Final project

| Folder | Description |
|--------|-------------|
| `final-project/` | Final project (Flask app and supporting files) |

---

## How to run

### C programs

From the assignment folder (e.g. `cash`, `readability`, `speller`):

```bash
make
./program_name   # e.g. ./cash, ./speller
```

For `speller`, use the provided dictionary and text paths as in the spec.

### Flask apps (Birthdays, Finance, Final project)

From the app folder (e.g. `birthdays`, `finance`, `final-project`):

```bash
pip install -r requirements.txt   # if needed (from that folder)
flask run
```

Then open the URL shown (typically `http://127.0.0.1:5000`).

### Homepage

Open `homepage/index.html` in a browser (or use a local server if the assignment requires it).

---

## Notes

- **Databases:** `birthdays` and `finance` use SQLite; the DB file is in the same folder as the app.
- **SQL:** `movies` contains numbered `.sql` files; `fiftyville` contains `log.sql` (query log) and `answers.txt` (final answers).
- **Sort:** The `sort/` folder contains sorting problem set files (e.g. `answers.txt` and data files) if that assignment is part of your submission set.

If anything is unclear or you need a specific run command for a problem set, the structure above should make it easy to locate and run the relevant code.
