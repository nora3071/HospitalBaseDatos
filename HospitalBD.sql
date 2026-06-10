--MÓDULO I:
use master 
go
if exists (select name from sys.databases where name = 'HospitalBD')
begin
	drop database HospitalBD
end
create database HospitalBD
SELECT name FROM sys.databases;
GO
go
use HospitalBD
go
CREATE TABLE Pacientes (
PacienteID INT IDENTITY(1,1) PRIMARY KEY,
Nombre NVARCHAR(100) NOT NULL,
Apellido NVARCHAR(100),
FechaNacimiento DATE,
Edad INT,
Correo VARCHAR(150),
Telefono VARCHAR(20),
FechaRegistro DATETIME
);
GO
CREATE TABLE Especialidades (
EspecialidadID INT IDENTITY(1,1) PRIMARY KEY,
NombreEspecialidad NVARCHAR(100) NOT NULL
);
GO
CREATE TABLE Medicos (
MedicoID INT IDENTITY(1,1) PRIMARY KEY,
Nombre NVARCHAR(100) NOT NULL,
Apellido NVARCHAR(100),
EspecialidadID INT,
Correo VARCHAR(150),
Salario DECIMAL(10,2)
);
GO
CREATE TABLE Citas (
CitaID INT IDENTITY(1,1) PRIMARY KEY,
PacienteID INT,
MedicoID INT,
FechaHoraCita DATETIME,
Motivo NVARCHAR(255)
);
GO
CREATE TABLE Habitaciones (
HabitacionID INT IDENTITY(1,1) PRIMARY KEY,
NumeroHabitacion VARCHAR(10),
TipoHabitacion NVARCHAR(50),
Estado VARCHAR(20) DEFAULT 'Disponible',
PacienteID INT
);
GO
CREATE TABLE Tratamientos (
TratamientoID INT IDENTITY(1,1) PRIMARY KEY,
NombreTratamiento NVARCHAR(100),
Costo DECIMAL(10,2),
PacienteID INT,
Estado VARCHAR(20) DEFAULT 'Activo'
);
GO
CREATE TABLE Medicamentos (
MedicamentoID INT IDENTITY(1,1) PRIMARY KEY,
NombreMedicamento NVARCHAR(100),
Presentacion NVARCHAR(50),
Stock INT DEFAULT 0,
TratamientoID INT
);
GO

--MÓDULO II:
ALTER TABLE Pacientes ALTER COLUMN Nombre NVARCHAR(100) NOT NULL;
GO
ALTER TABLE Medicos ALTER COLUMN Nombre NVARCHAR(100) NOT NULL;
GO
ALTER TABLE Pacientes ADD CONSTRAINT UQ_Pacientes_Correo UNIQUE (Correo);
GO
ALTER TABLE Medicos ADD CONSTRAINT UQ_Medicos_Correo UNIQUE (Correo);
GO
ALTER TABLE Pacientes ADD CONSTRAINT CK_Pacientes_Edad CHECK (Edad >= 0);
GO
ALTER TABLE Medicos ADD CONSTRAINT CK_Medicos_Salario CHECK (Salario > 0);
GO
ALTER TABLE Pacientes ADD CONSTRAINT DF_Pacientes_FechaRegistro DEFAULT GETDATE() FOR FechaRegistro;
GO
ALTER TABLE Medicos ADD CONSTRAINT FK_Medicos_Especialidades FOREIGN KEY (EspecialidadID) REFERENCES Especialidades(EspecialidadID);
GO
ALTER TABLE Citas ADD CONSTRAINT FK_Citas_Pacientes FOREIGN KEY (PacienteID) REFERENCES Pacientes(PacienteID);
GO
ALTER TABLE Citas ADD CONSTRAINT FK_Citas_Medicos FOREIGN KEY (MedicoID) REFERENCES Medicos(MedicoID);
GO
ALTER TABLE Tratamientos ADD CONSTRAINT FK_Tratamientos_Pacientes FOREIGN KEY (PacienteID) REFERENCES Pacientes(PacienteID);
GO
ALTER TABLE Medicamentos ADD CONSTRAINT FK_Medicamentos_Tratamientos FOREIGN KEY (TratamientoID) REFERENCES Tratamientos(TratamientoID);
GO
ALTER TABLE Habitaciones ADD CONSTRAINT FK_Habitaciones_Pacientes FOREIGN KEY (PacienteID) REFERENCES Pacientes(PacienteID);
GO

