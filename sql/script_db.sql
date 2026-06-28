-- =========================================================================
-- PROYECTO: INSTITUTO DE IDIOMAS
-- CREACIÓN DE LA BASE DE DATOS
-- =========================================================================

CREATE DATABASE InstitutoIdiomas ON PRIMARY
(
	NAME = InstitutoIdiomas_Data,
	FILENAME = 'C:\2026A\InstitutoIdiomas.mdf',
	SIZE = 10MB,
	MAXSIZE = 500MB,
	FILEGROWTH = 10MB
)
LOG ON
(
	NAME = InstitutoIdiomas_Log,
	FILENAME = 'C:\2026A\InstitutoIdiomas.ldf',
	SIZE = 5MB,
	MAXSIZE = 100MB,
	FILEGROWTH = 5MB
)
PRINT 'Base de datos creada exitosamente.'
GO

USE InstitutoIdiomas
GO

SET LANGUAGE SPANISH
GO

-- =========================================================================
-- CREACIÓN DE TABLAS
-- =========================================================================
-- TABLAS INDEPENDIENTES
-- -------------------------------------------------------------------------

CREATE TABLE Idioma (
	idioma_id			INT IDENTITY(1,1) NOT NULL,
    nombre_idioma		VARCHAR(50) NOT NULL,
    estado				BIT
)
GO
PRINT 'Tabla Idioma creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE PeriodoAcademico (
	periodo_id			INT IDENTITY(1,1) NOT NULL,
	nombre_periodo		VARCHAR(50) NOT NULL,
	fecha_inicio		DATE NOT NULL,
	fecha_final			DATE NOT NULL
)
GO
PRINT 'Tabla PeriodoAcademico creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Horario (
	horario_id			INT IDENTITY(1,1) NOT NULL,
	descripcion_dias	VARCHAR(50) NOT NULL,
	hora_inicio			TIME NOT NULL,
	hora_fin			TIME NOT NULL,
	estado				BIT
)
GO
PRINT 'Tabla Horario creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Aula (
	aula_id				INT IDENTITY(1,1) NOT NULL,
	nombre_aula			VARCHAR(50) NOT NULL,
	capacidad			INT NOT NULL,
	estado				BIT
)
GO
PRINT 'Tabla Aula creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Cargo (
	cargo_id			INT IDENTITY(1,1) NOT NULL,
	nombre_cargo		VARCHAR(50) NOT NULL,
	sueldo_base			DECIMAL(10,2) NOT NULL
)
GO
PRINT 'Tabla Cargo creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE MetodoPago (
	metodo_id			INT IDENTITY(1,1) NOT NULL,
	nombre_metodo		VARCHAR(50) NOT NULL
)
GO
PRINT 'Tabla MetodoPago creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Evaluacion (
	evaluacion_id		INT IDENTITY(1,1) NOT NULL,
	nombre_evaluacion	VARCHAR(50) NOT NULL,
	porcentaje			INT NOT NULL
)
GO
PRINT 'Tabla Evaluacion creada.'
GO

-- -------------------------------------------------------------------------
-- TABLAS DEPENDIENTES SIMPLES
-- -------------------------------------------------------------------------

CREATE TABLE Personal (
	personal_id			INT IDENTITY(1,1) NOT NULL,
	codigo_empleado		AS ('EMP-' + RIGHT('0000' + CAST(personal_id AS VARCHAR), 4)) PERSISTED,
	nombres				VARCHAR(50) NOT NULL,
	apellidos			VARCHAR(50) NOT NULL,
	dni					CHAR(8) NOT NULL,
	telefono			CHAR(9) NOT NULL,
	correo				VARCHAR(50) NOT NULL,
	fecha_contratacion	DATE NOT NULL,
	estado				BIT
)
GO
PRINT 'Tabla Personal creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Estudiante (
	estudiante_id		INT IDENTITY(1,1) NOT NULL,
	codigo_estudiante	AS ('EST-' + RIGHT('0000' + CAST(estudiante_id AS VARCHAR), 4)) PERSISTED,
	nombres				VARCHAR(50) NOT NULL,
	apellidos			VARCHAR(50) NOT NULL,
	dni					CHAR(8) NOT NULL,
	telefono			CHAR(9) NOT NULL,
	telefono_emergencia VARCHAR(50),
	correo				VARCHAR(50) NOT NULL,
	fecha_nacimiento	DATE NOT NULL,
	fecha_registro		DATE NOT NULL,
	estado				BIT
)
GO
PRINT 'Tabla Estudiante creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE ProgramaEstudio (
	programa_id			INT IDENTITY(1,1) NOT NULL,
	idioma_id			INT NOT NULL,
	nombre_programa		VARCHAR(50) NOT NULL,
	estado				BIT
)
GO
PRINT 'Tabla ProgramaEstudio creada.'
GO

