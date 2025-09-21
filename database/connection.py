import pyodbc

def conectar():
    try:
        conexion = pyodbc.connect(
            'DRIVER={ODBC Driver 17 for SQL Server};'
            'SERVER=DESKTOP-JJEKN8M\\SQLEXPRESS;'
            'DATABASE=ProyectoFinalBD22;'
            'Trusted_Connection=yes;'
        )
        print("✅ Conexión exitosa a SQL Server.")
        return conexion
    except Exception as e:
        print("❌ Error al conectar con SQL Server:", e)
        return None

def obtener_conexion():
    return conectar()

def obtener_productos_desde_bd():
    conn = obtener_conexion()
    cursor = conn.cursor()
    cursor.execute("SELECT ID_Producto, Nombre_Producto, Precio_Unitario, Stock FROM Producto")
    filas = cursor.fetchall()
    conn.close()
    return [{'id': f[0], 'nombre': f[1], 'precio': f[2], 'stock': f[3]} for f in filas]

def obtener_categorias_desde_bd():
    conn = obtener_conexion()
    cursor = conn.cursor()
    cursor.execute("SELECT ID_Categoria, Nombre_Categoria FROM Categoria_Producto")
    categorias = cursor.fetchall()
    conn.close()
    return categorias

def obtener_clientes_desde_bd():
    conn = obtener_conexion()
    cursor = conn.cursor()
    cursor.execute("SELECT ID_Cliente, Nombre_Cliente FROM Cliente")
    clientes = cursor.fetchall()
    conn.close()
    return [{'ID_Cliente': c[0], 'Nombre_Cliente': c[1]} for c in clientes]

