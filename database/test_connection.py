from database.connection import conectar

conn = conectar()
if conn:
    cursor = conn.cursor()
    cursor.execute("SELECT GETDATE()")
    row = cursor.fetchone()
    print("🕒 Fecha actual desde SQL Server:", row[0])
    conn.close()
else:
    print("❌ No se pudo establecer la conexión.")

