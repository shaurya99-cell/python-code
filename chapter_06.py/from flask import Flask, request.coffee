from flask import Flask, request

app = Flask(__name__)

@app.route("/", methods=["GET", "POST"])
def age_check():
    result = ""
    if request.method == "POST":
        try:
            age = int(request.form["age"])
            if age > 18 and age <= 45:
                result = "✅ You are eligible to enter the show!"
            elif age > 45:
                result = "❌ Sorry, you are not eligible to join the show."
            else:  # age <= 18
                result = "❌ Sorry, you are too young to join the show."
        except ValueError:
            result = "⚠️ Please enter a valid number."

    return f"""
    <html>
        <head>
            <title>Age Eligibility Checker</title>
        </head>
        <body style="font-family: Arial; text-align: center; margin-top: 50px;">
            <h1>🎭 Show Eligibility Form</h1>
            <form method="POST">
                <label for="age">Enter your age:</label><br><br>
                <input type="text" name="age" required>
                <button type="submit">Check Eligibility</button>
            </form>
            <h2 style="color:blue; margin-top:20px;">{result}</h2>
        </body>
    </html>
    """

if __name__ == "__main__":
    app.run(debug=True)