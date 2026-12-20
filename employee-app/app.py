
import os
import pymysql
from flask import Flask, request, redirect, render_template_string

app = Flask(__name__)

def get_db_connection():
    return pymysql.connect(
        host="localhost",
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database="employee_db",
        cursorclass=pymysql.cursors.DictCursor
    )

HTML = """
<!DOCTYPE html>
<html>
<head>
    <title>Employee Management System - Version 2</title>
</head>
<body>
    <h1>Employee Management System - Version 2</h1>

    <form method="POST" action="/add">
        <input name="employee_name" placeholder="Employee Name" required>
        <input name="email" type="email" placeholder="Email" required>
        <input name="department" placeholder="Department" required>
        <button type="submit">Add Employee</button>
    </form>

    <h2>Employee Records</h2>

    <table border="1" cellpadding="10">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Department</th>
        </tr>

        {% for employee in employees %}
        <tr>
            <td>{{ employee.id }}</td>
            <td>{{ employee.employee_name }}</td>
            <td>{{ employee.email }}</td>
            <td>{{ employee.department }}</td>
        </tr>
        {% endfor %}
    </table>
</body>
</html>
"""

@app.route("/")
def home():
    connection = get_db_connection()

    try:
        with connection.cursor() as cursor:
            cursor.execute("SELECT * FROM employees ORDER BY id DESC")
            employees = cursor.fetchall()
    finally:
        connection.close()

    return render_template_string(HTML, employees=employees)


@app.route("/add", methods=["POST"])
def add_employee():
    name = request.form["employee_name"].strip()
    email = request.form["email"].strip()
    department = request.form["department"].strip()

    connection = get_db_connection()

    try:
        with connection.cursor() as cursor:
            cursor.execute(
                "INSERT INTO employees (employee_name, email, department) VALUES (%s, %s, %s)",
                (name, email, department)
            )
        connection.commit()
    finally:
        connection.close()

    return redirect("/")


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
