# 🏫 Base de Datos Relacional - Instituto de Idiomas

> **Proyecto Académico** desarrollado para el curso de [Coloca el nombre de tu curso aquí], enfocado en el diseño, arquitectura y despliegue de bases de datos relacionales utilizando SQL Server y ERwin Data Modeler.

Este repositorio contiene el diseño lógico, físico y el script DDL para la base de datos central de un Instituto de Idiomas. El sistema gestiona todo el ciclo de vida académico y administrativo de la institución: desde el registro de personal y estudiantes, hasta la matriculación, control de asistencia y facturación.

---

##  Modelado de Datos (ERwin)
El proyecto incluye el diseño visual y estructurado de la base de datos elaborado en **ERwin Data Modeler**. Esto garantiza una correcta normalización, integridad referencial y el mapeo exacto de las entidades, atributos y relaciones antes de su despliegue físico en el motor de base de datos.

---

##  Características de la Arquitectura SQL
El script de base de datos implementa prácticas de nivel corporativo para garantizar la absoluta integridad, velocidad y escalabilidad de los datos:

* **Identidad Matemática y Visual:** 
  * Uso de llaves primarias `INT IDENTITY` para optimizar el rendimiento de los `JOIN`.
  * Implementación de Columnas Calculadas (`PERSISTED`) para generar automáticamente códigos de negocio alfanuméricos (ej. *EST-0001, EMP-0001, MAT-00001*).
* **Herencia de Datos (Superclase/Subclase):** 
  * Modelado avanzado para la gestión de recursos humanos donde la tabla central `Personal` hereda atributos comunes a sus entidades dependientes `Docente` y `EmpleadoAdministrativo`.
* **Integridad de Dominio (Smart Constraints):** 
  * **CHECK:** Validación estricta de documentos (DNI de 8 dígitos numéricos), formato de celulares peruanos (9 dígitos), estructura de correos electrónicos (`@` y `.`), notas vigesimales (0-20), rangos de fechas congruentes y validación de documentos oficiales SUNAT.
  * **UNIQUE:** Blindaje absoluto contra duplicidad de DNIs, correos electrónicos, códigos autogenerados y series de comprobantes de pago.
  * **DEFAULT:** Automatización de auditoría utilizando `GETDATE()` para transacciones e inicialización de estados booleanos en `1` (Activo).
* **Documentación Integrada:** 
  * Uso de procedimientos almacenados nativos (`sp_helpconstraint`) en el despliegue para auditar de inmediato la estructura y reglas aplicadas a cada tabla mediante consola.

---

##  Módulos del Sistema
La base de datos está dividida lógicamente en 4 niveles jerárquicos para evitar errores de dependencias cíclicas:

* **Nivel 0 (Catálogos y Maestros):** `Idioma`, `PeriodoAcademico`, `Horario`, `Aula`, `Cargo`, `MetodoPago`, `Evaluacion`.
* **Nivel 1 (Gestión de Personas):** `Personal`, `Estudiante`, `ProgramaEstudio`.
* **Nivel 2 (Dependencias Intermedias):** `Docente`, `EmpleadoAdministrativo`, `NivelAcademico`.
* **Nivel 3 (Transacciones Operativas):** `CursoProgramado`, `Matricula`, `Certificado`, `Asistencia`, `Pago`, `Comprobante`, `Calificacion`.

---

##  Requisitos e Instalación

**Entorno Requerido:**
* Motor de Base de Datos: Microsoft SQL Server (2012 o superior) / Azure Data Studio.
* Idioma: Configurado bajo el estándar `SET LANGUAGE SPANISH`.

**Pasos para ejecutar:**
1. Clona este repositorio en tu máquina local.
2. Abre Microsoft SQL Server Management Studio (SSMS).
3. Carga el archivo principal `.sql`.
4. Verifica que existan los directorios asignados para los archivos físicos `.mdf` y `.ldf` (por defecto `C:\2026A\`). Modifica la ruta en la cabecera del script si utilizas un directorio distinto.
5. Ejecuta el script completo (`F5`). El motor generará todas las tablas y sus restricciones jerárquicamente.

---

## 👨‍💻 Autor
**Itsfavi0** - *Diseño, Arquitectura T-SQL y Modelado Lógico/Físico (ERwin)*