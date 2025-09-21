from flask import Blueprint, render_template, request, redirect, session
from database.connection import conectar, obtener_productos_desde_bd  # ✅ Importamos la función que obtiene productos

login_bp = Blueprint('login', __name__)

# Mostrar formulario de login
@login_bp.route('/', methods=['GET'])
def login_form():
    return render_template('login.html')

# Procesar login
@login_bp.route('/login', methods=['POST'])
def login():
    usuario = request.form['usuario']
    contrasena = request.form['contrasena']

    conn = conectar()
    cursor = conn.cursor()

    # ✅ Consulta con JOIN para obtener el nombre del rol
    query = """
    SELECT u.Usuario, u.Contrasena, u.Estado, r.NombreRol
    FROM UsuariosSistema u
    JOIN RolUsuario r ON u.ID_Rol = r.ID_Rol
    WHERE u.Usuario = ? AND u.Contrasena = ? AND u.Estado = 'Activo'
    """
    cursor.execute(query, (usuario, contrasena))
    user = cursor.fetchone()
    conn.close()

    if user:
        session['usuario'] = usuario
        session['rol'] = user[3].upper()  # ✅ Nombre del rol (ADMINISTRADOR, SUPERADMIN, etc.)
        print("✅ Login correcto de:", usuario, "-", session['rol'])
        return redirect('/dashboard')
    else:
        return render_template('login.html', mensaje="Usuario o contraseña incorrectos")

# Mostrar panel principal
@login_bp.route('/dashboard')
def dashboard():
    if 'usuario' in session:
        productos = obtener_productos_desde_bd()
        return render_template('dashboard.html', productos=productos)
    else:
        return redirect('/')