--MÓDULO III:
ALTER TABLE Pacientes ADD Direccion NVARCHAR(200);
ALTER TABLE Pacientes ADD Genero VARCHAR(15);
ALTER TABLE Pacientes ADD Tipo_Sangre VARCHAR(5);
ALTER TABLE Pacientes ADD Fecha_Nacimiento DATE;
GO
ALTER TABLE Pacientes ALTER COLUMN Nombre NVARCHAR(150) NOT NULL;
ALTER TABLE Pacientes ALTER COLUMN Direccion NVARCHAR(250);
GO
ALTER TABLE Medicos ADD Experiencia INT;
ALTER TABLE Medicos ADD Turno VARCHAR(50);
ALTER TABLE Medicos ADD Observaciones NVARCHAR(MAX);
GO
ALTER TABLE Medicos DROP COLUMN Observaciones;
GO
ALTER TABLE Citas ADD Estado VARCHAR(50);
ALTER TABLE Citas ADD Costo_Consulta DECIMAL(10,2);
GO
ALTER TABLE Citas ALTER COLUMN Costo_Consulta DECIMAL(12,2);
GO
ALTER TABLE Habitaciones ADD Disponibilidad VARCHAR(20);
GO

--MÓDULO IV:
DROP TABLE IF EXISTS #TablaTemporal;
GO
ALTER TABLE Pacientes DROP CONSTRAINT CK_Pacientes_Edad;
GO
ALTER TABLE Pacientes DROP CONSTRAINT UQ_Pacientes_Correo;
GO
ALTER TABLE Pacientes DROP COLUMN Genero;
GO
DROP TABLE IF EXISTS TablaPruebas;
GO
CREATE TABLE Auditoria (ID INT); DROP TABLE Auditoria;
GO
CREATE TABLE Logs (ID INT); DROP TABLE Logs;
GO
ALTER TABLE Citas DROP CONSTRAINT FK_Citas_Pacientes;
GO
DROP TABLE IF EXISTS MedicamentosPrueba;
GO
DROP DATABASE IF EXISTS DB_Pruebas;
GO

