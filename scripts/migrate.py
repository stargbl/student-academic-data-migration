import mysql.connector
import psycopg2

mysql_conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="your_mysql_password",  
    database="academic_source"
)
mysql_cursor = mysql_conn.cursor(dictionary=True)


pg_conn = psycopg2.connect(
    host="localhost",
    database="academic_target",
    user="postgres",
    password="your_postgresql_password", 
    port="5432"
)
pg_cursor = pg_conn.cursor()


def migrate_prodi():
    mysql_cursor.execute("SELECT * FROM prodi")
    rows = mysql_cursor.fetchall()

    for row in rows:
        pg_cursor.execute(
            """
            INSERT INTO prodi (id_prodi, nama_prodi)
            VALUES (%s, %s)
            ON CONFLICT (id_prodi) DO NOTHING
            """,
            (row["id_prodi"], row["nama_prodi"])
        )
    pg_conn.commit()
    print("Migrasi tabel prodi berhasil")


def migrate_mata_kuliah():
    mysql_cursor.execute("SELECT * FROM mata_kuliah")
    rows = mysql_cursor.fetchall()

    for row in rows:
        pg_cursor.execute(
            """
            INSERT INTO mata_kuliah (id_mk, kode_mk, nama_mk, sks)
            VALUES (%s, %s, %s, %s)
            ON CONFLICT (id_mk) DO NOTHING
            """,
            (row["id_mk"], row["kode_mk"], row["nama_mk"], row["sks"])
        )
    pg_conn.commit()
    print("Migrasi tabel mata_kuliah berhasil")


def migrate_mahasiswa():
    mysql_cursor.execute("SELECT * FROM mahasiswa")
    rows = mysql_cursor.fetchall()

    for row in rows:
        pg_cursor.execute(
            """
            INSERT INTO mahasiswa (nim, nama_mahasiswa, jk, tanggal_lahir, id_prodi, angkatan)
            VALUES (%s, %s, %s, %s, %s, %s)
            ON CONFLICT (nim) DO NOTHING
            """,
            (
                row["nim"],
                row["nama_mahasiswa"],
                row["jk"],
                row["tanggal_lahir"],
                row["id_prodi"],
                row["angkatan"]
            )
        )
    pg_conn.commit()
    print("Migrasi tabel mahasiswa berhasil")


def migrate_krs():
    mysql_cursor.execute("SELECT * FROM krs")
    rows = mysql_cursor.fetchall()

    for row in rows:
        pg_cursor.execute(
            """
            INSERT INTO krs (id_krs, nim, id_mk, semester, nilai)
            VALUES (%s, %s, %s, %s, %s)
            ON CONFLICT (id_krs) DO NOTHING
            """,
            (
                row["id_krs"],
                row["nim"],
                row["id_mk"],
                row["semester"],
                row["nilai"]
            )
        )
    pg_conn.commit()
    print("Migrasi tabel krs berhasil")


def validate_counts():
    tables = ["prodi", "mata_kuliah", "mahasiswa", "krs"]

    print("\n=== HASIL VALIDASI JUMLAH DATA ===")

    for table in tables:
        mysql_cursor.execute(f"SELECT COUNT(*) AS total FROM {table}")
        mysql_count = mysql_cursor.fetchone()["total"]

        pg_cursor.execute(f"SELECT COUNT(*) FROM {table}")
        pg_count = pg_cursor.fetchone()[0]

        status = "VALID" if mysql_count == pg_count else "TIDAK VALID"

        print(f"Tabel {table}: MySQL = {mysql_count}, PostgreSQL = {pg_count} --> {status}")


try:
    migrate_prodi()
    migrate_mata_kuliah()
    migrate_mahasiswa()
    migrate_krs()
    print("Semua migrasi selesai")

    validate_counts()

except Exception as e:
    print("Terjadi error:", e)
    pg_conn.rollback()


mysql_cursor.close()
mysql_conn.close()
pg_cursor.close()
pg_conn.close()