from flask import Flask, render_template, request
from pyswip import Prolog

app = Flask(__name__)
prolog = Prolog()
prolog.consult("enquete.pl") 

suspects = [s["X"] for s in prolog.query("suspect(X)")]
crimes = [c["X"] for c in prolog.query("crime_type(X)")]

@app.route("/", methods=["GET", "POST"])
def index():
    result = None
    selected_suspect = None
    selected_crime = None

    if request.method == "POST":
        selected_suspect = request.form["suspect"]
        selected_crime = request.form["crime"]

        query = f"is_guilty({selected_suspect}, {selected_crime})"
        res = list(prolog.query(query))

        if res:
            result = "GUILTY"
        else:
            result = "NOT GUILTY"

    return render_template("index.html", suspects=suspects, crimes=crimes,
                           result=result, selected_suspect=selected_suspect, selected_crime=selected_crime)

if __name__ == "__main__":
    app.run(debug=True)