-- -------------------------------------------------------------------------
-- TABLAS DEPENDIENTES INTERMEDIAS
-- -------------------------------------------------------------------------

CREATE TABLE Docente (
	docente_id			INT NOT NULL,
	idioma_id			INT NOT NULL
)
GO
PRINT 'Tabla Docente creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE EmpleadoAdministrativo (
	empleado_id			INT NOT NULL,
	cargo_id			INT NOT NULL
)
GO
PRINT 'Tabla EmpleadoAdministrativo creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE NivelAcademico (
	nivel_id			INT IDENTITY(1,1) NOT NULL,
	programa_id			INT NOT NULL,
	nombre_nivel		VARCHAR(50) NOT NULL,
	orden_nivel			VARCHAR(2) NOT NULL,
	horas_academicas	INT NOT NULL,
	estado				BIT
)
GO
PRINT 'Tabla NivelAcademico creada.'
GO

-- -------------------------------------------------------------------------
-- TABLAS TRANSACCIONALES Y OPERACIONES
-- -------------------------------------------------------------------------

CREATE TABLE CursoProgramado (
	curso_programado_id INT IDENTITY(1,1) NOT NULL,
	codigo_curso		AS ('CUR-' + RIGHT('0000' + CAST(curso_programado_id AS VARCHAR), 4)) PERSISTED,
	nivel_id			INT NOT NULL,
	periodo_id			INT NOT NULL,
	docente_id			INT NOT NULL,
	horario_id			INT NOT NULL,
	aula_id				INT NOT NULL,
	capacidad			INT NOT NULL,
	fecha_inicio		DATE NOT NULL,
	fecha_fin			DATE NOT NULL,
	estado				BIT
)
GO
PRINT 'Tabla CursoProgramado creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Matricula (
	matricula_id		INT IDENTITY(1,1) NOT NULL,
	folio_matricula		AS ('MAT-' + RIGHT('00000' + CAST(matricula_id AS VARCHAR), 5)) PERSISTED,
	estudiante_id		INT NOT NULL,
	curso_programado_id INT NOT NULL,
	fecha_matricula		DATE NOT NULL,
	estado				BIT
)
GO
PRINT 'Tabla Matricula creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Certificado (
	certificado_id		INT IDENTITY(1,1) NOT NULL,
	estudiante_id		INT NOT NULL,
	programa_id			INT NOT NULL,
	fecha_emision		DATE NOT NULL,
	codigo_validacion	VARCHAR(50) NOT NULL
)
GO
PRINT 'Tabla Certificado creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Asistencia (
	asistencia_id		INT IDENTITY(1,1) NOT NULL,
	matricula_id		INT NOT NULL,
	fecha_asistencia	DATE NOT NULL,
	estado_asistencia	VARCHAR(50) NOT NULL,
	observacion			VARCHAR(50)
)
GO
PRINT 'Tabla Asistencia creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Pago (
	pago_id				INT IDENTITY(1,1) NOT NULL,
	matricula_id		INT NOT NULL,
	empleado_id			INT NOT NULL,
	metodo_id			INT NOT NULL,
	fecha_pago			DATE NOT NULL,
	monto				DECIMAL(10,2) NOT NULL,
	estado				BIT
)
GO
PRINT 'Tabla Pago creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Comprobante (
	comprobante_id		INT IDENTITY(1,1) NOT NULL,
	pago_id				INT NOT NULL,
	tipo_comprobante	VARCHAR(50) NOT NULL,
	serie				VARCHAR(50) NOT NULL,
	numero				VARCHAR(50) NOT NULL,
	fecha_emision		DATE NOT NULL
)
GO
PRINT 'Tabla Comprobante creada.'
GO

