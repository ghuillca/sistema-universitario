CREATE TABLE Alumno (
    ID_Alumno INT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Apellidos VARCHAR(50) NOT NULL,
    Correo_Personal VARCHAR(100),
    Correo_Estudiante VARCHAR(100) NOT NULL UNIQUE,
    Telefono VARCHAR(15),
    Estado VARCHAR(20)
);

CREATE TABLE Profesor (
    ID_Profesor INT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Apellidos VARCHAR(50) NOT NULL,
    Especialidad VARCHAR(100),
    Correo_Inst VARCHAR(100) NOT NULL UNIQUE
);
--sobre esta tabla pusimos un FK para hacer que no todos lleven cursos de ciclos altos
CREATE TABLE Curso (
    ID_Curso VARCHAR(10) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Creditos INT NOT NULL,
    Horas INT NOT NULL,
    Ciclo VARCHAR(10),
    Tipo VARCHAR(20),
    id_preriquisito VARCHAR(10),
    FOREIGN KEY (id_preriquisito) REFERENCES Curso(ID_Curso) 
);

CREATE TABLE Aula_Horario (
    ID_Horario INT PRIMARY KEY,
    Aula VARCHAR(50) NOT NULL,
    Dia_Semana VARCHAR(20) NOT NULL,
    Hora VARCHAR(20),
    Hora_I TIME,
    Hora_F TIME
);

CREATE TABLE Matricula (
    ID_Matricula INT PRIMARY KEY,
    ID_Alumno INT NOT NULL,
    Fecha DATE NOT NULL,
    Ciclo VARCHAR(10) NOT NULL,
    Fecha_Matricula TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Alumno) REFERENCES Alumno(ID_Alumno)
);

CREATE TABLE Pagos (
    ID_Pago INT PRIMARY KEY,
    ID_Alumno INT NOT NULL,
    Monto DECIMAL(10,2) NOT NULL,
    Fecha_Pago DATE NOT NULL,
    Estado VARCHAR(20) NOT NULL,
    Tipo VARCHAR(50),
    FOREIGN KEY (ID_Alumno) REFERENCES Alumno(ID_Alumno)
);

CREATE TABLE Detalle_Matricula (
    ID_Detalle INT PRIMARY KEY,
    ID_Curso VARCHAR(10) NOT NULL,
    ID_Matricula INT NOT NULL,
    ID_Profesor INT NOT NULL,
    ID_Horario INT NOT NULL,
    Nota_Final DECIMAL(4,2),
    Asistencia INT,
    FOREIGN KEY (ID_Curso) REFERENCES Curso(ID_Curso),
    FOREIGN KEY (ID_Matricula) REFERENCES Matricula(ID_Matricula),
    FOREIGN KEY (ID_Profesor) REFERENCES Profesor(ID_Profesor),
    FOREIGN KEY (ID_Horario) REFERENCES Aula_Horario(ID_Horario)
);

--NOS DAMOS CUENTA QUE SERIA MEJOR PONER EN DEFAULT LA COLUMNA 'ESTADO' DE LA TABLA ALUMNO--
--HACEMOS UN ALTER TABLE PARA MODIFICARLA--

ALTER TABLE Alumno 
ALTER COLUMN Estado SET DEFAULT 'Activo';

--AHORA HAREMOS QUE SOLAMENTE PERMITA 4 TIPOS DE ESTADO IGUALMENTE USANDO ALTER TABLE
--USAMOS ADD PARA AGREGAR LA REGLA CHECK
ALTER TABLE Alumno 
ADD CONSTRAINT chk_estado_alumno 
CHECK (estado IN ('Activo', 'Retirado', 'Deudor', 'Egresado')); -- estos 4 son los unicos estados que se permite

SELECT * FROM ALUMNO;