--MÓDULO V:
INSERT INTO Especialidades (NombreEspecialidad) VALUES ('Cardiología'), ('Pediatría'), ('Neurología'), ('Dermatología'), ('Traumatología');
GO
INSERT INTO Medicos (Nombre, Apellido, EspecialidadID, Correo, Salario, Experiencia, Turno) VALUES ('Juan', 'Perez', 1, 'j1@h.com', 5000, 10, 'Mañana'), ('Ana', 'Gomez', 2, 'a2@h.com', 4500, 5, 'Tarde'), ('Luis', 'Diaz', 3, 'l3@h.com', 6000, 12, 'Noche'), ('Maria', 'Lopez', 4, 'm4@h.com', 4000, 8, 'Mañana'), ('Carlos', 'Ruiz', 5, 'c5@h.com', 5500, 15, 'Mañana'), ('Elena', 'Mora', 1, 'e6@h.com', 5200, 11, 'Tarde'), ('Jorge', 'Vega', 2, 'j7@h.com', 4600, 6, 'Noche'), ('Sofia', 'Rios', 3, 's8@h.com', 6100, 14, 'Mañana'), ('Pablo', 'Luna', 4, 'p9@h.com', 4100, 9, 'Tarde'), ('Lucia', 'Cruz', 5, 'l10@h.com', 5600, 16, 'Noche');
GO
INSERT INTO Pacientes (Nombre, Apellido, FechaNacimiento, Telefono, Correo, Edad, FechaRegistro, Direccion, Tipo_Sangre) VALUES ('Pedro', 'Alvarez', '1990-01-01', '555-1', 'p1@m.com', 36, GETDATE(), 'C1', 'O+'), ('Laura', 'Bustos', '1985-02-02', '555-2', 'p2@m.com', 41, GETDATE(), 'C2', 'A+'), ('Diego', 'Cortes', '2000-03-03', '555-3', 'p3@m.com', 26, GETDATE(), 'C3', 'B-'), ('Rosa', 'Dominguez', '1970-04-04', '555-4', 'p4@m.com', 56, GETDATE(), 'C4', 'O-'), ('Raul', 'Esteban', '1995-05-05', '555-5', 'p5@m.com', 31, GETDATE(), 'C5', 'AB+'), ('Carmen', 'Flores', '1988-06-06', '555-6', 'p6@m.com', 38, GETDATE(), 'C6', 'A-'), ('Hugo', 'Garcia', '1992-07-07', '555-7', 'p7@m.com', 34, GETDATE(), 'C7', 'O+'), ('Irene', 'Herrera', '1981-08-08', '555-8', 'p8@m.com', 45, GETDATE(), 'C8', 'B+'), ('Mario', 'Iglesias', '1975-09-09', '555-9', 'p9@m.com', 51, GETDATE(), 'C9', 'AB-'), ('Julia', 'Jimenez', '2002-10-10', '555-10', 'p10@m.com', 24, GETDATE(), 'C10', 'O+'), ('Andres', 'Krauss', '1999-11-11', '555-11', 'p11@m.com', 27, GETDATE(), 'C11', 'A+'), ('Marta', 'Lara', '1983-12-12', '555-12', 'p12@m.com', 43, GETDATE(), 'C12', 'O-'), ('Oscar', 'Molina', '1991-01-13', '555-13', 'p13@m.com', 35, GETDATE(), 'C13', 'B-'), ('Diana', 'Navarro', '1986-02-14', '555-14', 'p14@m.com', 40, GETDATE(), 'C14', 'A-'), ('Tito', 'Ochoa', '1978-03-15', '555-15', 'p15@m.com', 48, GETDATE(), 'C15', 'AB+'), ('Sara', 'Paredes', '1994-04-16', '555-16', 'p16@m.com', 32, GETDATE(), 'C16', 'O+'), ('Rene', 'Quintero', '1989-05-17', '555-17', 'p17@m.com', 37, GETDATE(), 'C17', 'B+'), ('Luz', 'Ramos', '1972-06-18', '555-18', 'p18@m.com', 54, GETDATE(), 'C18', 'A+'), ('Omar', 'Soto', '1996-07-19', '555-19', 'p19@m.com', 30, GETDATE(), 'C19', 'O-'), ('Alba', 'Torres', '1984-08-20', '555-20', 'p20@m.com', 42, GETDATE(), 'C20', 'AB-');
GO
INSERT INTO Tratamientos (NombreTratamiento, Costo, PacienteID, Estado) VALUES ('Terapia Física', 150.00, 1, 'Activo'), ('Quimioterapia', 2000.00, 2, 'Activo'), ('Rehabilitación', 300.00, 3, 'Finalizado'), ('Diálisis', 800.00, 4, 'Activo'), ('Cirugía Menor', 500.00, 5, 'Finalizado'), ('Tratamiento Dental', 120.00, 6, 'Activo'), ('Radioterapia', 1500.00, 7, 'Activo'), ('Tratamiento Psicológico', 80.00, 8, 'Finalizado'), ('Tratamiento Dermatológico', 90.00, 9, 'Activo'), ('Control Prenatal', 50.00, 10, 'Finalizado');
GO
INSERT INTO Medicamentos (NombreMedicamento, Presentacion, Stock, TratamientoID) VALUES ('Paracetamol', 'Pastilla', 100, 1), ('Ibuprofeno', 'Pastilla', 50, 1), ('Amoxicilina', 'Cápsula', 200, 2), ('Azitromicina', 'Pastilla', 30, 2), ('Omeprazol', 'Cápsula', 150, 3), ('Loratadina', 'Jarabe', 80, 3), ('Aspirina', 'Pastilla', 500, 4), ('Diclofenaco', 'Inyección', 40, 4), ('Losartan', 'Pastilla', 300, 5), ('Enalapril', 'Pastilla', 250, 5), ('Metformina', 'Pastilla', 400, 6), ('Glibenclamida', 'Pastilla', 100, 6), ('Clonazepam', 'Gotas', 20, 7), ('Diazepam', 'Pastilla', 15, 7), ('Salbutamol', 'Inhalador', 60, 8), ('Budesonida', 'Inhalador', 45, 8), ('Insulina', 'Inyección', 90, 9), ('Ketorolaco', 'Pastilla', 110, 9), ('Ciprofloxacino', 'Pastilla', 70, 10), ('Ceftriaxona', 'Inyección', 25, 10);
GO
INSERT INTO Habitaciones (NumeroHabitacion, TipoHabitacion, Estado, Disponibilidad, PacienteID) VALUES ('101', 'Individual', 'Ocupada', 'No Disponible', 1), ('102', 'Doble', 'Disponible', 'Disponible', Null), ('103', 'UCI', 'Ocupada', 'No Disponible', 2), ('104', 'Individual', 'Disponible', 'Disponible', Null), ('105', 'Doble', 'Ocupada', 'No Disponible', 3), ('106', 'Pediatría', 'Disponible', 'Disponible', Null), ('107', 'Individual', 'Ocupada', 'No Disponible', 4), ('108', 'Doble', 'Disponible', 'Disponible', Null), ('109', 'Maternidad', 'Ocupada', 'No Disponible', 5), ('110', 'Individual', 'Disponible', 'Disponible', Null);
GO
INSERT INTO Citas (PacienteID, MedicoID, FechaHoraCita, Motivo, Estado, Costo_Consulta) VALUES (1, 1, Getdate(), 'Dolor', 'Programada', 100.00), (2, 2, Getdate(), 'Control', 'Programada', 80.00), (3, 3, Dateadd(day, 5, Getdate()), 'Migraña', 'Programada', 120.00), (4, 4, Dateadd(day, 10, Getdate()), 'Alergia', 'Programada', 90.00), (5, 5, Dateadd(day, 2, Getdate()), 'Fractura', 'Programada', 150.00), (6, 6, Getdate(), 'Revisión', 'Completada', 100.00), (7, 7, Dateadd(day, 15, Getdate()), 'Vacunación', 'Programada', 80.00), (8, 8, Dateadd(day, 20, Getdate()), 'Neurología', 'Programada', 120.00), (9, 9, Dateadd(day, 3, Getdate()), 'Piel', 'Programada', 90.00), (10, 10, Dateadd(day, 7, Getdate()), 'Articulación', 'Programada', 150.00), (11, 1, Dateadd(day, 1, Getdate()), 'Corazón', 'Programada', 100.00), (12, 2, Dateadd(day, 4, Getdate()), 'Fiebre', 'Programada', 80.00), (13, 3, Dateadd(day, 8, Getdate()), 'Insomnio', 'Programada', 120.00), (14, 4, Dateadd(day, 12, Getdate()), 'Dermatitis', 'Programada', 90.00), (15, 5, Dateadd(day, 14, Getdate()), 'Esguince', 'Programada', 150.00);
GO
INSERT INTO Pacientes (Nombre, Apellido, Correo, Edad, FechaRegistro, Telefono, Direccion, Tipo_Sangre, FechaNacimiento) VALUES ('Manuel', 'Vega', 'manuel@mail.com', 34, GETDATE(), '555-9999', 'Av. Central 456', 'O+', '1992-01-20');
GO
INSERT INTO Medicos (Nombre, Apellido, EspecialidadID, Correo, Salario, Experiencia, Turno) VALUES ('Dr.', 'Falcon', 1, 'falcon@hospital.com', 7000.00, 20, 'Mañana');
GO
INSERT INTO Citas (PacienteID, MedicoID, FechaHoraCita, Estado, Costo_Consulta) VALUES (16, 1, GETDATE(), 'Pendiente', 150.00);
GO
INSERT INTO Citas (PacienteID, MedicoID, FechaHoraCita, Estado, Costo_Consulta) VALUES (17, 2, '2026-12-25 10:00:00', 'Pendiente', 130.00);
GO
INSERT INTO Habitaciones (NumeroHabitacion, TipoHabitacion, Estado, Disponibilidad, PacienteID) VALUES ('111', 'Individual', 'Ocupada', 'No Disponible', 16);
GO
INSERT INTO Habitaciones (NumeroHabitacion, TipoHabitacion, Estado, Disponibilidad, PacienteID) VALUES ('112', 'Doble', 'Disponible', 'Disponible', NULL);
GO
INSERT INTO Tratamientos (NombreTratamiento, Costo, PacienteID, Estado) VALUES ('Tratamiento Activo Intensivo', 500.00, 16, 'Activo');
GO
INSERT INTO Tratamientos (NombreTratamiento, Costo, PacienteID, Estado) VALUES ('Tratamiento Concluido Post-Operatorio', 300.00, 17, 'Finalizado');
GO