-- -------------------------------------------------------------------------

CREATE TABLE Calificacion (
	calificacion_id		INT IDENTITY(1,1) NOT NULL,
	matricula_id		INT NOT NULL,
	evaluacion_id		INT NOT NULL,
	nota				DECIMAL(10,2) NOT NULL,
	fecha_registro		DATE NOT NULL
)
GO
PRINT 'Tabla Calificacion creada.'
GO

-- =========================================================================
-- CONSTRAINTS: FKs, PKs, UN, CH, DF
-- =========================================================================
-- TABLA: Idioma
-- -------------------------------------------------------------------------

ALTER TABLE Idioma 
ADD CONSTRAINT PK_Idioma 
PRIMARY KEY (idioma_id)
GO

ALTER TABLE Idioma 
ADD CONSTRAINT UN_Idioma_Nombre 
UNIQUE (nombre_idioma)
GO

ALTER TABLE Idioma 
ADD CONSTRAINT DF_Idioma_Estado 
DEFAULT 1 FOR estado
GO

PRINT 'Constraints de Idioma creados.'
GO

sp_helpconstraint Idioma
GO
SELECT * FROM Idioma
GO

-- -------------------------------------------------------------------------
-- TABLA: PeriodoAcademico
-- -------------------------------------------------------------------------

ALTER TABLE PeriodoAcademico 
ADD CONSTRAINT PK_Periodo 
PRIMARY KEY (periodo_id)
GO

ALTER TABLE PeriodoAcademico 
ADD CONSTRAINT CK_Periodo_Fechas 
CHECK (fecha_final > fecha_inicio)
GO

PRINT 'Constraints de PeriodoAcademico creados.'
GO

sp_helpconstraint PeriodoAcademico
GO
SELECT * FROM PeriodoAcademico
GO

-- -------------------------------------------------------------------------
-- TABLA: Horario
-- -------------------------------------------------------------------------

ALTER TABLE Horario 
ADD CONSTRAINT PK_Horario 
PRIMARY KEY (horario_id)
GO

ALTER TABLE Horario 
ADD CONSTRAINT CK_Horario_Horas 
CHECK (hora_fin > hora_inicio)
GO

ALTER TABLE Horario 
ADD CONSTRAINT DF_Horario_Estado 
DEFAULT 1 FOR estado
GO

PRINT 'Constraints de Horario creados.'
GO

sp_helpconstraint Horario
GO
SELECT * FROM Horario
GO

-- -------------------------------------------------------------------------
-- TABLA: Aula
-- -------------------------------------------------------------------------

ALTER TABLE Aula 
ADD CONSTRAINT PK_Aula 
PRIMARY KEY (aula_id)
GO

ALTER TABLE Aula 
ADD CONSTRAINT UN_Aula_Nombre 
UNIQUE (nombre_aula)
GO

ALTER TABLE Aula 
ADD CONSTRAINT CK_Aula_Capacidad 
CHECK (capacidad > 0)
GO

ALTER TABLE Aula 
ADD CONSTRAINT DF_Aula_Estado 
DEFAULT 1 FOR estado
GO

PRINT 'Constraints de Aula creados.'
GO

sp_helpconstraint Aula
GO
SELECT * FROM Aula
GO

-- -------------------------------------------------------------------------
-- TABLA: Cargo
-- -------------------------------------------------------------------------

ALTER TABLE Cargo 
ADD CONSTRAINT PK_Cargo 
PRIMARY KEY (cargo_id)
GO

ALTER TABLE Cargo 
ADD CONSTRAINT UN_Cargo_Nombre 
UNIQUE (nombre_cargo)
GO

