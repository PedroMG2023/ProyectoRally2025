from flask import Flask, render_template, request, redirect, url_for, flash
from flask_sqlalchemy import SQLAlchemy
from flask_login import LoginManager, login_user, logout_user, login_required, current_user

app = Flask(__name__)
app.config['SECRET_KEY'] = 'tu_super_secreto_aqui'  # Cambia esto por una clave secreta real
# Configura la URI de la base de datos para usar SQLite en local.
app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///rally.db'
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

db = SQLAlchemy(app)
login_manager = LoginManager(app)
login_manager.login_view = 'home'
login_manager.login_message = 'Por favor, inicia sesión para acceder a esta página.'

from models import PersonalMedico

@login_manager.user_loader
def load_user(user_id):
    return PersonalMedico.query.get(int(user_id))

@app.route('/', methods=['GET', 'POST'])
def home():
    if current_user.is_authenticated:
        return redirect(url_for('dashboard'))
    if request.method == 'POST':
        cedula = request.form['cedula']
        password = request.form['password']
        user = PersonalMedico.query.filter_by(CedulaProfesional=cedula).first()
        if user and user.check_password(password):
            login_user(user)
            return redirect(url_for('dashboard'))
        else:
            flash('Cédula o contraseña incorrecta.')
    return render_template('index.html')

@app.route('/login', methods=['GET', 'POST'])
def login():
    return redirect(url_for('home'))

@app.route('/dashboard')
@login_required
def dashboard():
    return render_template('/templates/dashboard.html')

@app.route('/logout')
@login_required
def logout():
    logout_user()
    return redirect(url_for('home'))

# Las rutas de login, logout y protegidas se añadirán aquí

if __name__ == '__main__':
    app.run(debug=True)