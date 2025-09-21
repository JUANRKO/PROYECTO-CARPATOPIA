# En database/factura_dao.py (puedes crear este archivo)

from database.connection import conectar

def obtener_datos_factura(id_compra):
    conn = conectar()
    cursor = conn.cursor()

    # Datos generales de la venta
    cursor.execute("""
        SELECT cc.ID_Compra, cc.Fecha_Compra, cc.Forma_Pago, cc.Total_Compra,
               c.Nombre_Cliente, e.Nombre_Empleado
        FROM Compra_cli cc
        JOIN Cliente c ON cc.ID_Cliente = c.ID_Cliente
        JOIN Empleado e ON cc.ID_Empleado = e.ID_Empleado
        WHERE cc.ID_Compra = ?
    """, (id_compra,))
    row = cursor.fetchone()

    if not row:
        return None, []

    venta = {
        'ID_Compra': row[0],
        'Fecha_Compra': row[1],
        'Forma_Pago': row[2],
        'Total_Compra': row[3],
        'Nombre_Cliente': row[4],
        'Nombre_Empleado': row[5],
    }

    # Detalles de la compra
    cursor.execute("""
        SELECT p.Nombre_Producto, d.Cantidad, d.Precio_Unitario,
               d.Cantidad * d.Precio_Unitario AS Subtotal
        FROM Detalle_Compra_cli d
        JOIN Producto p ON d.ID_Producto = p.ID_Producto
        WHERE d.ID_Compra = ?
    """, (id_compra,))
    detalles = [{
        'Nombre_Producto': r[0],
        'Cantidad': r[1],
        'Precio_Unitario': r[2],
        'Subtotal': r[3]
    } for r in cursor.fetchall()]

    conn.close()
    return venta, detalles
