-- Base de datos: Fundacion (centro de acopio de alimentos)
-- Proyecto académico ficticio. Motor: MySQL
-- ATENCIÓN: la primera línea borra la base "Fundacion" si ya existe.

drop database if exists Fundacion;
create database Fundacion character set utf8mb4;
use Fundacion;

-- Tablas padre
create table Donante(
    codigo_do int primary key auto_increment,
    telefono_do varchar(15) not null,
    correo_do varchar(100) not null,
    nombre_do varchar(50) not null,
    tipo_do varchar(20) not null,
    direccion_do varchar(100) not null
);

create table Fundacion(
    codigo_fu int primary key auto_increment,
    nombre_fu varchar(50) not null,
    direccion_fu varchar(100) not null,
    telefono_fu varchar(15) not null,
    responsable_fu varchar(50) not null,
    correo_fu varchar(100) not null
);

create table Categoria(
    codigo_cat int primary key auto_increment,
    nombre_cat varchar(30) not null
);

-- Tablas hijas
create table Oferta(
    codigo_of int primary key auto_increment,
    fechapub_of date not null,
    fechavenc_of date not null,
    codigo_do_of int not null,
    foreign key(codigo_do_of) references Donante(codigo_do)
);

create table Alimento(
    codigo_al int primary key auto_increment,
    nombre_al varchar(50) not null,
    unidadmedida_al varchar(20) not null,
    codigo_cat_al int not null,
    codigo_of_al int not null,
    foreign key(codigo_cat_al) references Categoria(codigo_cat),
    foreign key(codigo_of_al) references Oferta(codigo_of)
);

-- unique en codigo_ofer_re: una oferta tiene como máximo una reserva
create table Reserva(
    codigo_re int primary key auto_increment,
    fecha_re date not null,
    fecha_recogida_re date,
    estado_re varchar(20) not null,
    codigo_fund_re int not null,
    codigo_ofer_re int not null unique,
    foreign key(codigo_fund_re) references Fundacion(codigo_fu),
    foreign key(codigo_ofer_re) references Oferta(codigo_of)
);
