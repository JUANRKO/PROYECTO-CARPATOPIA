# rutas/clientes_ruta.py
from flask import Blueprint, render_template, request, redirect, url_for
from database.connection import conectar

clientes_bp = Blueprint('clientes', __name__, url_prefix='/clientes')

@clientes_bp.route("/", methods=["GET", "POST"])
def listar_clientes():
    conexion = conectar()
    cursor = conexion.cursor()

    filtro = request.form.get("filtro", "")
    if filtro:
        cursor.execute("""
            SELECT CI, Nombre_Cliente, Telefono, Correo_Electronico
            FROM Cliente
            WHERE CI LIKE ? OR Nombre_Cliente LIKE ? OR Telefono LIKE ?
        """, (f"%{filtro}%", f"%{filtro}%", f"%{filtro}%"))
    else:
        cursor.execute("SELECT CI, Nombre_Cliente, Telefono, Correo_Electronico FROM Cliente")

    clientes = cursor.fetchall()
    conexion.close()
    return render_template("clientes.html", clientes=clientes, filtro=filtro)

@clientes_bp.route("/agregar", methods=["POST"])
def agregar_cliente():
    datos = (
        request.form["ci"],
        request.form["nombre"],
        request.form["telefono"],
        request.form["correo"]
    )
    conexion = conectar()
    cursor = conexion.cursor()
    cursor.execute("""
        INSERT INTO Cliente (CI, Nombre_Cliente, Telefono, Correo_Electronico)
        VALUES (?, ?, ?, ?)
    """, datos)
    conexion.commit()
    conexion.close()
    return redirect(url_for("clientes.listar_clientes"))

@clientes_bp.route("/compras/<int:ci>")
def ver_compras_cliente(ci):
    conexion = conectar()
    cursor = conexion.cursor()
    cursor.execute("""
        SELECT ID_CompraCli, Fecha_Compra, Total_Compra, Forma_Pago
        FROM Compra_cli
        WHERE ID_Cliente = ?
    """, (ci,))
    compras = cursor.fetchall()
    conexion.close()
    return render_template("compras_cliente.html", compras=compras, cliente_id=ci)

