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

-- Establece la Llave Primaria para identificar de manera única cada idioma registrado.
ALTER TABLE Idioma 
ADD CONSTRAINT PK_Idioma 
PRIMARY KEY (idioma_id)
GO

-- Impide la duplicidad de nombres de idiomas.
ALTER TABLE Idioma 
ADD CONSTRAINT UN_Idioma_Nombre 
UNIQUE (nombre_idioma)
GO

-- Determina que por defecto todo idioma registrado se encuentre en estado activo (1).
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

-- Establece la Llave Primaria para identificar unívocamente cada ciclo o periodo académico.
ALTER TABLE PeriodoAcademico 
ADD CONSTRAINT PK_Periodo 
PRIMARY KEY (periodo_id)
GO

-- Validación lógica temporal; la fecha de término del ciclo debe ser estrictamente posterior a la fecha de inicio.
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

-- Llave Primaria para el control de los bloques horarios disponibles del instituto.
ALTER TABLE Horario 
ADD CONSTRAINT PK_Horario 
PRIMARY KEY (horario_id)
GO

-- Validacion horaria, evita errores en el ingreso de datos asegurando que la hora de fin sea mayor a la de inicio.
ALTER TABLE Horario 
ADD CONSTRAINT CK_Horario_Horas 
CHECK (hora_fin > hora_inicio)
GO

-- Configura de forma automática el estado del bloque horario como activo (1).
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

-- Llave Primaria para la identificación única de cada salón o aula física.
ALTER TABLE Aula 
ADD CONSTRAINT PK_Aula 
PRIMARY KEY (aula_id)
GO

-- Restricción de unicidad para evitar que coexistan salones con la misma nomenclatura o nombre.
ALTER TABLE Aula 
ADD CONSTRAINT UN_Aula_Nombre 
UNIQUE (nombre_aula)
GO

-- Asegura que el aforo o capacidad física del aula corresponda lógicamente a un número entero positivo.
ALTER TABLE Aula 
ADD CONSTRAINT CK_Aula_Capacidad 
CHECK (capacidad > 0)
GO

-- Por defecto, da de alta la nueva aula en el sistema en condición activa (1).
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

-- Llave Primaria única para clasificar los distintos puestos laborales de la organización.
ALTER TABLE Cargo 
ADD CONSTRAINT PK_Cargo 
PRIMARY KEY (cargo_id)
GO

-- Mantiene la integridad impidiendo la creación redundante de un mismo puesto o cargo de trabajo.
ALTER TABLE Cargo 
ADD CONSTRAINT UN_Cargo_Nombre 
UNIQUE (nombre_cargo)
GO

-- Cumplimiento de la legislación laboral peruana; restringe el sueldo base para que sea igual o mayor al Salario Mínimo Vital
ALTER TABLE Cargo 
ADD CONSTRAINT CK_Cargo_Sueldo 
CHECK (sueldo_base >= 1130.00)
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

-- Llave Primaria para individualizar los métodos de recaudo económico aceptados.
ALTER TABLE MetodoPago 
ADD CONSTRAINT PK_Metodo 
PRIMARY KEY (metodo_id)
GO

-- Asegura que no se dupliquen las modalidades de pago registradas en el catálogo del sistema.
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

-- Llave Primaria para identificar de manera unívoca los tipos de evaluación académica.
ALTER TABLE Evaluacion 
ADD CONSTRAINT PK_Evaluacion 
PRIMARY KEY (evaluacion_id)
GO

-- Restricción única para garantizar descripciones singulares e irrepetibles de los criterios de evaluacion.
ALTER TABLE Evaluacion 
ADD CONSTRAINT UN_Evaluacion_Nombre 
UNIQUE (nombre_evaluacion)
GO

-- Control de ponderación; el porcentaje de peso asignado a una evaluación debe encontrarse dentro del rango real de 1 a 100.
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

-- Llave Primaria para el control maestro de los registros del personal de la institución.
ALTER TABLE Personal 
ADD CONSTRAINT PK_Personal 
PRIMARY KEY (personal_id)
GO

-- Mantiene la consistencia protegiendo el código autogenerado del empleado de cualquier duplicidad accidental.
ALTER TABLE Personal 
ADD CONSTRAINT UN_Personal_Codigo 
UNIQUE (codigo_empleado)
GO

-- Control de identidad; impide la inscripción de dos miembros del personal con el mismo número de documento.
ALTER TABLE Personal 
ADD CONSTRAINT UN_Personal_Dni 
UNIQUE (dni)
GO

-- Evita que se asigne o repita una misma dirección de correo electrónico institucional a diferentes empleados.
ALTER TABLE Personal 
ADD CONSTRAINT UN_Personal_Correo 
UNIQUE (correo)
GO