--MÓDULO VI:
UPDATE Pacientes SET Telefono = '999-888-777' WHERE PacienteID = 1;
UPDATE Pacientes SET Direccion = 'Avenida Siempre Viva 742' WHERE PacienteID = 2;
UPDATE Medicos SET Salario = 6500.00 WHERE MedicoID = 3;
UPDATE Medicos SET Turno = 'Tarde' WHERE MedicoID = 1;
UPDATE Citas SET Estado = 'Cancelada' WHERE CitaID = 5;
UPDATE Citas SET Costo_Consulta = 130.00 WHERE CitaID = 3;
UPDATE Especialidades SET NombreEspecialidad = 'Cardiología Avanzada' WHERE EspecialidadID = 1;
UPDATE Habitaciones SET Disponibilidad = 'No Disponible', Estado = 'En Mantenimiento' WHERE HabitacionID = 2;
UPDATE Tratamientos SET Estado = 'Finalizado' WHERE TratamientoID = 1;
UPDATE Medicamentos SET Stock = 150, Presentacion = 'Jarabe' WHERE MedicamentoID = 1;
UPDATE Pacientes SET Correo = 'nuevo.correo@mail.com' WHERE PacienteID = 4;
UPDATE Medicos SET Correo = 'dr.nuevo@hosp.com' WHERE MedicoID = 5;
UPDATE Citas SET FechaHoraCita = DATEADD(day, 1, FechaHoraCita) WHERE CitaID = 7;
UPDATE Medicos SET Experiencia = 16 WHERE MedicoID = 5;
UPDATE Pacientes SET Tipo_Sangre = 'O-' WHERE PacienteID = 10;
GO

