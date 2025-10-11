from app import app, db
from models import PersonalMedico

def init_db():
    with app.app_context():
        # Crea todas las tablas
        db.create_all()

        # Opcional: Insertar un usuario de prueba si no existe
        if not PersonalMedico.query.filter_by(CedulaProfesional='12345678').first():
            user = PersonalMedico(
                Nombre='Doctor',
                Apellido='Prueba',
                Especialidad='Cardiología',
                CedulaProfesional='12345678',
                Rol='Médico',
                Telefono='5512345678'
            )
            user.set_password('password123')
            db.session.add(user)
            db.session.commit()
            print("Base de datos inicializada y usuario de prueba creado.")
        else:
            print("La base de datos ya estaba inicializada.")

if __name__ == '__main__':
    init_db()
