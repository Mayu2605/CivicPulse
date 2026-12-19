import pandas as pd
import duckdb
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent

file_name = "VUVL_dockets_2025_12.csv"
clean_file = BASE_DIR / "VUVL_dockets_2025_12_clean.csv"
db_path = BASE_DIR / "civicpulse_clean.duckdb"

# Read original CSV
df = pd.read_csv(
    BASE_DIR / file_name,
    dtype=str,
    keep_default_na=False
)

print("FIRST FIVE ROWS:")
print(df.head())

print("\nCOLUMN NAMES:")
print(df.columns.tolist())

rows_read = len(df)

# Remove only completely identical rows
clean_df = df.drop_duplicates()

rows_loaded = len(clean_df)
rows_set_aside = rows_read - rows_loaded

assert rows_read == rows_loaded + rows_set_aside

# Save cleaned CSV
clean_df.to_csv(clean_file, index=False)

# Create new database
con = duckdb.connect(str(db_path))

try:
    con.execute("BEGIN TRANSACTION")

    con.execute("""
        CREATE TABLE dockets AS
        SELECT * FROM read_csv_auto(?)
    """, [str(clean_file)])

    con.execute("""
        CREATE TABLE run_log (
            file_name VARCHAR,
            rows_read INTEGER,
            rows_loaded INTEGER,
            rows_set_aside INTEGER
        )
    """)

    con.execute(
        "INSERT INTO run_log VALUES (?, ?, ?, ?)",
        [file_name, rows_read, rows_loaded, rows_set_aside]
    )

    con.execute("COMMIT")

    print("\n===== CIVICPULSE LOAD SUMMARY =====")
    print("File name:", file_name)
    print("Rows read:", rows_read)
    print("Rows loaded:", rows_loaded)
    print("Rows set aside:", rows_set_aside)
    print("STATUS: SUCCESS")

except Exception:
    con.execute("ROLLBACK")
    raise

finally:
    con.close()

input("\nPress ENTER to close...")