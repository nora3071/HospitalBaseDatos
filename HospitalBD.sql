use master 
go
if exists (select name from sys.databases where name = 'HospitalBD')
begin
	alter database HospitalBD set single_user with rollback immediate
	drop database HospitalBD
end
go
create database HospitalBD
go
use HospitalBD
go
create table pacientes (
    pacienteid int identity(1,1) primary key
    ,nombre nvarchar(100) not null
    ,apellido nvarchar(100)
    ,fechanacimiento date
    ,edad int
    ,correo varchar(150)
    ,telefono varchar(20)
    ,fecharegistro datetime
)
go
create table especialidades (
    especialidadid int identity(1,1) primary key
    ,nombreespecialidad nvarchar(100) not null
)
go
create table medicos (
    medicoid int identity(1,1) primary key
    ,nombre nvarchar(100) not null
    ,apellido nvarchar(100)
    ,especialidadid int
    ,correo varchar(150)
    ,salario decimal(10,2)
)
go
create table citas (
    citaid int identity(1,1) primary key
    ,pacienteid int
    ,medicoid int
    ,fechahoracita datetime
    ,motivo nvarchar(255)
)
go
create table habitaciones (
    habitacionid int identity(1,1) primary key
    ,numerohabitacion varchar(10)
    ,tipohabitacion nvarchar(50)
    ,estado varchar(20) default 'disponible'
    ,pacienteid int
)
go
create table tratamientos (
    tratamientoid int identity(1,1) primary key
    ,nombretratamiento nvarchar(100)
    ,costo decimal(10,2)
    ,pacienteid int
    ,estado varchar(20) default 'activo'
)
go
create table medicamentos (
    medicamentoid int identity(1,1) primary key
    ,nombremedicamento nvarchar(100)
    ,presentacion nvarchar(50)
    ,stock int default 0
    ,tratamientoid int
)
go

alter table pacientes alter column nombre nvarchar(100) not null
go
alter table medicos alter column nombre nvarchar(100) not null
go
alter table pacientes add constraint uq_pacientes_correo unique (correo)
go
alter table medicos add constraint uq_medicos_correo unique (correo)
go
alter table pacientes add constraint ck_pacientes_edad check (edad >= 0)
go
alter table medicos add constraint ck_medicos_salario check (salario > 0)
go
alter table pacientes add constraint df_pacientes_fecharegistro default getdate() for fecharegistro
go
alter table medicos add constraint fk_medicos_especialidades foreign key (especialidadid) references especialidades(especialidadid)
go
alter table citas add constraint fk_citas_pacientes foreign key (pacienteid) references pacientes(pacienteid)
go
alter table citas add constraint fk_citas_medicos foreign key (medicoid) references medicos(medicoid)
go
alter table tratamientos add constraint fk_tratamientos_pacientes foreign key (pacienteid) references pacientes(pacienteid)
go
alter table medicamentos add constraint fk_medicamentos_tratamientos foreign key (tratamientoid) references tratamientos(tratamientoid)
go
alter table habitaciones add constraint fk_habitaciones_pacientes foreign key (pacienteid) references pacientes(pacienteid)
go

alter table pacientes add direccion nvarchar(200)
alter table pacientes add genero varchar(15)
alter table pacientes add tipo_sangre varchar(5)
alter table pacientes add fecha_nacimiento_alt date
go
alter table pacientes alter column nombre nvarchar(150) not null
alter table pacientes alter column direccion nvarchar(250)
go
alter table medicos add experiencia int
alter table medicos add turno varchar(50)
alter table medicos add observaciones nvarchar(max)
go
alter table medicos drop column observaciones
go
alter table citas add estado varchar(50)
alter table citas add costo_consulta decimal(10,2)
go
alter table citas alter column costo_consulta decimal(12,2)
go
alter table habitaciones add disponibilidad varchar(20)
go

