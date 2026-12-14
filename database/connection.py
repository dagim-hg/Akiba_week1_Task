
import os
import psycopg2
from dotenv import load_dotenv

load_dotenv()

try:
    connection = psycopg2.connect(
        host=os.getenv("DB_HOST"),
        port=os.getenv("DB_PORT"),
        database=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD")
    )

    cursor = connection.cursor()

    cursor.execute("SELECT id, title FROM documents;")

    documents = cursor.fetchall()

    print("Documents in Knowledge Base:")

    for document in documents:
        print(document)

    cursor.close()
    connection.close()

except Exception as error:
    print("Error:", error)
