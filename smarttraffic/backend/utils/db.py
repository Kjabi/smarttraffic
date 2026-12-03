import mysql.connector

db = None

def init_db():
    global db
    db = mysql.connector.connect(
        host='localhost',
        user='root',
        password='abisheek',
        database='smart_traffic'
    )
    print("Database connected")