ALTER TABLE Cargo 
ADD CONSTRAINT CK_Cargo_Sueldo 
CHECK (sueldo_base >= 1025.00)
GO

PRINT 'Constraints de Cargo creados.'
GO

sp_helpconstraint Cargo
GO
SELECT * FROM Cargo
GO

-- -------------------------------------------------------------------------
-- TABLA: MetodoPago
-- -------------------------------------------------------------------------

ALTER TABLE MetodoPago 
ADD CONSTRAINT PK_Metodo 
PRIMARY KEY (metodo_id)
GO

ALTER TABLE MetodoPago 
ADD CONSTRAINT UN_MetodoPago_Nombre 
UNIQUE (nombre_metodo)
GO

PRINT 'Constraints de MetodoPago creados.'
GO

sp_helpconstraint MetodoPago
GO
SELECT * FROM MetodoPago
GO

-- -------------------------------------------------------------------------
-- TABLA: Evaluacion
-- -------------------------------------------------------------------------

ALTER TABLE Evaluacion 
ADD CONSTRAINT PK_Evaluacion 
PRIMARY KEY (evaluacion_id)
GO

ALTER TABLE Evaluacion 
ADD CONSTRAINT UN_Evaluacion_Nombre 
UNIQUE (nombre_evaluacion)
GO

ALTER TABLE Evaluacion 
ADD CONSTRAINT CK_Evaluacion_Porcentaje 
CHECK (porcentaje > 0 AND porcentaje <= 100)
GO

PRINT 'Constraints de Evaluacion creados.'
GO

sp_helpconstraint Evaluacion
GO
SELECT * FROM Evaluacion
GO

-- -------------------------------------------------------------------------
-- TABLA: Personal
-- -------------------------------------------------------------------------

ALTER TABLE Personal 
ADD CONSTRAINT PK_Personal 
PRIMARY KEY (personal_id)
GO

ALTER TABLE Personal 
ADD CONSTRAINT UN_Personal_Codigo 
UNIQUE (codigo_empleado)
GO

ALTER TABLE Personal 
ADD CONSTRAINT UN_Personal_Dni 
UNIQUE (dni)
GO

ALTER TABLE Personal 
ADD CONSTRAINT UN_Personal_Correo 
UNIQUE (correo)
GO