insert into especialidades (nombreespecialidad) values ('cardiología'), ('pediatría'), ('neurología'), ('dermatología'), ('traumatología')
go
insert into medicos (nombre, apellido, especialidadid, correo, salario, experiencia, turno) values ('juan', 'perez', 1, 'j1@h.com', 5000, 10, 'mañana'), ('ana', 'gomez', 2, 'a2@h.com', 4500, 5, 'tarde'), ('luis', 'diaz', 3, 'l3@h.com', 6000, 12, 'noche'), ('maria', 'lopez', 4, 'm4@h.com', 4000, 8, 'mañana'), ('carlos', 'ruiz', 5, 'c5@h.com', 5500, 15, 'mañana'), ('elena', 'mora', 1, 'e6@h.com', 5200, 11, 'tarde'), ('jorge', 'vega', 2, 'j7@h.com', 4600, 6, 'noche'), ('sofia', 'rios', 3, 's8@h.com', 6100, 14, 'mañana'), ('pablo', 'luna', 4, 'p9@h.com', 4100, 9, 'tarde'), ('lucia', 'cruz', 5, 'l10@h.com', 5600, 16, 'noche')
go
insert into pacientes (nombre, apellido, fechanacimiento, telefono, correo, edad, fecharegistro, direccion, tipo_sangre) values ('pedro', 'alvarez', '1990-01-01', '555-1', 'p1@m.com', 36, getdate(), 'c1', 'o+'), ('laura', 'bustos', '1985-02-02', '555-2', 'p2@m.com', 41, getdate(), 'c2', 'a+'), ('diego', 'cortes', '2000-03-03', '555-3', 'p3@m.com', 26, getdate(), 'c3', 'b-'), ('rosa', 'dominguez', '1970-04-04', '555-4', 'p4@m.com', 56, getdate(), 'c4', 'o-'), ('raul', 'esteban', '1995-05-05', '555-5', 'p5@m.com', 31, getdate(), 'c5', 'ab+'), ('carmen', 'flores', '1988-06-06', '555-6', 'p6@m.com', 38, getdate(), 'c6', 'a-'), ('hugo', 'garcia', '1992-07-07', '555-7', 'p7@m.com', 34, getdate(), 'c7', 'o+'), ('irene', 'herrera', '1981-08-08', '555-8', 'p8@m.com', 45, getdate(), 'c8', 'b+'), ('mario', 'iglesias', '1975-09-09', '555-9', 'p9@m.com', 51, getdate(), 'c9', 'ab-'), ('julia', 'jimenez', '2002-10-10', '555-10', 'p10@m.com', 24, getdate(), 'c10', 'o+'), ('andres', 'krauss', '1999-11-11', '555-11', 'p11@m.com', 27, getdate(), 'c11', 'a+'), ('marta', 'lara', '1983-12-12', '555-12', 'p12@m.com', 43, getdate(), 'c12', 'o-'), ('oscar', 'molina', '1991-01-13', '555-13', 'p13@m.com', 35, getdate(), 'c13', 'b-'), ('diana', 'navarro', '1986-02-14', '555-14', 'p14@m.com', 40, getdate(), 'c14', 'a-'), ('tito', 'ochoa', '1978-03-15', '555-15', 'p15@m.com', 48, getdate(), 'c15', 'ab+'), ('sara', 'paredes', '1994-04-16', '555-16', 'p16@m.com', 32, getdate(), 'c16', 'o+'), ('rene', 'quintero', '1989-05-17', '555-17', 'p17@m.com', 37, getdate(), 'c17', 'b+'), ('luz', 'ramos', '1972-06-18', '555-18', 'p18@m.com', 54, getdate(), 'c18', 'a+'), ('omar', 'soto', '1996-07-19', '555-19', 'p19@m.com', 30, getdate(), 'c19', 'o-'), ('alba', 'torres', '1984-08-20', '555-20', 'p20@m.com', 42, getdate(), 'c20', 'ab-')
go
insert into tratamientos (nombretratamiento, costo, pacienteid, estado) values ('terapia física', 150.00, 1, 'activo'), ('quimioterapia', 2000.00, 2, 'activo'), ('rehabilitación', 300.00, 3, 'finalizado'), ('diálisis', 800.00, 4, 'activo'), ('cirugía menor', 500.00, 5, 'finalizado'), ('tratamiento dental', 120.00, 6, 'activo'), ('radioterapia', 1500.00, 7, 'activo'), ('tratamiento psicológico', 80.00, 8, 'finalizado'), ('tratamiento dermatológico', 90.00, 9, 'activo'), ('control prenatal', 50.00, 10, 'finalizado')
go
insert into medicamentos (nombremedicamento, presentacion, stock, tratamientoid) values ('paracetamol', 'pastilla', 100, 1), ('ibuprofeno', 'pastilla', 50, 1), ('amoxicilina', 'cápsula', 200, 2), ('azitromicina', 'pastilla', 30, 2), ('omeprazol', 'cápsula', 150, 3), ('loratadina', 'jarabe', 80, 3), ('aspirina', 'pastilla', 500, 4), ('diclofenaco', 'inyección', 40, 4), ('losartan', 'pastilla', 300, 5), ('enalapril', 'pastilla', 250, 5), ('metformina', 'pastilla', 400, 6), ('glibenclamida', 'pastilla', 100, 6), ('clonazepam', 'gotas', 20, 7), ('diazepam', 'pastilla', 15, 7), ('salbutamol', 'inhalador', 60, 8), ('budesonida', 'inhalador', 45, 8), ('insulina', 'inyección', 90, 9), ('ketorolaco', 'pastilla', 110, 9), ('ciprofloxacino', 'pastilla', 70, 10), ('ceftriaxona', 'inyección', 25, 10)
go
insert into habitaciones (numerohabitacion, tipohabitacion, estado, disponibilidad, pacienteid) values ('101', 'individual', 'ocupada', 'no disponible', 1), ('102', 'doble', 'disponible', 'disponible', null), ('103', 'uci', 'ocupada', 'no disponible', 2), ('104', 'individual', 'disponible', 'disponible', null), ('105', 'doble', 'ocupada', 'no disponible', 3), ('106', 'pediatría', 'disponible', 'disponible', null), ('107', 'individual', 'ocupada', 'no disponible', 4), ('108', 'doble', 'disponible', 'disponible', null), ('109', 'maternidad', 'ocupada', 'no disponible', 5), ('110', 'individual', 'disponible', 'disponible', null)
go
insert into citas (pacienteid, medicoid, fechahoracita, motivo, estado, costo_consulta) values (1, 1, getdate(), 'dolor', 'programada', 100.00), (2, 2, getdate(), 'control', 'programada', 80.00), (3, 3, dateadd(day, 5, getdate()), 'migraña', 'programada', 120.00), (4, 4, dateadd(day, 10, getdate()), 'alergia', 'programada', 90.00), (5, 5, dateadd(day, 2, getdate()), 'fractura', 'programada', 150.00), (6, 6, getdate(), 'revisión', 'completada', 100.00), (7, 7, dateadd(day, 15, getdate()), 'vacunación', 'programada', 80.00), (8, 8, dateadd(day, 20, getdate()), 'neurología', 'programada', 120.00), (9, 9, dateadd(day, 3, getdate()), 'piel', 'programada', 90.00), (10, 10, dateadd(day, 7, getdate()), 'articulación', 'programada', 150.00), (11, 1, dateadd(day, 1, getdate()), 'corazón', 'programada', 100.00), (12, 2, dateadd(day, 4, getdate()), 'fiebre', 'programada', 80.00), (13, 3, dateadd(day, 8, getdate()), 'insomnio', 'programada', 120.00), (14, 4, dateadd(day, 12, getdate()), 'dermatitis', 'programada', 90.00), (15, 5, dateadd(day, 14, getdate()), 'esguince', 'programada', 150.00)
go
insert into pacientes (nombre, apellido, correo, edad, fecharegistro, telefono, direccion, tipo_sangre, fechanacimiento) values ('manuel', 'vega', 'manuel@mail.com', 34, getdate(), '555-9999', 'av. central 456', 'o+', '1992-01-20')
go
insert into medicos (nombre, apellido, especialidadid, correo, salario, experiencia, turno) values ('dr.', 'falcon', 1, 'falcon@hospital.com', 7000.00, 20, 'mañana')
go
insert into citas (pacienteid, medicoid, fechahoracita, estado, costo_consulta) values (16, 1, getdate(), 'pendiente', 150.00)
go
insert into citas (pacienteid, medicoid, fechahoracita, estado, costo_consulta) values (17, 2, '2026-12-25 10:00:00', 'pendiente', 130.00)
go
insert into habitaciones (numerohabitacion, tipohabitacion, estado, disponibilidad, pacienteid) values ('111', 'individual', 'ocupada', 'no disponible', 16)
go
insert into habitaciones (numerohabitacion, tipohabitacion, estado, disponibilidad, pacienteid) values ('112', 'doble', 'disponible', 'disponible', null)
go
insert into tratamientos (nombretratamiento, costo, pacienteid, estado) values ('tratamiento activo intensivo', 500.00, 16, 'activo')
go
insert into tratamientos (nombretratamiento, costo, pacienteid, estado) values ('tratamiento concluido post-operatorio', 300.00, 17, 'finalizado')
go

