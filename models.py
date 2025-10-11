from app import db
from flask_login import UserMixin
from werkzeug.security import generate_password_hash, check_password_hash

class PersonalMedico(db.Model, UserMixin):
    __tablename__ = 'PersonalMedico'
    
    Id_Personal = db.Column(db.Integer, primary_key=True)
    Nombre = db.Column(db.String(100), nullable=False)
    Apellido = db.Column(db.String(100), nullable=False)
    Especialidad = db.Column(db.String(100), nullable=False)
    CedulaProfesional = db.Column(db.String(100), nullable=False, unique=True)
    Rol = db.Column(db.String(100), nullable=False)
    Telefono = db.Column(db.String(100), nullable=False)
    password_hash = db.Column(db.String(128))

    def set_password(self, password):
        self.password_hash = generate_password_hash(password)

    def check_password(self, password):
        return check_password_hash(self.password_hash, password)

    def get_id(self):
           return (self.Id_Personal)

# Aquí puedes añadir el resto de las clases para las otras tablas
# Por ejemplo: Pacientes, Citas, etc.
