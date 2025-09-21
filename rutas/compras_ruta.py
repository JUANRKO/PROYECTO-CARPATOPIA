from flask import Blueprint, render_template, request
from database.connection import conectar

compras_bp = Blueprint('compras', __name__, url_prefix='/compras')

@compras_bp.route("/", methods=["GET", "POST"])
def compras():
    conexion = conectar()
    cursor = conexion.cursor()

    # Obtener todas las compras
    cursor.execute("""
        SELECT c.ID_CompraCli, c.Fecha_Compra, cl.Nombre_Cliente, 
               c.Total_Compra, c.Forma_Pago, e.Nombre_Empleado
        FROM Compra_cli c
        JOIN Cliente cl ON c.ID_Cliente = cl.CI
        JOIN Empleado e ON c.NIT_Empleado = e.NIT_Empleado
    """)
    compras = cursor.fetchall()

    detalles = []
    if request.method == "POST":
        id_busqueda = request.form.get("id_compra")
        if id_busqueda:
            cursor.execute("""
                SELECT d.ID_Producto, p.Nombre_Producto, d.Cantidad, d.Precio_Unitario, 
                       d.Subtotal, cl.Nombre_Cliente, e.Nombre_Empleado, c.Fecha_Compra, c.Total_Compra
                FROM Detalle_CompraCli d
                JOIN Producto p ON d.ID_Producto = p.ID_Producto
                JOIN Compra_cli c ON d.ID_CompraCli = c.ID_CompraCli
                JOIN Cliente cl ON c.ID_Cliente = cl.CI
                JOIN Empleado e ON c.NIT_Empleado = e.NIT_Empleado
                WHERE d.ID_CompraCli = ?
            """, (id_busqueda,))
            detalles = cursor.fetchall()

    conexion.close()
    return render_template("compras.html", compras=compras, detalles=detalles)
