CREATE TABLE Pacientes (
Id_Paciente INT NOT NULL PRIMARY KEY,
Nombre VARCHAR(100) NOT NULL,
Apellido VARCHAR(100) NOT NULL,
Fecha date NOT NULL,
Genero VARCHAR(100) NOT NULL,
Direccion VARCHAR(100) NOT NULL,
Ciudad VARCHAR(100) NOT NULL,
Estado VARCHAR(100) NOT NULL,
Telefono VARCHAR(100) NOT NULL,
Nombredeemergencia VARCHAR(100) NOT NULL,
TelefonodeEmergencia VARCHAR(100) NOT NULL,
FechaRegistro DATE NOT NULL
);

CREATE TABLE PersonalMedico (
Id_Personal INT NOT NULL PRIMARY KEY,
Nombre VARCHAR(100) NOT NULL,
Apellido VARCHAR(100) NOT NULL,
Especialidad VARCHAR(100) NOT NULL ,
CedulaProfesional VARCHAR (100) NOT NULL,
Rol VARCHAR(100) NOT NULL,
Telefono VARCHAR(100) NOT NULL
);

CREATE TABLE  Citas (
 Id_Cita INT PRIMARY KEY NOT NULL,
FOREIGN KEY (Id_Paciente) REFERENCES Pacientes (Id_Paciente),
FOREIGN KEY (Id_Personal) REFERENCES PersonalMedico (Id_Personal),
FechaHora DATETIME NOT NULL,
MotivoConsulta TEXT,
Estado VARCHAR(100) NOT NULL
);

CREATE TABLE HistorialClinicoGeneral(
Id_Historia INT PRIMARY KEY NOT NULL,
FOREIGN KEY (Id_Paciente) REFERENCES Pacientes (Id_Paciente),
Alergias TEXT NOT NULL,
CirugiasPrevias TEXT NOT NULL,
MedicamentosActuales TEXT NOT NULL,
AntecedentesHeredoitarios TEXT NOT NULL
);

CREATE TABLE AntecedentesGinecoObstetricos(
Id_Antecedente INT PRIMARY KEY NOT NULL,
FOREIGN KEY (Id_Paciente) REFERENCES Pacientes (Id_Paciente),
Menarquia INT NOT NULL,
CicloMenstrual VARCHAR(100) NOT NULL,
FechaUltimaMens DATE NOT NULL,
Gestaciones INT NOT NULL,
Partos INT NOT NULL,
Cesareas INT NOT NULL,
Abortos INT NOT NULL,
FechaUltimoPN DATE NOT NULL,
ResultadoUltimoPN VARCHAR(100) NOT NULL,
FechaUltimaMamografia DATE NOT NULL, 
ResultadoUltimaMamografia VARCHAR(100) NOT NULL,
HistorialITS TEXT NOT NULL
);

CREATE TABLE RegistrosConsulta (
    ID_Registro INT PRIMARY KEY,
    ID_Cita INT,
    Anamnesis TEXT,
    ExamenFisico TEXT,
    Diagnostico TEXT,
    PlanTratamiento TEXT,
    
    -- Definición de la Clave Foránea
    FOREIGN KEY (ID_Cita) REFERENCES Citas(ID_Cita)
);

CREATE TABLE ResultadosEstudios (
    ID_Resultado INT PRIMARY KEY,
    ID_Paciente INT,
    ID_PersonalSolicitante INT,
    TipoEstudio VARCHAR(100),
    FechaEstudio DATE,
    ResultadoTexto TEXT,
    ArchivoAdjunto VARCHAR(255),
    
    -- Definición de las Claves Foráneas
    FOREIGN KEY (ID_Paciente) REFERENCES Pacientes(ID_Paciente),
    FOREIGN KEY (ID_PersonalSolicitante) REFERENCES PersonalMedico(ID_PersonalID)
);

CREATE TABLE Prescripciones (
    ID_Prescripcion INT PRIMARY KEY,
    ID_RegistroConsulta INT,
    Medicamento VARCHAR(150),
    Dosis_Frecuencia_DuracionTratamiento VARCHAR(255),
    FechaPrescripcion DATE,
    
    -- Definición de la Clave Foránea
    FOREIGN KEY (ID_RegistroConsulta) REFERENCES RegistrosConsulta(ID_Registro)
);

 CREATE TABLE PlanesDeSeguimiento (
    ID_PlanSeguimiento INT PRIMARY KEY,
    ID_Paciente INT,
    ID_PersonalResponsable INT,
    NombrePlan VARCHAR(150),
    DiagnosticoAsociado VARCHAR(150),
    FechaInicio DATE,
    FechaFinEstimada DATE,
    EstadoPlan VARCHAR(50), -- Ej: 'Activo', 'Finalizado'
    
    -- Definición de las Claves Foráneas
    FOREIGN KEY (ID_Paciente) REFERENCES Pacientes(ID_Paciente),
    FOREIGN KEY (ID_PersonalResponsable) REFERENCES PersonalMedico(ID_PersonalID)
);

CREATE TABLE EntradasDeSeguimiento (
    ID_Entrada INT PRIMARY KEY,
    ID_PlanSeguimiento INT,
    FechaEntrada DATETIME,
    ID_CitaAsociada INT NULL, -- Es opcional, por lo tanto, puede ser NULL
    NotasProfesional TEXT,
    NotasPaciente TEXT,
    Metricas BOOL, -- Ideal para almacenar pares clave-valor (ej: {"Peso": 70.5, "Presion": "120/80"})
    
    -- Definición de las Claves Foráneas
    FOREIGN KEY (ID_PlanSeguimiento) REFERENCES PlanesDeSeguimiento(ID_PlanSeguimiento),
    FOREIGN KEY (ID_CitaAsociada) REFERENCES Citas(ID_Cita)
);