update pacientes set telefono = '999-888-777' where pacienteid = 1
update pacientes set direccion = 'avenida siempre viva 742' where pacienteid = 2
update medicos set salario = 6500.00 where medicoid = 3
update medicos set turno = 'tarde' where medicoid = 1
update citas set estado = 'cancelada' where citaid = 5
update citas set costo_consulta = 130.00 where citaid = 3
update especialidades set nombreespecialidad = 'cardiología avanzada' where especialidadid = 1
update habitaciones set disponibilidad = 'no disponible', estado = 'en mantenimiento' where habitacionid = 2
update tratamientos set estado = 'finalizado' where tratamientoid = 1
update medicamentos set stock = 150, presentacion = 'jarabe' where medicamentoid = 1
update pacientes set correo = 'nuevo.correo@mail.com' where pacienteid = 4
update medicos set correo = 'dr.nuevo@hosp.com' where medicoid = 5
update citas set fechahoracita = dateadd(day, 1, fechahoracita) where citaid = 7
update medicos set experiencia = 16 where medicoid = 5
update pacientes set tipo_sangre = 'o-' where pacienteid = 10
go

delete from medicamentos where medicamentoid = 20
delete from citas where citaid = 15
delete from habitaciones where habitacionid = 10
delete from medicamentos where tratamientoid = 10 
delete from tratamientos where tratamientoid = 10
delete from citas where pacienteid = 20 
update habitaciones set pacienteid = null where pacienteid = 20 
delete from pacientes where pacienteid = 20
delete from citas where estado = 'cancelada'

update habitaciones set pacienteid = null where pacienteid in (select pacienteid from pacientes where pacienteid not in (select distinct pacienteid from citas))
delete from tratamientos where pacienteid in (select pacienteid from pacientes where pacienteid not in (select distinct pacienteid from citas))
delete from pacientes where pacienteid not in (select distinct pacienteid from citas)

update habitaciones set pacienteid = null where estado = 'disponible'
delete from habitaciones where estado = 'disponible'
delete from medicamentos where stock = 0
delete from pacientes where nombre = 'prueba'
go

select * from pacientes
select * from medicos
select * from especialidades
select * from citas
select * from pacientes order by apellido asc
select * from medicos order by salario desc
select * from citas where cast(fechahoracita as date) = cast(getdate() as date)
select * from habitaciones where disponibilidad = 'disponible'
select count(*) as totalpacientes from pacientes
select medicoid, count(*) as totalcitas from citas group by medicoid
go