ALTER TABLE Personal 
ADD CONSTRAINT CK_Personal_Dni 
CHECK (dni LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
GO

ALTER TABLE Personal 
ADD CONSTRAINT CK_Personal_Telefono 
CHECK (telefono LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
GO

ALTER TABLE Personal 
ADD CONSTRAINT CK_Personal_Correo
CHECK (correo LIKE '%_@__%.__%')
GO

ALTER TABLE Personal 
ADD CONSTRAINT DF_Personal_Estado 
DEFAULT 1 FOR estado
GO

PRINT 'Constraints de Personal creados.'
GO

sp_helpconstraint Personal
GO
SELECT * FROM Personal
GO

-- -------------------------------------------------------------------------
-- TABLA: Estudiante
-- -------------------------------------------------------------------------

ALTER TABLE Estudiante 
ADD CONSTRAINT PK_Estudiante 
PRIMARY KEY (estudiante_id)
GO

ALTER TABLE Estudiante 
ADD CONSTRAINT UN_Estudiante_Codigo 
UNIQUE (codigo_estudiante)
GO

ALTER TABLE Estudiante 
ADD CONSTRAINT UN_Estudiante_Dni 
UNIQUE (dni)
GO

ALTER TABLE Estudiante 
ADD CONSTRAINT UN_Estudiante_Correo 
UNIQUE (correo)
GO

ALTER TABLE Estudiante 
ADD CONSTRAINT CK_Estudiante_Dni 
CHECK (dni LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
GO

ALTER TABLE Estudiante 
ADD CONSTRAINT CK_Estudiante_Telefono 
CHECK (telefono LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
GO

ALTER TABLE Estudiante 
ADD CONSTRAINT CK_Estudiante_Correo
CHECK (correo LIKE '%_@__%.__%')
GO

ALTER TABLE Estudiante 
ADD CONSTRAINT DF_Estudiante_Estado 
DEFAULT 1 FOR estado
GO

ALTER TABLE Estudiante 
ADD CONSTRAINT DF_Estudiante_FechaRegistro 
DEFAULT GETDATE() FOR fecha_registro
GO

PRINT 'Constraints de Estudiante creados.'
GO

sp_helpconstraint Estudiante
GO
SELECT * FROM Estudiante
GO

-- -------------------------------------------------------------------------
-- TABLA: ProgramaEstudio
-- -------------------------------------------------------------------------

ALTER TABLE ProgramaEstudio 
ADD CONSTRAINT PK_ProgramaEstudio 
PRIMARY KEY (programa_id)
GO

ALTER TABLE ProgramaEstudio 
ADD CONSTRAINT FK_ProgramaEstudio_Idioma 
FOREIGN KEY (idioma_id) REFERENCES Idioma(idioma_id)
GO

ALTER TABLE ProgramaEstudio 
ADD CONSTRAINT DF_ProgramaEstudio_Estado 
DEFAULT 1 FOR estado
GO

PRINT 'Constraints de ProgramaEstudio creados.'
GO

sp_helpconstraint ProgramaEstudio
GO
SELECT * FROM ProgramaEstudio
GO

-- -------------------------------------------------------------------------
-- TABLA: Docente
-- -------------------------------------------------------------------------

ALTER TABLE Docente 
ADD CONSTRAINT PK_Docente 
PRIMARY KEY (docente_id)
GO

ALTER TABLE Docente 
ADD CONSTRAINT FK_Docente_Personal 
FOREIGN KEY (docente_id) 
REFERENCES Personal(personal_id)
GO

ALTER TABLE Docente 
ADD CONSTRAINT FK_Docente_Idioma 
FOREIGN KEY (idioma_id) REFERENCES Idioma(idioma_id)
GO

PRINT 'Constraints de Docente creados.'
GO

sp_helpconstraint Docente
GO
SELECT * FROM Docente
GO

-- -------------------------------------------------------------------------
-- TABLA: EmpleadoAdministrativo
-- -------------------------------------------------------------------------

ALTER TABLE EmpleadoAdministrativo 
ADD CONSTRAINT PK_EmpleadoAdministrativo 
PRIMARY KEY (empleado_id)
GO

ALTER TABLE EmpleadoAdministrativo 
ADD CONSTRAINT FK_EmpleadoAdministrativo_Personal 
FOREIGN KEY (empleado_id) REFERENCES Personal(personal_id)
GO

ALTER TABLE EmpleadoAdministrativo
ADD CONSTRAINT FK_EmpleadoAdministrativo_Cargo 
FOREIGN KEY (cargo_id) REFERENCES Cargo(cargo_id)
GO

PRINT 'Constraints de EmpleadoAdministrativo creados.'
GO

sp_helpconstraint EmpleadoAdministrativo
GO
SELECT * FROM EmpleadoAdministrativo
GO

-- -------------------------------------------------------------------------
-- TABLA: NivelAcademico
-- -------------------------------------------------------------------------

ALTER TABLE NivelAcademico 
ADD CONSTRAINT PK_NivelAcademico 
PRIMARY KEY (nivel_id)
GO

ALTER TABLE NivelAcademico
ADD CONSTRAINT FK_NivelAcademico_ProgramaEstudio 
FOREIGN KEY (programa_id) REFERENCES ProgramaEstudio(programa_id)
GO

ALTER TABLE NivelAcademico 
ADD CONSTRAINT UN_NivelAcademico_Programa_Orden 
UNIQUE (programa_id, orden_nivel)
GO

ALTER TABLE NivelAcademico
ADD CONSTRAINT CK_NivelAcademico_Horas
CHECK (horas_academicas > 0)
GO

ALTER TABLE NivelAcademico 
ADD CONSTRAINT DF_NivelAcademico_Estado 
DEFAULT 1 FOR estado
GO

PRINT 'Constraints de NivelAcademico creados.'
GO

sp_helpconstraint NivelAcademico
GO
SELECT * FROM NivelAcademico
GO

-- -------------------------------------------------------------------------
-- TABLA: CursoProgramado
-- -------------------------------------------------------------------------

ALTER TABLE CursoProgramado 
ADD CONSTRAINT PK_CursoProgramado 
PRIMARY KEY (curso_programado_id)
GO

ALTER TABLE CursoProgramado 
ADD CONSTRAINT UN_CursoProgramado_Codigo 
UNIQUE (codigo_curso)
GO

ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_NivelAcademico 
FOREIGN KEY (nivel_id) REFERENCES NivelAcademico(nivel_id)
GO

ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_PeriodoAcademico 
FOREIGN KEY (periodo_id) REFERENCES PeriodoAcademico(periodo_id)
GO

ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_Docente 
FOREIGN KEY (docente_id) REFERENCES Docente(docente_id)
GO

ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_Horario 
FOREIGN KEY (horario_id) REFERENCES Horario(horario_id)
GO

ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_Aula 
FOREIGN KEY (aula_id) REFERENCES Aula(aula_id)
GO

ALTER TABLE CursoProgramado 
ADD CONSTRAINT DF_CursoProgramado_Estado 
DEFAULT 1 FOR estado
GO

PRINT 'Constraints de CursoProgramado creados.'
GO

sp_helpconstraint CursoProgramado
GO
SELECT * FROM CursoProgramado
GO

-- -------------------------------------------------------------------------
-- TABLA: Matricula
-- -------------------------------------------------------------------------

ALTER TABLE Matricula 
ADD CONSTRAINT PK_Matricula 
PRIMARY KEY (matricula_id)
GO

ALTER TABLE Matricula 
ADD CONSTRAINT UN_Matricula_Codigo 
UNIQUE (folio_matricula)
GO

ALTER TABLE Matricula 
ADD CONSTRAINT FK_Matricula_Estudiante 
FOREIGN KEY (estudiante_id) REFERENCES Estudiante(estudiante_id)
GO

ALTER TABLE Matricula 
ADD CONSTRAINT FK_Matricula_CursoProgramado 
FOREIGN KEY (curso_programado_id) REFERENCES CursoProgramado(curso_programado_id)
GO

ALTER TABLE Matricula 
ADD CONSTRAINT DF_Matricula_Estado 
DEFAULT 1 FOR estado
GO

ALTER TABLE Matricula 
ADD CONSTRAINT DF_Matricula_Fecha 
DEFAULT GETDATE() FOR fecha_matricula
GO

PRINT 'Constraints de Matricula creados.'
GO

sp_helpconstraint Matricula
GO
SELECT * FROM Matricula
GO

-- -------------------------------------------------------------------------
-- TABLA: Certificado
-- -------------------------------------------------------------------------

ALTER TABLE Certificado
ADD CONSTRAINT PK_Certificado 
PRIMARY KEY (certificado_id)
GO

ALTER TABLE Certificado 
ADD CONSTRAINT FK_Certificado_Estudiante 
FOREIGN KEY (estudiante_id) REFERENCES Estudiante(estudiante_id)
GO

ALTER TABLE Certificado 
ADD CONSTRAINT FK_Certificado_ProgramaEstudio 
FOREIGN KEY (programa_id) REFERENCES ProgramaEstudio(programa_id)
GO

ALTER TABLE Certificado 
ADD CONSTRAINT UN_Certificado_Codigo 
UNIQUE (codigo_validacion)
GO

PRINT 'Constraints de Certificado creados.'
GO

sp_helpconstraint Certificado
GO
SELECT * FROM Certificado
GO

-- -------------------------------------------------------------------------
-- TABLA: Asistencia
-- -------------------------------------------------------------------------

ALTER TABLE Asistencia 
ADD CONSTRAINT PK_Asistencia 
PRIMARY KEY (asistencia_id)
GO

ALTER TABLE Asistencia 
ADD CONSTRAINT FK_Asistencia_Matricula 
FOREIGN KEY (matricula_id) REFERENCES Matricula(matricula_id)
GO

ALTER TABLE Asistencia 
ADD CONSTRAINT CK_Asistencia_Estado 
CHECK (estado_asistencia IN ('Presente', 'Falta', 'Tardanza', 'Justificado'))
GO

ALTER TABLE Asistencia 
ADD CONSTRAINT DF_Asistencia_Fecha 
DEFAULT GETDATE() FOR fecha_asistencia
GO

PRINT 'Constraints de Asistencia creados.'
GO

sp_helpconstraint Asistencia
GO
SELECT * FROM Asistencia
GO

-- -------------------------------------------------------------------------
-- TABLA: Pago
-- -------------------------------------------------------------------------

ALTER TABLE Pago 
ADD CONSTRAINT PK_Pago 
PRIMARY KEY (pago_id)
GO

ALTER TABLE Pago 
ADD CONSTRAINT FK_Pago_Matricula 
FOREIGN KEY (matricula_id) REFERENCES Matricula(matricula_id)
GO

ALTER TABLE Pago 
ADD CONSTRAINT FK_Pago_EmpleadoAdministrativo 
FOREIGN KEY (empleado_id) REFERENCES EmpleadoAdministrativo(empleado_id)
GO

ALTER TABLE Pago 
ADD CONSTRAINT FK_Pago_MetodoPago 
FOREIGN KEY (metodo_id) REFERENCES MetodoPago(metodo_id)
GO

ALTER TABLE Pago 
ADD CONSTRAINT CK_Pago_Monto 
CHECK (monto > 0)
GO

ALTER TABLE Pago 
ADD CONSTRAINT DF_Pago_Estado 
DEFAULT 1 FOR estado
GO

ALTER TABLE Pago 
ADD CONSTRAINT DF_Pago_Fecha 
DEFAULT GETDATE() FOR fecha_pago
GO

PRINT 'Constraints de Pago creados.'
GO

sp_helpconstraint Pago
GO
SELECT * FROM Pago
GO

-- -------------------------------------------------------------------------
-- TABLA: Comprobante
-- -------------------------------------------------------------------------

ALTER TABLE Comprobante 
ADD CONSTRAINT PK_Comprobante 
PRIMARY KEY (comprobante_id)
GO

ALTER TABLE Comprobante 
ADD CONSTRAINT FK_Comprobante_Pago 
FOREIGN KEY (pago_id) REFERENCES Pago(pago_id)
GO

ALTER TABLE Comprobante 
ADD CONSTRAINT UN_Comprobante_Serie_Numero 
UNIQUE (serie, numero)
GO

ALTER TABLE Comprobante 
ADD CONSTRAINT CK_Comprobante_Tipo 
CHECK (tipo_comprobante IN ('Boleta', 'Factura', 'Ticket'))
GO

ALTER TABLE Comprobante 
ADD CONSTRAINT DF_Comprobante_Fecha 
DEFAULT GETDATE() FOR fecha_emision
GO

PRINT 'Constraints de Comprobante creados.'
GO

sp_helpconstraint Comprobante
GO
SELECT * FROM Comprobante
GO

-- -------------------------------------------------------------------------
-- TABLA: Calificacion
-- -------------------------------------------------------------------------

ALTER TABLE Calificacion 
ADD CONSTRAINT PK_Calificacion 
PRIMARY KEY (calificacion_id)
GO

ALTER TABLE Calificacion 
ADD CONSTRAINT FK_Calificacion_Matricula 
FOREIGN KEY (matricula_id) REFERENCES Matricula(matricula_id)
GO

ALTER TABLE Calificacion 
ADD CONSTRAINT FK_Calificacion_Evaluacion 
FOREIGN KEY (evaluacion_id) REFERENCES Evaluacion(evaluacion_id)
GO

ALTER TABLE Calificacion 
ADD CONSTRAINT CK_Calificacion_Nota 
CHECK (nota >= 0 AND nota <= 20)
GO

ALTER TABLE Calificacion 
ADD CONSTRAINT DF_Calificacion_Fecha 
DEFAULT GETDATE() FOR fecha_registro
GO

PRINT 'Constraints de Calificacion creados.'
GO

sp_helpconstraint Calificacion
GO
SELECT * FROM Calificacion
GO
