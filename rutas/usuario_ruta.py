from flask import Blueprint, render_template, session, redirect
from database.connection import conectar

usuarios_bp = Blueprint('usuarios', __name__)

@usuarios_bp.route('/usuarios')
def gestion_usuarios():
    if 'usuario' in session and session['rol'] == 'ADMINISTRADOR':
        conn = conectar()
        cursor = conn.cursor()
        cursor.execute("SELECT IdUsuario, Usuario, Rol, Estado FROM UsuariosSistema")
        usuarios = cursor.fetchall()
        conn.close()
        return render_template('usuarios.html', usuarios=usuarios)
    else:
        return redirect('/')
