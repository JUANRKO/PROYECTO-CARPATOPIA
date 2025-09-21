from flask import Blueprint, render_template, request, redirect
from database.connection import conectar, obtener_productos_desde_bd, obtener_categorias_desde_bd

mantenedor_bp = Blueprint('mantenedor', __name__)

# Mostrar productos
@mantenedor_bp.route('/mantenedor/productos')
def productos():
    productos = obtener_productos_desde_bd()
    categorias = obtener_categorias_desde_bd()
    return render_template('mantenedor_productos.html', productos=productos, categorias=categorias)

# Agregar producto
@mantenedor_bp.route('/mantenedor/productos/agregar', methods=['POST'])
def agregar_producto():
    nombre = request.form['nombre']
    precio = request.form['precio']
    stock = request.form['stock']
    
    id_categoria = request.form.get('id_categoria')
    print("ID Categoría recibido:", id_categoria)  # 👈 COPIA AQUÍ ESTA LÍNEA

    if not id_categoria:
        return "Falta seleccionar categoría", 400

    conn = conectar()
    cursor = conn.cursor()

    cursor.execute("""
        INSERT INTO Producto (Nombre_Producto, Precio_Unitario, Stock, ID_Categoria)
        VALUES (?, ?, ?, ?)
    """, (nombre, precio, stock, id_categoria))

    conn.commit()
    conn.close()
    return redirect('/mantenedor/productos')


# Editar producto
@mantenedor_bp.route('/mantenedor/editar/<int:id>', methods=['GET', 'POST'])
def editar_producto(id):
    conn = conectar()
    cursor = conn.cursor()

    if request.method == 'POST':
        nombre = request.form['nombre']
        precio = request.form['precio']
        stock = request.form['stock']

        print(f"Editando producto ID {id}: {nombre}, {precio}, {stock}")  # DEBUG

        cursor.execute("""
            UPDATE Producto SET Nombre_Producto=?, Precio_Unitario=?, Stock=?
            WHERE ID_Producto=?
        """, (nombre, precio, stock, id))
        conn.commit()

        print("Filas afectadas:", cursor.rowcount)  # DEBUG

        conn.close()
        return redirect('/mantenedor/productos')

    cursor.execute("SELECT Nombre_Producto, Precio_Unitario, Stock FROM Producto WHERE ID_Producto=?", (id,))
    producto = cursor.fetchone()
    conn.close()
    return render_template('editar_producto.html', id=id, producto=producto)

# Eliminar producto
@mantenedor_bp.route('/mantenedor/eliminar/<int:id>')
def eliminar_producto(id):
    conn = conectar()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM Producto WHERE ID_Producto=?", (id,))
    conn.commit()
    conn.close()
    return redirect('/mantenedor/productos')

@mantenedor_bp.route('/mantenedor/categorias/agregar', methods=['POST'])
def agregar_categoria():
    nombre_categoria = request.form['nombre_categoria']
    conn = conectar()
    cursor = conn.cursor()
    cursor.execute("INSERT INTO Categoria_Producto (Nombre_Categoria) VALUES (?)", (nombre_categoria,))
    conn.commit()
    conn.close()
    return redirect('/mantenedor/productos')  # o a donde quieras redirigir