--MÓDULO VII:
DELETE FROM Medicamentos WHERE MedicamentoID = 20;
DELETE FROM Citas WHERE CitaID = 15;
DELETE FROM Habitaciones WHERE HabitacionID = 10;
DELETE FROM Medicamentos WHERE TratamientoID = 10; DELETE FROM Tratamientos WHERE TratamientoID = 10;
DELETE FROM Citas WHERE PacienteID = 20; UPDATE Habitaciones SET PacienteID = Null WHERE PacienteID = 20; DELETE FROM Pacientes WHERE PacienteID = 20;
DELETE FROM Citas WHERE Estado = 'Cancelada';
DELETE FROM Pacientes WHERE PacienteID NOT IN (SELECT DISTINCT PacienteID FROM Citas);
DELETE FROM Habitaciones WHERE Estado = 'Disponible';
DELETE FROM Medicamentos WHERE Stock = 0;
DELETE FROM Pacientes WHERE Nombre = 'Prueba';
GO

--MÓDULO VIII:
SELECT * FROM Pacientes;
SELECT * FROM Medicos;
SELECT * FROM Especialidades;
SELECT * FROM Citas;
SELECT * FROM Pacientes ORDER BY Apellido ASC;
SELECT * FROM Medicos ORDER BY Salario DESC;
SELECT * FROM Citas WHERE CAST(FechaHoraCita AS DATE) = CAST(GETDATE() AS DATE);
SELECT * FROM Habitaciones WHERE Disponibilidad = 'Disponible';
SELECT COUNT(*) AS TotalPacientes FROM Pacientes;
SELECT MedicoID, COUNT(*) AS TotalCitas FROM Citas GROUP BY MedicoID;
GO