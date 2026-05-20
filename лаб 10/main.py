import psycopg2
from tabulate import tabulate

conn = psycopg2.connect(
    host="localhost",
    database="library_db",
    user="admin",
    password="admin123",
    port=5433
)

cursor = conn.cursor()

tables = ["books", "readers", "book_loans"]

for table in tables:

    print(f"\n===== TABLE: {table} =====")

    cursor.execute(f"SELECT * FROM {table}")

    rows = cursor.fetchall()

    colnames = [desc[0] for desc in cursor.description]

    print(tabulate(rows, headers=colnames, tablefmt="grid"))


queries = {

    "Books after 2001":
    """
    SELECT *
    FROM books
    WHERE publish_year > 2001
    ORDER BY title;
    """,

    "Count by type":
    """
    SELECT type, COUNT(*) AS total
    FROM books
    GROUP BY type;
    """,

    "Readers who borrowed manuals":
    """
    SELECT DISTINCT r.last_name, r.first_name
    FROM readers r
    JOIN book_loans bl
    ON r.ticket_number = bl.ticket_number
    JOIN books b
    ON bl.inventory_number = b.inventory_number
    WHERE b.type = 'посібник'
    ORDER BY r.last_name;
    """,

    "Technical books":
    """
    SELECT *
    FROM books
    WHERE section = 'технічна';
    """,

    "Return dates":
    """
    SELECT
        b.title,
        r.last_name,
        bl.issue_date,
        bl.issue_date + b.max_days AS return_date
    FROM book_loans bl
    JOIN books b
    ON bl.inventory_number = b.inventory_number
    JOIN readers r
    ON bl.ticket_number = r.ticket_number;
    """,

    "Cross query":
    """
    SELECT
        section,

        COUNT(CASE WHEN type = 'посібник' THEN 1 END) AS manuals,

        COUNT(CASE WHEN type = 'книга' THEN 1 END) AS books,

        COUNT(CASE WHEN type = 'періодичне видання' THEN 1 END) AS magazines

    FROM books
    GROUP BY section;
    """
}

for name, query in queries.items():

    print(f"\n===== QUERY: {name} =====")

    cursor.execute(query)

    rows = cursor.fetchall()

    headers = [desc[0] for desc in cursor.description]

    print(tabulate(rows, headers=headers, tablefmt="grid"))

cursor.close()
conn.close()