-- Exige rigurosamente 8 caracteres numéricos para el DNI y prohíbe de forma explícita el ingreso de datos falsos como '00000000'.
ALTER TABLE Personal 
ADD CONSTRAINT CK_Personal_Dni 
CHECK (dni LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' AND dni <> '00000000')
GO

-- Valida que la cadena de teléfono celular posea exactamente 9 dígitos numéricos (Estructura de Peru).
ALTER TABLE Personal 
ADD CONSTRAINT CK_Personal_Telefono 
CHECK (telefono LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
GO

-- Validación sintáctica estándar para garantizar que el correo cuente con una arroba (@) y extensión de dominio válida.
ALTER TABLE Personal 
ADD CONSTRAINT CK_Personal_Correo
CHECK (correo LIKE '%_@__%.__%')
GO

-- Inicializa el estado del nuevo trabajador en condición de Activo (1).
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

-- Llave Primaria que representa el identificador maestro de cada alumno inscrito.
ALTER TABLE Estudiante 
ADD CONSTRAINT PK_Estudiante 
PRIMARY KEY (estudiante_id)
GO

-- Garantiza la exclusividad sistémica del código autogenerado del estudiante a nivel de base de datos.
ALTER TABLE Estudiante 
ADD CONSTRAINT UN_Estudiante_Codigo 
UNIQUE (codigo_estudiante)
GO

-- Control de unicidad estricto; previene el registro duplicado de estudiantes mediante su documento nacional de identidad.
ALTER TABLE Estudiante 
ADD CONSTRAINT UN_Estudiante_Dni 
UNIQUE (dni)
GO

-- Asegura la integridad de las comunicaciones impidiendo correos electrónicos duplicados entre el alumnado.
ALTER TABLE Estudiante 
ADD CONSTRAINT UN_Estudiante_Correo 
UNIQUE (correo)
GO

-- Obliga al cumplimiento del formato de DNI peruano (8 números enteros) y restringe de raíz cadenas nulas simuladas con ceros ('00000000').
ALTER TABLE Estudiante 
ADD CONSTRAINT CK_Estudiante_Dni 
CHECK (dni LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' AND dni <> '00000000')
GO

-- Exige que el número telefónico del estudiante cumpla con los 9 caracteres numéricos.
ALTER TABLE Estudiante 
ADD CONSTRAINT CK_Estudiante_Telefono 
CHECK (telefono LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
GO

-- Verifica la estructura elemental del correo del alumno antes de permitir su inserción en la base de datos.
ALTER TABLE Estudiante 
ADD CONSTRAINT CK_Estudiante_Correo
CHECK (correo LIKE '%_@__%.__%')
GO

-- Asigna por defecto la condición de Activo (1) para habilitar al estudiante en los procesos académicos inmediatos.
ALTER TABLE Estudiante 
ADD CONSTRAINT DF_Estudiante_Estado 
DEFAULT 1 FOR estado
GO

-- Automatiza la auditoría temporal capturando del sistema la fecha exacta en la que se efectúa el registro del alumno.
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

-- Llave Primaria única para identificar cada programa de estudio.
ALTER TABLE ProgramaEstudio 
ADD CONSTRAINT PK_ProgramaEstudio 
PRIMARY KEY (programa_id)
GO

-- Llave Foránea; asegura la integridad referencial enlazando obligatoriamente el programa con un idioma base de la tabla Idioma.
ALTER TABLE ProgramaEstudio 
ADD CONSTRAINT FK_ProgramaEstudio_Idioma 
FOREIGN KEY (idioma_id) REFERENCES Idioma(idioma_id)
GO

-- Valor por defecto para establecer el programa de estudios como operativo o activo (1) de forma automática.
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

-- Llave Primaria que identifica el registro maestro del docente dentro de su tabla especializada.
ALTER TABLE Docente 
ADD CONSTRAINT PK_Docente 
PRIMARY KEY (docente_id)
GO

-- Mapea mediante Llave Foránea al docente con su entidad padre (Personal), heredando de forma íntegra sus datos generales.
ALTER TABLE Docente 
ADD CONSTRAINT FK_Docente_Personal 
FOREIGN KEY (docente_id) REFERENCES Personal(personal_id)
GO

-- Llave Foránea que asocia formalmente al docente con el idioma que está facultado y certificado para impartir.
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

-- Llave Primaria única para clasificar y gestionar al personal que opera en el área administrativa.
ALTER TABLE EmpleadoAdministrativo 
ADD CONSTRAINT PK_EmpleadoAdministrativo 
PRIMARY KEY (empleado_id)
GO

-- Enlace por Llave Foránea que vincula jerárquicamente al administrativo con la tabla maestra Personal.
ALTER TABLE EmpleadoAdministrativo 
ADD CONSTRAINT FK_EmpleadoAdministrativo_Personal 
FOREIGN KEY (empleado_id) REFERENCES Personal(personal_id)
GO

-- Llave Foránea que asigna de manera obligatoria las funciones y escala salarial de un Cargo vigente de la institución.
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

-- Llave Primaria para identificar las distintas fases consecutivas de enseñanza.
ALTER TABLE NivelAcademico 
ADD CONSTRAINT PK_NivelAcademico 
PRIMARY KEY (nivel_id)
GO

-- Llave Foránea que asocia un determinado nivel de aprendizaje con su respectivo Programa de Estudio global.
ALTER TABLE NivelAcademico
ADD CONSTRAINT FK_NivelAcademico_ProgramaEstudio 
FOREIGN KEY (programa_id) REFERENCES ProgramaEstudio(programa_id)
GO

-- Unicidad compuesta; restringe el sistema para evitar que dentro de un mismo programa existan niveles duplicados con igual orden cronológico.
ALTER TABLE NivelAcademico 
ADD CONSTRAINT UN_NivelAcademico_Programa_Orden 
UNIQUE (programa_id, orden_nivel)
GO

-- Asegura la consistencia del plan curricular condicionando que las horas de clase exigidas sean un valor positivo mayor a cero.
ALTER TABLE NivelAcademico
ADD CONSTRAINT CK_NivelAcademico_Horas
CHECK (horas_academicas > 0)
GO

-- Establece que todo nuevo nivel estructurado adquiera inicialmente la condición de activo (1).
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

-- Llave Primaria que controla la apertura física y cronológica de una sección de clases.
ALTER TABLE CursoProgramado 
ADD CONSTRAINT PK_CursoProgramado 
PRIMARY KEY (curso_programado_id)
GO

-- Restringe e impide duplicar los códigos únicos generados que identifican a cada sección de clases programada.
ALTER TABLE CursoProgramado 
ADD CONSTRAINT UN_CursoProgramado_Codigo 
UNIQUE (codigo_curso)
GO

-- Llave Foránea que conecta el curso dictado con los requisitos teóricos fijados en la tabla NivelAcademico.
ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_NivelAcademico 
FOREIGN KEY (nivel_id) REFERENCES NivelAcademico(nivel_id)
GO

-- Llave Foránea que encuadra el curso dentro del año lectivo y bloque cronológico de la tabla PeriodoAcademico.
ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_PeriodoAcademico 
FOREIGN KEY (periodo_id) REFERENCES PeriodoAcademico(periodo_id)
GO

-- Llave Foránea que designa legalmente al Docente encargado de dictar y evaluar las clases del curso.
ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_Docente 
FOREIGN KEY (docente_id) REFERENCES Docente(docente_id)
GO

-- Llave Foránea que bloquea la disponibilidad horaria (días y horas) para evitar cruces de clases en el sistema.
ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_Horario 
FOREIGN KEY (horario_id) REFERENCES Horario(horario_id)
GO

-- Llave Foránea que reserva el Aula física donde se llevarán a cabo las sesiones presenciales del curso.
ALTER TABLE CursoProgramado 
ADD CONSTRAINT FK_CursoProgramado_Aula 
FOREIGN KEY (aula_id) REFERENCES Aula(aula_id)
GO

-- Determina que por defecto toda programación de un curso empiece con estado disponible o activo (1).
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

-- Llave Primaria de la transacción fundamental que asocia a un alumno con sus clases correspondientes.
ALTER TABLE Matricula 
ADD CONSTRAINT PK_Matricula 
PRIMARY KEY (matricula_id)
GO

-- Control de unicidad estricto sobre el número correlativo o folio calculado de la matrícula.
ALTER TABLE Matricula 
ADD CONSTRAINT UN_Matricula_Codigo 
UNIQUE (folio_matricula)
GO

-- Llave Foránea que vincula la matrícula obligatoriamente con un alumno debidamente empadronado.
ALTER TABLE Matricula 
ADD CONSTRAINT FK_Matricula_Estudiante 
FOREIGN KEY (estudiante_id) REFERENCES Estudiante(estudiante_id)
GO

-- Llave Foránea que asigna la matrícula a un curso específico abierto en la tabla CursoProgramado.
ALTER TABLE Matricula 
ADD CONSTRAINT FK_Matricula_CursoProgramado 
FOREIGN KEY (curso_programado_id) REFERENCES CursoProgramado(curso_programado_id)
GO

-- Inicializa por defecto el estado de la reserva de matrícula en condición vigente o activa (1).
ALTER TABLE Matricula 
ADD CONSTRAINT DF_Matricula_Estado 
DEFAULT 1 FOR estado
GO

-- Estampa de forma automática el momento exacto en el que el alumno efectúa su proceso regular de matrícula.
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

-- Llave Primaria que controla los folios y registros de los diplomas otorgados por egresar satisfactoriamente.
ALTER TABLE Certificado
ADD CONSTRAINT PK_Certificado 
PRIMARY KEY (certificado_id)
GO

-- Llave Foránea que enlaza el documento probatorio con la entidad del Estudiante graduado.
ALTER TABLE Certificado 
ADD CONSTRAINT FK_Certificado_Estudiante 
FOREIGN KEY (estudiante_id) REFERENCES Estudiante(estudiante_id)
GO

-- Llave Foránea que asocia el diploma con el Programa de Estudio formal de idiomas culminado con éxito.
ALTER TABLE Certificado 
ADD CONSTRAINT FK_Certificado_ProgramaEstudio 
FOREIGN KEY (programa_id) REFERENCES ProgramaEstudio(programa_id)
GO

-- Protege la validez institucional asegurando que el código hash de validación digital para consultas web sea único.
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

-- Llave Primaria destinada al control secuencial de la asistencia diaria a clases de los alumnos.
ALTER TABLE Asistencia 
ADD CONSTRAINT PK_Asistencia 
PRIMARY KEY (asistencia_id)
GO

-- Llave Foránea que conecta indefectiblemente el registro del control diario con una Matrícula vigente.
ALTER TABLE Asistencia 
ADD CONSTRAINT FK_Asistencia_Matricula 
FOREIGN KEY (matricula_id) REFERENCES Matricula(matricula_id)
GO

-- Restringe el campo para admitir de forma exclusiva los cuatro estados autorizados por las políticas de la institución.
ALTER TABLE Asistencia 
ADD CONSTRAINT CK_Asistencia_Estado 
CHECK (estado_asistencia IN ('Presente', 'Falta', 'Tardanza', 'Justificado'))
GO

-- Captura del sistema de manera automática la fecha del día en que se toma la asistencia en las aulas.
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

-- Llave Primaria única para auditar cada abono de dinero o transacción financiera entrante.
ALTER TABLE Pago 
ADD CONSTRAINT PK_Pago 
PRIMARY KEY (pago_id)
GO

-- Llave Foránea que vincula la cobranza con la Matrícula del alumno, asegurando el sustento financiero de las clases.
ALTER TABLE Pago 
ADD CONSTRAINT FK_Pago_Matricula 
FOREIGN KEY (matricula_id) REFERENCES Matricula(matricula_id)
GO

-- Llave Foránea para auditar al Cajero o Empleado Administrativo que recaudó y procesó el dinero en ventanilla.
ALTER TABLE Pago 
ADD CONSTRAINT FK_Pago_EmpleadoAdministrativo 
FOREIGN KEY (empleado_id) REFERENCES EmpleadoAdministrativo(empleado_id)
GO

-- Llave Foránea para tipificar la vía de recaudo económico según el catálogo de la tabla MetodoPago.
ALTER TABLE Pago 
ADD CONSTRAINT FK_Pago_MetodoPago 
FOREIGN KEY (metodo_id) REFERENCES MetodoPago(metodo_id)
GO

-- Control de caja; restringe el campo para salvaguardar que los montos procesados sean cifras estrictamente positivas.
ALTER TABLE Pago 
ADD CONSTRAINT CK_Pago_Monto 
CHECK (monto > 0)
GO

-- Inicializa el pago de forma automatizada en estado de Procesado o Válido (1).
ALTER TABLE Pago 
ADD CONSTRAINT DF_Pago_Estado 
DEFAULT 1 FOR estado
GO

-- Registra automáticamente la marca temporal exacta del servidor en que se valida el pago económico.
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

-- Llave Primaria que rige el control legal y tributario de los comprobantes emitidos.
ALTER TABLE Comprobante 
ADD CONSTRAINT PK_Comprobante 
PRIMARY KEY (comprobante_id)
GO

-- Llave Foránea que asocia unívocamente el documento tributario con el Pago correspondiente que le dio origen.
ALTER TABLE Comprobante 
ADD CONSTRAINT FK_Comprobante_Pago 
FOREIGN KEY (pago_id) REFERENCES Pago(pago_id)
GO

-- Unicidad compuesta comercial; prohíbe de forma absoluta emitir dos documentos comerciales con igual serie y correlativo numérico.
ALTER TABLE Comprobante 
ADD CONSTRAINT UN_Comprobante_Serie_Numero 
UNIQUE (serie, numero)
GO

-- Regulación fiscal; limita los tipos de comprobantes admisibles en las transacciones a 'Boleta', 'Factura' o 'Ticket'.
ALTER TABLE Comprobante 
ADD CONSTRAINT CK_Comprobante_Tipo 
CHECK (tipo_comprobante IN ('Boleta', 'Factura', 'Ticket'))
GO

-- Inserta de modo automático la fecha del calendario actual en el momento preciso en el que se emite la factura o boleta.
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

-- Llave Primaria para la administración del histórico de las notas obtenidas.
ALTER TABLE Calificacion 
ADD CONSTRAINT PK_Calificacion 
PRIMARY KEY (calificacion_id)
GO

-- Llave Foránea que liga las calificaciones asignadas con el alumno regular matriculado en el curso correspondiente.
ALTER TABLE Calificacion 
ADD CONSTRAINT FK_Calificacion_Matricula 
FOREIGN KEY (matricula_id) REFERENCES Matricula(matricula_id)
GO

-- Llave Foránea que encuadra la nota con el criterio de la tabla Evaluacion.
ALTER TABLE Calificacion 
ADD CONSTRAINT FK_Calificacion_Evaluacion 
FOREIGN KEY (evaluacion_id) REFERENCES Evaluacion(evaluacion_id)
GO

-- Aplica de forma estricta los parámetros del Sistema Vigesimal de Educación Peruana, forzando a que la nota se ubique entre 0.00 y 20.00.
ALTER TABLE Calificacion 
ADD CONSTRAINT CK_Calificacion_Nota 
CHECK (nota >= 0 AND nota <= 20)
GO

-- Automatiza la auditoría académica del docente guardando la fecha del sistema en el momento en que se registra la nota.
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

-- =========================================================================
-- INSERCCION DE DATOS A LAS TABLAS
-- =========================================================================

-- =========================================================================
-- 1. TABLA: IDIOMA
-- =========================================================================
SET IDENTITY_INSERT Idioma ON
INSERT INTO Idioma (idioma_id, nombre_idioma, estado) VALUES 
(1, 'Inglés', 1), 
(2, 'Portugués', 1), 
(3, 'Francés', 1), 
(4, 'Italiano', 1), 
(5, 'Alemán', 1),
(6, 'Chino Mandarín', 1),
(7, 'Japonés', 1),
(8, 'Coreano', 1),
(9, 'Ruso', 1),
(10, 'Quechua', 1)
SET IDENTITY_INSERT Idioma OFF
GO

SELECT * FROM Idioma
GO

-- =========================================================================
-- 2. TABLA: PERIODO ACADÉMICO
-- =========================================================================
SET IDENTITY_INSERT PeriodoAcademico ON
INSERT INTO PeriodoAcademico (periodo_id, nombre_periodo, fecha_inicio, fecha_final) VALUES 
(1, 'Ciclo 2026-01', '2026-01-05', '2026-02-28'),
(2, 'Ciclo 2026-02', '2026-03-02', '2026-04-30'),
(3, 'Ciclo 2026-03', '2026-05-04', '2026-06-30'),
(4, 'Ciclo 2026-04', '2026-07-06', '2026-08-31'),
(5, 'Ciclo 2026-05', '2026-09-01', '2026-10-31'),
(6, 'Ciclo 2026-06', '2026-11-02', '2026-12-23'),
(7, 'Verano Intensivo 2027', '2027-01-04', '2027-02-25'),
(8, 'Ciclo Regular 2027-I', '2027-03-01', '2027-07-15'),
(9, 'Ciclo Regular 2027-II', '2027-08-16', '2027-12-15'),
(10, 'Especial Sabatino 2028', '2028-01-08', '2028-06-24')
SET IDENTITY_INSERT PeriodoAcademico OFF
GO

SELECT * FROM PeriodoAcademico
GO

-- =========================================================================
-- 3. TABLA: HORARIO
-- =========================================================================
SET IDENTITY_INSERT Horario ON
INSERT INTO Horario (horario_id, descripcion_dias, hora_inicio, hora_fin, estado) VALUES 
(1, 'Lunes a Viernes (Mañana I)', '07:00:00', '09:00:00', 1),
(2, 'Lunes a Viernes (Mañana II)', '09:15:00', '11:15:00', 1),
(3, 'Lunes a Viernes (Tarde I)', '14:00:00', '16:00:00', 1),
(4, 'Lunes a Viernes (Tarde II)', '16:15:00', '18:15:00', 1),
(5, 'Lunes a Viernes (Noche I)', '19:00:00', '21:00:00', 1),
(6, 'Lunes a Viernes (Noche II)', '21:15:00', '23:15:00', 1),
(7, 'Sábados (Intensivo Mañana)', '08:00:00', '13:00:00', 1),
(8, 'Sábados (Intensivo Tarde)', '14:00:00', '19:00:00', 1),
(9, 'Domingos (Súper Intensivo)', '08:00:00', '14:00:00', 1),
(10, 'Interdiario Lu-Mi-Vi (Noche)', '20:00:00', '22:00:00', 1)
SET IDENTITY_INSERT Horario OFF
GO

SELECT * FROM Horario
GO

-- =========================================================================
-- 4. TABLA: AULA
-- =========================================================================
SET IDENTITY_INSERT Aula ON
INSERT INTO Aula (aula_id, nombre_aula, capacidad, estado) VALUES 
(1, 'Aula 101 - Multimedia A', 25, 1),
(2, 'Aula 102 - Regular B', 30, 1),
(3, 'Aula 201 - Laboratorio Inf', 20, 1),
(4, 'Aula 202 - Audiovisuales', 25, 1),
(5, 'Aula 301 - Pabellón Norte', 35, 1),
(6, 'Aula 302 - Pabellón Sur', 35, 1),
(7, 'Aula Virtual Principal A', 100, 1),
(8, 'Aula Virtual Avanzada B', 100, 1),
(9, 'Auditorio Magno', 150, 1),
(10, 'Sala de Conversación', 15, 1)
SET IDENTITY_INSERT Aula OFF
GO

SELECT * FROM Aula
GO

-- =========================================================================
-- 5. TABLA: CARGO
-- =========================================================================
SET IDENTITY_INSERT Cargo ON
INSERT INTO Cargo (cargo_id, nombre_cargo, sueldo_base) VALUES 
(1, 'Asistente Administrativo', 1200.00),
(2, 'Coordinador Académico', 2600.00),
(3, 'Director General', 4500.00),
(4, 'Secretaria Ejecutiva', 1500.00),
(5, 'Asesor de Matrículas', 1350.00),  
(6, 'Soporte Técnico TI', 1800.00),
(7, 'Contador General', 3200.00),
(8, 'Auxiliar de Limpieza', 1200.00),  
(9, 'Encargado de Biblioteca', 1300.00),
(10, 'Jefe de Recursos Humanos', 3500.00)
SET IDENTITY_INSERT Cargo OFF
GO

SELECT * FROM Cargo
GO

-- =========================================================================
-- 6. TABLA: MÉTODO DE PAGO
-- =========================================================================
SET IDENTITY_INSERT MetodoPago ON
INSERT INTO MetodoPago (metodo_id, nombre_metodo) VALUES 
(1, 'Efectivo CC'), 
(2, 'Tarjeta de Crédito Visa'), 
(3, 'Tarjeta de Débito MasterCard'), 
(4, 'Transferencia BCP'),
(5, 'Transferencia BBVA'),
(6, 'Transferencia Interbank'),
(7, 'Billetera Digital Yape'),
(8, 'Billetera Digital Plin'),
(9, 'PagoEfectivo CIP'),
(10, 'PayPal International')
SET IDENTITY_INSERT MetodoPago OFF
GO

SELECT * FROM MetodoPago
GO

-- =========================================================================
-- 7. TABLA: EVALUACIÓN
-- =========================================================================
SET IDENTITY_INSERT Evaluacion ON
INSERT INTO Evaluacion (evaluacion_id, nombre_evaluacion, porcentaje) VALUES 
(1, 'Examen Parcial Escrito', 25), 
(2, 'Examen Final Escrito', 35), 
(3, 'Práctica Calificada 1', 10),
(4, 'Práctica Calificada 2', 10),
(5, 'Evaluación Oral Continua', 10),
(6, 'Proyecto de Exposición', 10),
(7, 'Asistencia y Participación', 5),
(8, 'Laboratorio de Escucha (Listening)', 15),
(9, 'Ensayo de Redacción (Writing)', 15),
(10, 'Examen de Subsanación', 100)
SET IDENTITY_INSERT Evaluacion OFF
GO

SELECT * FROM Evaluacion
GO

-- =========================================================================
-- 8. TABLA: PERSONAL
-- =========================================================================
SET IDENTITY_INSERT Personal ON
INSERT INTO Personal (personal_id, nombres, apellidos, dni, telefono, correo, fecha_contratacion, estado) VALUES 
(1, 'Carlos Alberto', 'Gómez Mendoza', '60000001', '980000001', 'carlos.gomez@idiomas.edu.pe', '2024-01-15', 1),
(2, 'Ana María', 'Flores Rosas', '60000002', '980000002', 'ana.flores@idiomas.edu.pe', '2024-02-10', 1),
(3, 'Juan Carlos', 'Ramos Castillo', '60000003', '980000003', 'juan.ramos@idiomas.edu.pe', '2024-03-01', 1),
(4, 'María Elena', 'Quispe Huamán', '60000004', '980000004', 'maria.quispe@idiomas.edu.pe', '2023-05-20', 1),
(5, 'Luis Fernando', 'Vegas Ortiz', '60000005', '980000005', 'luis.vegas@idiomas.edu.pe', '2024-06-11', 1),
(6, 'Laura Sofía', 'Paredes Solís', '60000006', '980000006', 'laura.paredes@idiomas.edu.pe', '2025-01-08', 1),
(7, 'Jorge Luis', 'Díaz Tello', '60000007', '980000007', 'jorge.diaz@idiomas.edu.pe', '2023-08-15', 1),
(8, 'Patricia Noemí', 'Luna Villanueva', '60000008', '980000008', 'patricia.luna@idiomas.edu.pe', '2024-09-01', 1),
(9, 'Ricardo Javier', 'Soto Espinoza', '60000009', '980000009', 'ricardo.soto@idiomas.edu.pe', '2022-11-30', 1),
(10, 'Elena Beatriz', 'Chávez Ruiz', '60000010', '980000010', 'elena.chavez@idiomas.edu.pe', '2024-10-05', 1),
(11, 'Miguel Ángel', 'Benites Rojas', '60000011', '980000011', 'miguel.benites@idiomas.edu.pe', '2025-02-01', 1),
(12, 'Diana Carolina', 'Torres Vega', '60000012', '980000012', 'diana.torres@idiomas.edu.pe', '2023-04-18', 1);
SET IDENTITY_INSERT Personal OFF
GO

SELECT * FROM Personal
GO

-- =========================================================================
-- 9. TABLAS SUBTIPOS: DOCENTE Y EMPLEADO ADMINISTRATIVO
-- =========================================================================
-- (Estas tablas heredan el ID de Personal, por ende no llevan IDENTITY_INSERT propio)
INSERT INTO Docente (docente_id, idioma_id) VALUES 
(1, 1), -- Carlos es docente de Inglés
(2, 2), -- Ana es docente de Portugués
(3, 3), -- Juan es docente de Francés
(4, 4), -- María es docente de Italiano
(5, 5), -- Luis es docente de Alemán
(6, 6)  -- Laura es docente de Chino Mandarín
GO

SELECT * FROM Docente
GO

INSERT INTO EmpleadoAdministrativo (empleado_id, cargo_id) VALUES 
(7, 1),  -- Jorge es Asistente Administrativo
(8, 2),  -- Patricia es Coordinadora Académica
(9, 3),  -- Ricardo es Director General
(10, 4), -- Elena es Secretaria Ejecutiva
(11, 5), -- Miguel es Asesor de Matrículas
(12, 6)  -- Diana es Soporte Técnico TI
GO

SELECT * FROM EmpleadoAdministrativo
GO

-- =========================================================================
-- 10. TABLA: ESTUDIANTE
-- =========================================================================
SET IDENTITY_INSERT Estudiante ON
INSERT INTO Estudiante (estudiante_id, nombres, apellidos, dni, telefono, telefono_emergencia, correo, fecha_nacimiento, fecha_registro, estado) VALUES 
(1, 'Diego Armando', 'Maradona Paz', '70000001', '900000001', '999888771', 'diego.maradona@idiomas.edu.pe', '1998-03-12', '2023-01-15', 1),
(2, 'Christian Cueva', 'Bravo Solano', '70000002', '900000002', '999888772', 'christian.cueva@idiomas.edu.pe', '2004-07-22', '2024-03-10', 1),
(3, 'Paolo Guerrero', 'Gonzales Lima', '70000003', '900000003', '999888773', 'paolo.guerrero@idiomas.edu.pe', '1992-01-15', '2023-06-20', 0),
(4, 'Gianluca', 'Lapadula Vargas', '70000004', '900000004', '999888774', 'gianluca.lapa@idiomas.edu.pe', '1995-11-30', '2024-01-08', 1),
(5, 'Renato Fabrizio', 'Tapia Cortéz', '70000005', '900000005', '999888775', 'renato.tapia@idiomas.edu.pe', '2001-05-18', '2024-05-14', 1),
(6, 'Edison Michael', 'Flores Peralta', '70000006', '900000006', '999888776', 'edison.flores@idiomas.edu.pe', '2006-08-09', '2025-01-05', 1),
(7, 'Luis Advíncula', 'Castrillón Paz', '70000007', '900000007', '999888777', 'luis.advincula@idiomas.edu.pe', '1997-02-14', '2023-08-22', 1),
(8, 'Pedro David', 'Gallese Quiroz', '70000008', '900000008', '999888778', 'pedro.gallese@idiomas.edu.pe', '1999-10-04', '2024-02-01', 1),
(9, 'André Martín', 'Carrillo Díaz', '70000009', '900000009', '999888779', 'andre.carrillo@idiomas.edu.pe', '2003-12-25', '2024-09-12', 1),
(10, 'Yoshimar', 'Yotún Flores', '70000010', '900000010', '999888780', 'yoshimar.yotun@idiomas.edu.pe', '1994-04-03', '2023-11-18', 1),
(11, 'Alexander', 'Callens Asín', '70000011', '900000011', '999888781', 'alex.callens@idiomas.edu.pe', '2000-06-20', '2024-11-02', 0),
(12, 'Carlos Alberto', 'Zambrano Ochandarte', '70000012', '900000012', '999888782', 'carlos.zambrano@idiomas.edu.pe', '1996-09-14', '2023-04-30', 1),
(13, 'Bryan Jhamir', 'Reyna Casaverde', '70000013', '900000013', '999888783', 'bryan.reyna@idiomas.edu.pe', '2005-05-11', '2025-02-10', 1),
(14, 'Piero Aldair', 'Quispe Córdova', '70000014', '900000014', '999888784', 'piero.quispe@idiomas.edu.pe', '2004-08-19', '2025-01-20', 1),
(15, 'Oliver', 'Sonne Christensen', '70000015', '900000015', '999888785', 'oliver.sonne@idiomas.edu.pe', '2002-11-10', '2024-06-05', 1)
SET IDENTITY_INSERT Estudiante OFF
GO

SELECT * FROM Estudiante
GO

-- =========================================================================
-- 11. TABLA: PROGRAMA DE ESTUDIO
-- =========================================================================
SET IDENTITY_INSERT ProgramaEstudio ON
INSERT INTO ProgramaEstudio (programa_id, idioma_id, nombre_programa, estado) VALUES 
(1, 1, 'Inglés Regular', 1),
(2, 1, 'Inglés Intensivo', 1),
(3, 2, 'Portugués Regular', 1),
(4, 3, 'Francés Regular', 1),
(5, 4, 'Italiano Regular', 1),
(6, 5, 'Alemán Regular', 1),
(7, 6, 'Chino Mandarín Regular', 1),
(8, 7, 'Japonés Regular', 1),
(9, 8, 'Coreano Regular', 1),
(10, 10, 'Quechua Regular', 1)
SET IDENTITY_INSERT ProgramaEstudio OFF
GO

SELECT * FROM ProgramaEstudio
GO

-- =========================================================================
-- 12. TABLA: NIVEL ACADÉMICO
-- =========================================================================
SET IDENTITY_INSERT NivelAcademico ON
INSERT INTO NivelAcademico (nivel_id, programa_id, nombre_nivel, orden_nivel, horas_academicas, estado) VALUES 
(1, 1, 'Inglés Básico 1', '01', 40, 1),
(2, 1, 'Inglés Básico 2', '02', 40, 1),
(3, 1, 'Inglés Intermedio 1', '03', 50, 1),
(4, 1, 'Inglés Avanzado 1', '04', 60, 1),
(5, 2, 'Inglés Intensivo Básico', '01', 80, 1),
(6, 2, 'Inglés Intensivo Intermedio', '02', 90, 1),
(7, 3, 'Portugués Básico 1', '01', 30, 1),
(8, 3, 'Portugués Intermedio 1', '02', 45, 1),
(9, 4, 'Francés Básico 1', '01', 35, 1),
(10, 5, 'Italiano Básico 1', '01', 30, 1),
(11, 6, 'Alemán Básico 1', '01', 40, 1),
(12, 7, 'Chino Básico 1', '01', 50, 1)
SET IDENTITY_INSERT NivelAcademico OFF
GO

SELECT * FROM NivelAcademico
GO

-- =========================================================================
-- 13. TABLA: CURSO PROGRAMADO
-- =========================================================================
SET IDENTITY_INSERT CursoProgramado ON
INSERT INTO CursoProgramado (curso_programado_id, nivel_id, periodo_id, docente_id, horario_id, aula_id, capacidad, fecha_inicio, fecha_fin, estado) VALUES 
(1, 1, 1, 1, 1, 1, 25, '2026-01-05', '2026-02-28', 1),
(2, 2, 1, 1, 2, 2, 30, '2026-01-05', '2026-02-28', 1),
(3, 5, 1, 1, 7, 7, 100, '2026-01-05', '2026-02-28', 1),
(4, 7, 1, 2, 3, 3, 20, '2026-01-05', '2026-02-28', 1),
(5, 9, 1, 3, 4, 4, 25, '2026-01-05', '2026-02-28', 1),
(6, 10, 1, 4, 5, 5, 35, '2026-01-05', '2026-02-28', 1),
(7, 11, 1, 5, 6, 6, 35, '2026-01-05', '2026-02-28', 1),
(8, 12, 1, 6, 8, 8, 100, '2026-01-05', '2026-02-28', 1),
(9, 3, 2, 1, 1, 1, 25, '2026-03-02', '2026-04-30', 1),
(10, 8, 2, 2, 3, 3, 20, '2026-03-02', '2026-04-30', 1)
SET IDENTITY_INSERT CursoProgramado OFF
GO

SELECT * FROM CursoProgramado
GO

-- =========================================================================
-- 14. TABLA: MATRÍCULA
-- =========================================================================
SET IDENTITY_INSERT Matricula ON
INSERT INTO Matricula (matricula_id, estudiante_id, curso_programado_id, fecha_matricula, estado) VALUES 
(1, 1, 1, '2026-01-02', 1),
(2, 2, 1, '2026-01-02', 1),
(3, 3, 1, '2026-01-03', 0), -- Matrícula Inactiva/Retirada
(4, 4, 2, '2026-01-03', 1),
(5, 5, 2, '2026-01-03', 1),
(6, 6, 3, '2026-01-04', 1),
(7, 7, 4, '2026-01-04', 1),
(8, 8, 4, '2026-01-04', 1),
(9, 9, 5, '2026-01-04', 1),
(10, 10, 6, '2026-01-04', 1),
(11, 11, 7, '2026-01-04', 0), -- Matrícula Inactiva/Retirada
(12, 12, 8, '2026-01-04', 1),
(13, 13, 9, '2026-02-27', 1),
(14, 14, 9, '2026-02-27', 1),
(15, 15, 10, '2026-02-28', 1)
SET IDENTITY_INSERT Matricula OFF
GO

SELECT * FROM Matricula
GO

-- =========================================================================
-- 15. TABLA: CERTIFICADO
-- =========================================================================
SET IDENTITY_INSERT Certificado ON
INSERT INTO Certificado (certificado_id, estudiante_id, programa_id, fecha_emision, codigo_validacion) VALUES 
(1, 1, 1, '2025-06-15', 'CERT-2025-ENG-001'),
(2, 2, 1, '2025-11-20', 'CERT-2025-ENG-002'),
(3, 7, 3, '2026-01-10', 'CERT-2026-POR-001'),
(4, 9, 4, '2026-03-01', 'CERT-2026-FRA-001'),
(5, 10, 5, '2026-05-18', 'CERT-2026-ITA-001')
SET IDENTITY_INSERT Certificado OFF
GO

SELECT * FROM Certificado
GO


-- =========================================================================
-- 16. TABLA: ASISTENCIA
-- =========================================================================
SET IDENTITY_INSERT Asistencia ON
INSERT INTO Asistencia (asistencia_id, matricula_id, fecha_asistencia, estado_asistencia, observacion) VALUES 
(1, 1, '2026-01-05', 'Presente', 'Asistencia a tiempo'),
(2, 1, '2026-01-07', 'Presente', 'Asistencia a tiempo'),
(3, 1, '2026-01-09', 'Presente', 'Asistencia a tiempo'),
(4, 1, '2026-01-12', 'Presente', 'Asistencia a tiempo'),
(5, 2, '2026-01-05', 'Presente', 'Asistencia a tiempo'),
(6, 2, '2026-01-07', 'Tardanza', 'Ingreso 10 min tarde'),
(7, 2, '2026-01-09', 'Presente', 'Asistencia a tiempo'),
(8, 2, '2026-01-12', 'Presente', 'Asistencia a tiempo'),
(9, 3, '2026-01-05', 'Falta', 'Inasistencia sin justificar'),
(10, 3, '2026-01-07', 'Justificado', 'Médico por resfrío'),
(11, 3, '2026-01-09', 'Falta', 'Inasistencia sin justificar'),
(12, 3, '2026-01-12', 'Falta', 'Inasistencia sin justificar'),
(13, 4, '2026-01-05', 'Presente', 'Asistencia a tiempo'),
(14, 4, '2026-01-07', 'Presente', 'Asistencia a tiempo'),
(15, 4, '2026-01-09', 'Tardanza', 'Ingreso 5 min tarde'),
(16, 4, '2026-01-12', 'Presente', 'Asistencia a tiempo'),
(17, 5, '2026-01-05', 'Falta', 'Sin justificativo'),
(18, 5, '2026-01-07', 'Falta', 'Sin justificativo'),
(19, 5, '2026-01-09', 'Presente', 'Asistencia a tiempo'),
(20, 5, '2026-01-12', 'Justificado', 'Cita odontológica')
SET IDENTITY_INSERT Asistencia OFF
GO

SELECT * FROM Asistencia
GO

-- =========================================================================
-- 17. TABLA: PAGO
-- =========================================================================
SET IDENTITY_INSERT Pago ON
INSERT INTO Pago (pago_id, matricula_id, empleado_id, metodo_id, fecha_pago, monto, estado) VALUES 
(1, 1, 11, 1, '2026-01-02', 250.00, 1),
(2, 2, 11, 4, '2026-01-02', 250.00, 1),
(3, 3, 11, 7, '2026-01-03', 250.00, 1),
(4, 4, 11, 2, '2026-01-03', 250.00, 1),
(5, 5, 11, 3, '2026-01-03', 250.00, 1),
(6, 6, 11, 8, '2026-01-04', 380.00, 1),
(7, 7, 7, 1, '2026-01-04', 220.00, 1),
(8, 8, 7, 5, '2026-01-04', 220.00, 1),
(9, 9, 7, 6, '2026-01-04', 230.00, 1),
(10, 10, 7, 7, '2026-01-04', 230.00, 1),
(11, 11, 11, 4, '2026-01-04', 240.00, 1),
(12, 12, 11, 9, '2026-01-04', 260.00, 1),
(13, 13, 11, 2, '2026-02-27', 250.00, 1),
(14, 14, 11, 7, '2026-02-27', 250.00, 1),
(15, 15, 11, 8, '2026-02-28', 220.00, 1)
SET IDENTITY_INSERT Pago OFF
GO

SELECT * FROM Pago
GO

-- =========================================================================
-- 18. TABLA: COMPROBANTE
-- =========================================================================
SET IDENTITY_INSERT Comprobante ON
INSERT INTO Comprobante (comprobante_id, pago_id, tipo_comprobante, serie, numero, fecha_emision) VALUES 
(1, 1, 'Boleta', 'B001', '00000001', '2026-01-02'),
(2, 2, 'Boleta', 'B001', '00000002', '2026-01-02'),
(3, 3, 'Boleta', 'B001', '00000003', '2026-01-03'),
(4, 4, 'Factura', 'F001', '00000001', '2026-01-03'),
(5, 5, 'Boleta', 'B001', '00000004', '2026-01-03'),
(6, 6, 'Boleta', 'B001', '00000005', '2026-01-04'),
(7, 7, 'Boleta', 'B001', '00000006', '2026-01-04'),
(8, 8, 'Factura', 'F001', '00000002', '2026-01-04'),
(9, 9, 'Boleta', 'B001', '00000007', '2026-01-04'),
(10, 10, 'Ticket', 'T001', '00000001', '2026-01-04'),
(11, 11, 'Boleta', 'B001', '00000008', '2026-01-04'),
(12, 12, 'Boleta', 'B001', '00000009', '2026-01-04'),
(13, 13, 'Boleta', 'B001', '00000010', '2026-02-27'),
(14, 14, 'Factura', 'F001', '00000003', '2026-02-27'),
(15, 15, 'Boleta', 'B001', '00000011', '2026-02-28')
SET IDENTITY_INSERT Comprobante OFF
GO

SELECT * FROM Comprobante
GO

-- =========================================================================
-- 19. TABLA: CALIFICACIÓN
-- =========================================================================
SET IDENTITY_INSERT Calificacion ON
INSERT INTO Calificacion (calificacion_id, matricula_id, evaluacion_id, nota, fecha_registro) VALUES 
(1, 1, 1, 16.50, '2026-01-25'),
(2, 1, 3, 17.00, '2026-01-15'),
(3, 1, 2, 18.00, '2026-02-25'),
(4, 2, 1, 14.00, '2026-01-25'),
(5, 2, 3, 13.50, '2026-01-15'),
(6, 2, 2, 15.00, '2026-02-25'),
(7, 3, 1, 11.00, '2026-01-25'),
(8, 3, 2, 08.50, '2026-02-25'),
(9, 4, 1, 19.00, '2026-01-25'),
(10, 4, 2, 20.00, '2026-02-25'),
(11, 5, 1, 15.00, '2026-01-25'),
(12, 5, 2, 16.00, '2026-02-25'),
(13, 6, 1, 17.50, '2026-01-25'),
(14, 7, 1, 18.00, '2026-01-25'),
(15, 8, 1, 14.50, '2026-01-25')
SET IDENTITY_INSERT Calificacion OFF
GO

SELECT * FROM Calificacion
GO


-- =========================================================================
-- CONSULTAS DE EVALUACIÓN ACADÉMICA Y REPORTES INSTITUCIONALES
-- =========================================================================

-- -------------------------------------------------------------------------
-- CONSULTA 1: Análisis Matemático y Estadístico de Calificaciones
-- Demuestra: WHERE, BETWEEN, AND, IN, ORDER BY, ROUND, CEILING, FLOOR, ABS, POWER, SQRT, SIGN
-- Descripción: Evalúa el desempeño académico mostrando notas reales, redondeos,
-- límites (techo y piso), la diferencia absoluta a la nota aprobatoria (11.00),
-- el signo de aprobación, potencia y raíz cuadrada del puntaje.
-- -------------------------------------------------------------------------
SELECT 
    calificacion_id,
    matricula_id,
    nota AS nota_original,
    ROUND(nota, 0) AS nota_redondeada,
    CEILING(nota) AS nota_techo,
    FLOOR(nota) AS nota_piso,
    ABS(nota - 11.00) AS diferencia_para_aprobar,
    SIGN(nota - 11.00) AS signo_aprobacion, -- 1 si aprobó (>11), 0 si es 11, -1 si desaprobó (<11)
    ROUND(POWER(nota, 2), 2) AS nota_al_cuadrado,
    ROUND(SQRT(nota), 2) AS raiz_cuadrada_nota
FROM Calificacion
WHERE nota BETWEEN 5.00 AND 20.00
  AND evaluacion_id IN (1, 2, 3)
ORDER BY nota DESC;
GO

-- -------------------------------------------------------------------------
-- CONSULTA 2: Normalización, Limpieza y Formateo Avanzado de Datos del Personal
-- Demuestra: WHERE, OR, LIKE (Wildcards), UPPER, LOWER, LTRIM, RTRIM, TRIM, LEN, LEFT, RIGHT, SUBSTRING, REPLACE, SPACE
-- Descripción: Limpia espacios sobrantes, transforma nombres a mayúsculas/minúsculas,
-- genera iniciales formateadas con espacios, extrae el dominio del correo institucional
-- y reemplaza el dominio en una migración hipotética.
-- -------------------------------------------------------------------------
SELECT 
    personal_id,
    TRIM(UPPER(nombres)) AS nombres_mayusculas,
    LOWER(LTRIM(RTRIM(apellidos))) AS apellidos_minusculas,
    LEFT(TRIM(nombres), 1) + '.' + SPACE(1) + LEFT(TRIM(apellidos), 1) + '.' AS iniciales_formateadas,
    correo AS correo_original,
    LEN(correo) AS longitud_correo,
    RIGHT(correo, 14) AS dominio_correo,
    SUBSTRING(correo, 1, CHARINDEX('@', correo) - 1) AS usuario_correo,
    REPLACE(correo, '@idiomas.edu.pe', '@instituto.edu.pe') AS correo_nuevo_dominio
FROM Personal
WHERE nombres LIKE '[A-M]%' 
   OR apellidos LIKE '%Gómez%'
ORDER BY apellidos ASC;
GO

-- -------------------------------------------------------------------------
-- CONSULTA 3: Encriptación, Enmascaramiento y Conversiones de Datos (Seguridad y Auditoría)
-- Demuestra: CHARINDEX, STUFF, REVERSE, REPLICATE, ASCII, CHAR, CAST, CONVERT
-- Descripción: Genera un reporte de seguridad de estudiantes enmascarando dígitos del DNI,
-- invirtiendo cadenas, obteniendo códigos ASCII de iniciales y convirtiendo fechas
-- y números explícitamente mediante CAST y CONVERT en formato peruano (103: dd/mm/yyyy).
-- -------------------------------------------------------------------------
SELECT 
    estudiante_id,
    nombres,
    dni AS dni_real,
    STUFF(dni, 3, 4, REPLICATE('*', 4)) AS dni_enmascarado,
    REVERSE(nombres) AS nombres_invertidos,
    ASCII(LEFT(nombres, 1)) AS codigo_ascii_inicial,
    CHAR(ASCII(LEFT(nombres, 1))) AS letra_recuperada_ascii,
    CAST(fecha_nacimiento AS VARCHAR(20)) AS fecha_nac_cast,
    CONVERT(VARCHAR(10), fecha_registro, 103) AS fecha_registro_peru -- Formato dd/mm/yyyy
FROM Estudiante
WHERE CHARINDEX('a', nombres) > 0;
GO

-- -------------------------------------------------------------------------
-- CONSULTA 4: Ranking de Capacidad de Cursos Abiertos con Manejo de Empates
-- Demuestra: TOP WITH TIES, DISTINCT, ORDER BY
-- Descripción: Obtiene los cursos programados de mayor aforo/capacidad. 
-- La cláusula WITH TIES asegura incluir todos los cursos que compartan la misma 
-- capacidad límite en el último lugar del ranking.
-- -------------------------------------------------------------------------
SELECT TOP (3) WITH TIES
    c.curso_programado_id,
    c.codigo_curso,
    c.nivel_id,
    c.capacidad,
    c.fecha_inicio,
    c.fecha_fin
FROM CursoProgramado c
ORDER BY c.capacidad DESC;
GO

-- -------------------------------------------------------------------------
-- CONSULTA 5: Clasificación Comercial y Financiera de Cobranzas mediante Lógica Condicional
-- Demuestra: IIF, CASE (Simple y de Búsqueda), IN, CONVERT, CAST
-- Descripción: Evalúa los pagos realizados categorizando el monto mediante IIF
-- y traduciendo la modalidad de recaudo mediante CASE (Búsqueda / Simple).
-- -------------------------------------------------------------------------
SELECT 
    pago_id,
    matricula_id,
    monto,
    CONVERT(VARCHAR(20), monto) + ' PEN' AS monto_texto_convert,
    CAST(fecha_pago AS VARCHAR(10)) AS fecha_pago_cast,
    IIF(monto >= 250.00, 'Monto Alto / Completo', 'Monto Regular / Fraccionado') AS clasificacion_monto_iif,
    CASE metodo_id
        WHEN 1 THEN 'Pago Presencial (Efectivo)'
        WHEN 2 THEN 'Tarjeta de Crédito'
        WHEN 3 THEN 'Tarjeta de Débito'
        WHEN 7 THEN 'Billetera Móvil (Yape)'
        WHEN 8 THEN 'Billetera Móvil (Plin)'
        ELSE 'Transferencia Bancaria / Otros'
    END AS canal_pago_case
FROM Pago
WHERE metodo_id IN (1, 2, 3, 4, 7, 8)
ORDER BY monto DESC;
GO

-- -------------------------------------------------------------------------
-- CONSULTA 6: Indicadores de Recaudación Financiera (KPIs) Agrupados por Método de Pago
-- Demuestra: COUNT(*), COUNT(exp), SUM, AVG, MAX, MIN, GROUP BY, HAVING, ROUND
-- Descripción: Agrupa los pagos registrados por método de pago, calculando la cantidad 
-- total de filas con COUNT(*), pagos válidos con COUNT(pago_id), suma total acumulada,
-- promedio redondeado, pago máximo y mínimo. Filtra grupos con HAVING si la suma es >= S/ 400.
-- -------------------------------------------------------------------------
SELECT 
    p.metodo_id,
    m.nombre_metodo,
    COUNT(*) AS total_filas_count_all,
    COUNT(p.pago_id) AS total_pagos_count_col,
    SUM(p.monto) AS recaudacion_total_sum,
    ROUND(AVG(p.monto), 2) AS promedio_pago_avg,
    MAX(p.monto) AS pago_maximo_max,
    MIN(p.monto) AS pago_minimo_min
FROM Pago p
INNER JOIN MetodoPago m ON p.metodo_id = m.metodo_id
GROUP BY p.metodo_id, m.nombre_metodo
HAVING SUM(p.monto) >= 400.00
ORDER BY recaudacion_total_sum DESC;
GO

-- -------------------------------------------------------------------------
-- CONSULTA 7: Consolidado de Demanda Académica por Nivel e Inscripciones Únicas
-- Demuestra: COUNT(*), COUNT(DISTINCT col), GROUP BY, HAVING, ORDER BY
-- Descripción: Analiza la matrícula agrupando por nivel académico, contando
-- el total de inscripciones y la cantidad de estudiantes únicos (COUNT DISTINCT).
-- -------------------------------------------------------------------------
SELECT 
    n.nombre_nivel,
    COUNT(*) AS total_matriculas_count,
    COUNT(DISTINCT m.estudiante_id) AS estudiantes_unicos_distinct
FROM Matricula m
INNER JOIN CursoProgramado c ON m.curso_programado_id = c.curso_programado_id
INNER JOIN NivelAcademico n ON c.nivel_id = n.nivel_id
GROUP BY n.nombre_nivel
HAVING COUNT(*) >= 1
ORDER BY total_matriculas_count DESC;
GO

-- -------------------------------------------------------------------------
-- CONSULTA 8: Simulación de Asignación Aleatoria de Tickets para Becas de Estudio
-- Demuestra: RAND, FLOOR, ABS, CONVERT, UPPER
-- Descripción: Utiliza la función RAND() combinada con CHECKSUM y NEWID() para 
-- generar un ticket de sorteo aleatorio entre 1000 y 9999 para cada estudiante.
-- -------------------------------------------------------------------------
SELECT 
    estudiante_id,
    UPPER(nombres + ' ' + apellidos) AS estudiante_completo,
    codigo_estudiante,
    ABS(FLOOR(RAND(CHECKSUM(NEWID())) * 9000 + 1000)) AS ticket_sorteo_aleatorio
FROM Estudiante
ORDER BY ticket_sorteo_aleatorio DESC;
GO

-- -------------------------------------------------------------------------
-- CONSULTA 9: Auditoría de Control de Asistencia y Condición de Habilitación Académica
-- Demuestra: COUNT(*), SUM(CASE...), ROUND, CAST, IIF, GROUP BY, HAVING, ORDER BY
-- Descripción: Analiza el historial de asistencia por matrícula, contabilizando 
-- asistencias, tardanzas y faltas con SUM(CASE...), calculando el porcentaje 
-- de asistencia y determinando mediante IIF si el estudiante está 'Apto' o 'Inhabilitado' (regla >= 75%).
-- -------------------------------------------------------------------------
SELECT 
    m.folio_matricula,
    e.codigo_estudiante,
    UPPER(e.nombres + ' ' + e.apellidos) AS estudiante,
    COUNT(*) AS total_sesiones,
    SUM(CASE WHEN a.estado_asistencia = 'Presente' THEN 1 ELSE 0 END) AS total_presente,
    SUM(CASE WHEN a.estado_asistencia = 'Tardanza' THEN 1 ELSE 0 END) AS total_tardanzas,
    SUM(CASE WHEN a.estado_asistencia = 'Falta' THEN 1 ELSE 0 END) AS total_faltas,
    ROUND((CAST(SUM(CASE WHEN a.estado_asistencia IN ('Presente', 'Justificado') THEN 1 ELSE 0 END) AS DECIMAL(10,2)) / COUNT(*)) * 100, 2) AS porcentaje_asistencia,
    IIF(ROUND((CAST(SUM(CASE WHEN a.estado_asistencia IN ('Presente', 'Justificado') THEN 1 ELSE 0 END) AS DECIMAL(10,2)) / COUNT(*)) * 100, 2) >= 75.00, 'Apto para Examen', 'Inhabilitado por Inasistencia') AS condicion_final
FROM Asistencia a
INNER JOIN Matricula m ON a.matricula_id = m.matricula_id
INNER JOIN Estudiante e ON m.estudiante_id = e.estudiante_id
GROUP BY m.folio_matricula, e.codigo_estudiante, e.nombres, e.apellidos
HAVING COUNT(*) >= 1
ORDER BY porcentaje_asistencia DESC;
GO

-- -------------------------------------------------------------------------
-- CONSULTA 10: Reporte Consolidado de Egresados y Emisión de Certificados
-- Demuestra: DATEDIFF, DATENAME, MONTH, YEAR, COUNT(DISTINCT col), CONVERT, UPPER, GROUP BY, ORDER BY
-- Descripción: Resume la emisión de certificados de egreso agrupados por programa de estudio,
-- extrayendo el mes en texto (DATENAME), el año (YEAR) y calculando la antigüedad 
-- en días transcurridos desde la fecha de emisión con DATEDIFF.
-- -------------------------------------------------------------------------
SELECT 
    p.nombre_programa,
    COUNT(c.certificado_id) AS total_certificados_emitidos,
    COUNT(DISTINCT c.estudiante_id) AS total_estudiantes_graduados,
    MAX(c.fecha_emision) AS ultima_fecha_emision,
    UPPER(DATENAME(MONTH, MAX(c.fecha_emision))) AS mes_emision,
    YEAR(MAX(c.fecha_emision)) AS anio_emision,
    DATEDIFF(DAY, MAX(c.fecha_emision), GETDATE()) AS dias_antiguedad_emision
FROM Certificado c
INNER JOIN ProgramaEstudio p ON c.programa_id = p.programa_id
GROUP BY p.nombre_programa
ORDER BY total_certificados_emitidos DESC;
GO

-- =========================================================================
-- REPORTE ANALÍTICO DE ESTUDIANTES
-- =========================================================================
-- Descripción: Genera una consulta plana y denormalizada que consolida
-- la información personal, académica, evaluativa, de asistencia y financiera 
-- de los estudiantes.
-- =========================================================================

SELECT 
    -- 1. IDENTIFICACIÓN Y DATOS PERSONALES DEL ESTUDIANTE
    e.estudiante_id,
    e.codigo_estudiante,
    STUFF(e.dni, 3, 4, '****') AS dni_enmascarado,
    UPPER(e.apellidos + ', ' + e.nombres) AS estudiante_nombre_completo,
    DATEDIFF(YEAR, e.fecha_nacimiento, GETDATE()) AS edad_estudiante,
    CONVERT(VARCHAR(10), e.fecha_registro, 103) AS fecha_registro_peru,
    IIF(e.estado = 1, 'Activo', 'Inactivo') AS estado_estudiante,
    
    -- 2. DETALLE ACADÉMICO Y PROGRAMACIÓN DEL CURSO
    m.folio_matricula,
    CONVERT(VARCHAR(10), m.fecha_matricula, 103) AS fecha_matricula_peru,
    cp.codigo_curso,
    i.nombre_idioma,
    pe.nombre_programa,
    na.nombre_nivel,
    na.orden_nivel,
    na.horas_academicas,
    pa.nombre_periodo,
    h.descripcion_dias AS horario_dias,
    a.nombre_aula,
    UPPER(p_doc.apellidos + ' ' + p_doc.nombres) AS docente_asignado,

    -- 3. MÉTRICAS DE EVALUACIÓN Y RENDIMIENTO ACADÉMICO
    COUNT(DISTINCT cal.calificacion_id) AS evaluaciones_rendidas,
    ISNULL(ROUND(AVG(cal.nota), 2), 0.00) AS promedio_notas,
    ISNULL(MAX(cal.nota), 0.00) AS nota_maxima,
    ISNULL(MIN(cal.nota), 0.00) AS nota_minima,
    CASE 
        WHEN AVG(cal.nota) >= 11.00 THEN 'Aprobado'
        WHEN AVG(cal.nota) < 11.00 THEN 'Desaprobado'
        ELSE 'Sin Calificaciones'
    END AS estado_rendimiento,

    -- 4. MÉTRICAS DE ASISTENCIA Y PERMANENCIA EN AULA
    COUNT(DISTINCT asis.asistencia_id) AS total_clases_registradas,
    SUM(CASE WHEN asis.estado_asistencia = 'Presente' THEN 1 ELSE 0 END) AS dias_presente,
    SUM(CASE WHEN asis.estado_asistencia = 'Tardanza' THEN 1 ELSE 0 END) AS dias_tardanza,
    SUM(CASE WHEN asis.estado_asistencia = 'Falta' THEN 1 ELSE 0 END) AS dias_falta,
    SUM(CASE WHEN asis.estado_asistencia = 'Justificado' THEN 1 ELSE 0 END) AS dias_justificado,
    ISNULL(ROUND((CAST(SUM(CASE WHEN asis.estado_asistencia IN ('Presente', 'Justificado') THEN 1 ELSE 0 END) AS DECIMAL(10,2)) / NULLIF(COUNT(DISTINCT asis.asistencia_id), 0)) * 100, 2), 0.00) AS pct_asistencia,
    IIF(ROUND((CAST(SUM(CASE WHEN asis.estado_asistencia IN ('Presente', 'Justificado') THEN 1 ELSE 0 END) AS DECIMAL(10,2)) / NULLIF(COUNT(DISTINCT asis.asistencia_id), 0)) * 100, 2) >= 75.00, 'Habilitado', 'Inhabilitado') AS condicion_asistencia,

    -- 5. MÉTRICAS FINANCIERAS Y EMISIÓN DE CERTIFICADOS
    ISNULL(SUM(DISTINCT pag.monto), 0.00) AS total_pagado_pen,
    COUNT(DISTINCT pag.pago_id) AS total_pagos_realizados,
    IIF(cert.certificado_id IS NOT NULL, 'Certificado Emitido', 'En Proceso') AS estado_certificacion,
    ISNULL(cert.codigo_validacion, 'N/A') AS codigo_certificado

FROM Estudiante e
INNER JOIN Matricula m ON e.estudiante_id = m.estudiante_id
INNER JOIN CursoProgramado cp ON m.curso_programado_id = cp.curso_programado_id
INNER JOIN NivelAcademico na ON cp.nivel_id = na.nivel_id
INNER JOIN ProgramaEstudio pe ON na.programa_id = pe.programa_id
INNER JOIN Idioma i ON pe.idioma_id = i.idioma_id
INNER JOIN PeriodoAcademico pa ON cp.periodo_id = pa.periodo_id
INNER JOIN Horario h ON cp.horario_id = h.horario_id
INNER JOIN Aula a ON cp.aula_id = a.aula_id
INNER JOIN Docente d ON cp.docente_id = d.docente_id
INNER JOIN Personal p_doc ON d.docente_id = p_doc.personal_id
LEFT JOIN Calificacion cal ON m.matricula_id = cal.matricula_id
LEFT JOIN Asistencia asis ON m.matricula_id = asis.matricula_id
LEFT JOIN Pago pag ON m.matricula_id = pag.matricula_id
LEFT JOIN Certificado cert ON e.estudiante_id = cert.estudiante_id AND pe.programa_id = cert.programa_id

GROUP BY 
    e.estudiante_id,
    e.codigo_estudiante,
    e.dni,
    e.nombres,
    e.apellidos,
    e.fecha_nacimiento,
    e.fecha_registro,
    e.estado,
    m.folio_matricula,
    m.fecha_matricula,
    cp.codigo_curso,
    i.nombre_idioma,
    pe.nombre_programa,
    na.nombre_nivel,
    na.orden_nivel,
    na.horas_academicas,
    pa.nombre_periodo,
    h.descripcion_dias,
    a.nombre_aula,
    p_doc.apellidos,
    p_doc.nombres,
    cert.certificado_id,
    cert.codigo_validacion

ORDER BY 
    pe.nombre_programa ASC,
    na.orden_nivel ASC,
    e.apellidos ASC;
GO