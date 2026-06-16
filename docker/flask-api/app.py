from flask import Flask
import psycopg2

app = Flask(__name__)

DB_CONFIG = {
    "host": "postgres-db",
    "port": 5432,
    "database": "trainingdb",
    "user": "devops",
    "password": "devops123"
}

@app.route("/")
def home():
    return {
        "message": "DevOps Training API",
        "status": "healthy"
    }

@app.route("/health")
def health():
    try:
        conn = psycopg2.connect(**DB_CONFIG)

        cur = conn.cursor()

        cur.execute("""
            SELECT service_name, status
            FROM health_checks
            ORDER BY id DESC
            LIMIT 1
        """)

        result = cur.fetchone()

        cur.close()
        conn.close()

        return {
            "service": result[0],
            "status": result[1]
        }

    except Exception as e:
        return {
            "status": "ERROR",
            "message": str(e)
        }, 500

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
