from flask import Flask, redirect, session, render_template
from rutas.login_ruta import login_bp
from rutas.usuario_ruta import usuarios_bp
from rutas.mantenedor_ruta import mantenedor_bp
from rutas.compras_ruta import compras_bp
from rutas.clientes_ruta import clientes_bp
# from rutas.ventas_ruta import ventas_bp  
from database.connection import obtener_productos_desde_bd, obtener_clientes_desde_bd

app = Flask(__name__)
app.secret_key = 'clave_segura_carpatopia'

# Registrar blueprints
app.register_blueprint(login_bp)
app.register_blueprint(usuarios_bp)
app.register_blueprint(mantenedor_bp)
app.register_blueprint(compras_bp)
app.register_blueprint(clientes_bp)
# app.register_blueprint(ventas_bp)

@app.route('/')
def home():
    return redirect('/login')

@app.route('/logout')
def logout():
    session.clear()
    return redirect('/login')

@app.route('/dashboard')
def dashboard():
    if 'usuario' in session:
        productos = obtener_productos_desde_bd()
        clientes = obtener_clientes_desde_bd()
        return render_template('dashboard.html', productos=productos, clientes=clientes)
    return redirect('/login')

if __name__ == '__main__':
    app.run(debug=True)

