
----------------------------------------
--
-- DBD, Diseño de Bases de Datos
-- Practica General
--
-- Author: Diego Fernandez, Manuel Gamero y Xuban Hoyos
--
-- Base de Datos - Orquesta
--
----------------------------------------




-- Borrado de informacion

DROP VIEW VISTA_MUSICO_INSTRUMENTO;
DROP VIEW VISTA_CONCIERTO_ASISTENTES; 
DROP VIEW VISTA_CONCIERTOS_PATROCINADORES;

ALTER TABLE P_Patrocinador DROP CONSTRAINT CHECK_NOMBRE_LONGITUD_CANTIDAD;
ALTER TABLE P_Entrada DROP CONSTRAINT CHECK_PRECIO;
ALTER TABLE P_Concierto DROP CONSTRAINT CHECK_DURACION_MAXIMA;

DROP TRIGGER ACTUALIZAR_PATROCINADOR;
DROP TRIGGER BOQUILLA_DEFAULT;
DROP TRIGGER REGISTRAR_MUSICO_EN_CONCIERTO;


DROP TABLE P_Publico CASCADE CONSTRAINTS;
DROP TABLE P_Musico CASCADE CONSTRAINTS;
DROP TABLE P_Instrumento CASCADE CONSTRAINTS;
DROP TABLE P_Concierto CASCADE CONSTRAINTS;
DROP TABLE P_Patrocinador CASCADE CONSTRAINTS;
DROP TABLE P_Entrada CASCADE CONSTRAINTS;
DROP TABLE P_Viento CASCADE CONSTRAINTS;
DROP TABLE P_Percusion CASCADE CONSTRAINTS;
DROP TABLE P_Cuerda CASCADE CONSTRAINTS;
DROP TABLE P_Empresa CASCADE CONSTRAINTS;
DROP TABLE P_Individual CASCADE CONSTRAINTS;
DROP TABLE P_Entrada_Normal CASCADE CONSTRAINTS;
DROP TABLE P_Entrada_VIP CASCADE CONSTRAINTS;
DROP TABLE P_Pista CASCADE CONSTRAINTS;
DROP TABLE P_Grada CASCADE CONSTRAINTS;
DROP TABLE P_Asiste CASCADE CONSTRAINTS;
DROP TABLE P_Toca_en CASCADE CONSTRAINTS;
DROP TABLE P_Patrocina CASCADE CONSTRAINTS;




-- Creacion de las tablas

CREATE TABLE P_Publico (
    DNI VARCHAR(10) PRIMARY KEY,
    Nombre VARCHAR(50),
    Apellido1 VARCHAR(50),
    Apellido2 VARCHAR(50),
    Direccion VARCHAR(100)
);

CREATE TABLE P_Musico (
    DNI VARCHAR(10) PRIMARY KEY,
    Nombre VARCHAR(50)
);

CREATE TABLE P_Instrumento (
    IDSerie VARCHAR(20) PRIMARY KEY,
    DNI VARCHAR(10),
    FOREIGN KEY (DNI) REFERENCES P_Musico(DNI)
);

CREATE TABLE P_Concierto (
    Lugar VARCHAR(100),
    Fecha DATE,
    Nombre VARCHAR(100),
    Duracion INT,
    PRIMARY KEY (Lugar, Fecha)
);

CREATE TABLE P_Patrocinador (
    Nombre VARCHAR(100) PRIMARY KEY,
    CantidadDinero DECIMAL(10, 2)
);

CREATE TABLE P_Entrada (
    Lugar VARCHAR(100),
    Fecha DATE,
    DNI VARCHAR(10),
    NumAsiento INT,
    Precio DECIMAL(5, 2),
    PRIMARY KEY (Lugar, Fecha, DNI, NumAsiento),
    FOREIGN KEY (Lugar, Fecha) REFERENCES P_Concierto(Lugar, Fecha),
    FOREIGN KEY (DNI) REFERENCES P_Publico(DNI)
);

CREATE TABLE P_Viento (
    IDSerie VARCHAR(20) PRIMARY KEY,
    NumAgujeros INT,
    TipoBoquilla VARCHAR(50),
    FOREIGN KEY (IDSerie) REFERENCES P_Instrumento(IDSerie)
);


CREATE TABLE P_Percusion (
    IDSerie VARCHAR(20) PRIMARY KEY,
    TipoPercusion VARCHAR(50),
    FOREIGN KEY (IDSerie) REFERENCES P_Instrumento(IDSerie)
);

CREATE TABLE P_Cuerda (
    IDSerie VARCHAR(20) PRIMARY KEY,
    NumCuerdas INT,
    MaterialCuerdas VARCHAR(50),
    FOREIGN KEY (IDSerie) REFERENCES P_Instrumento(IDSerie)
);

CREATE TABLE P_Empresa (
    CIF VARCHAR(20) PRIMARY KEY,
    Nombre VARCHAR(100),
    Sector VARCHAR(50),
    FOREIGN KEY (Nombre) REFERENCES P_Patrocinador(Nombre)
);

CREATE TABLE P_Individual (
    DNI VARCHAR(10) PRIMARY KEY,
    Nombre VARCHAR(100),
    AreaTrabajo VARCHAR(50),
    FOREIGN KEY (Nombre) REFERENCES P_Patrocinador(Nombre)
);

CREATE TABLE P_Entrada_Normal (
    Lugar VARCHAR(100),
    Fecha DATE,
    DNI VARCHAR(10),
    NumAsiento INT,
    PRIMARY KEY (Lugar, Fecha, DNI, NumAsiento),
    FOREIGN KEY (Lugar, Fecha, DNI, NumAsiento) REFERENCES P_Entrada(Lugar, Fecha, DNI, NumAsiento)
);

CREATE TABLE P_Entrada_VIP (
    Lugar VARCHAR(100),
    Fecha DATE,
    DNI VARCHAR(10),
    NumAsiento INT,
    NumCopas INT,
    NumPlazaParking INT,
    Zona VARCHAR(50),
    PRIMARY KEY (Lugar, Fecha, DNI, NumAsiento),
    FOREIGN KEY (Lugar, Fecha, DNI, NumAsiento) REFERENCES P_Entrada(Lugar, Fecha, DNI, NumAsiento)
);

CREATE TABLE P_Pista (
    Lugar VARCHAR(100),
    Fecha DATE,
    DNI VARCHAR(10),
    NumAsiento INT,
    NumPista INT,
    PRIMARY KEY (Lugar, Fecha, DNI, NumAsiento),
    FOREIGN KEY (Lugar, Fecha, DNI, NumAsiento) REFERENCES P_Entrada(Lugar, Fecha, DNI, NumAsiento)
);

CREATE TABLE P_Grada (
    Lugar VARCHAR(100),
    Fecha DATE,
    DNI VARCHAR(10),
    NumAsiento INT,
    IdGrada VARCHAR(20),
    PRIMARY KEY (Lugar, Fecha, DNI, NumAsiento),
    FOREIGN KEY (Lugar, Fecha, DNI, NumAsiento) REFERENCES P_Entrada(Lugar, Fecha, DNI, NumAsiento)
);


CREATE TABLE P_Asiste (
    Lugar VARCHAR(100),
    Fecha DATE,
    DNI VARCHAR(10),
    PRIMARY KEY (Lugar, Fecha, DNI),
    FOREIGN KEY (Lugar, Fecha) REFERENCES P_Concierto(Lugar, Fecha),
    FOREIGN KEY (DNI) REFERENCES P_Publico(DNI)
);

CREATE TABLE P_Toca_en (
    DNI VARCHAR(10),
    Lugar VARCHAR(100),
    Fecha DATE,
    PRIMARY KEY (DNI, Lugar, Fecha),
    FOREIGN KEY (DNI) REFERENCES P_Musico(DNI),
    FOREIGN KEY (Lugar, Fecha) REFERENCES P_Concierto(Lugar, Fecha)
);

CREATE TABLE P_Patrocina (
    DNI VARCHAR(10),
    Lugar VARCHAR(100),
    Fecha DATE,
    Nombre VARCHAR(100),
    PRIMARY KEY (DNI, Lugar, Fecha, Nombre),
    FOREIGN KEY (DNI) REFERENCES P_Musico(DNI),
    FOREIGN KEY (Lugar, Fecha) REFERENCES P_Concierto(Lugar, Fecha),
    FOREIGN KEY (Nombre) REFERENCES P_Patrocinador(Nombre)
);




-- Insercion de datos

INSERT INTO P_Publico VALUES ('12345678A', 'Juan', 'Pérez', 'Gómez', 'Calle Mayor 1');
INSERT INTO P_Publico VALUES ('23456789B', 'María', 'López', 'Martínez', 'Avenida Central 10');
INSERT INTO P_Publico VALUES ('34567890C', 'Pedro', 'García', 'Hernández', 'Plaza del Sol 3');
INSERT INTO P_Publico VALUES ('45678901D', 'Laura', 'Fernández', 'Ruiz', 'Calle Luna 5');
INSERT INTO P_Publico VALUES ('56789012E', 'Carlos', 'Sánchez', 'Díaz', 'Camino Verde 7');


INSERT INTO P_Musico VALUES ('87654321B', 'Carlos');
INSERT INTO P_Musico VALUES ('98765432C', 'Lucía');
INSERT INTO P_Musico VALUES ('76543210A', 'Miguel');
INSERT INTO P_Musico VALUES ('65432109D', 'Ana');
INSERT INTO P_Musico VALUES ('54321098E', 'Javier');


INSERT INTO P_Instrumento VALUES ('I001', '87654321B');
INSERT INTO P_Instrumento VALUES ('I002', '98765432C');
INSERT INTO P_Instrumento VALUES ('I003', '76543210A');
INSERT INTO P_Instrumento VALUES ('I004', '65432109D');
INSERT INTO P_Instrumento VALUES ('I005', '54321098E');


INSERT INTO P_Concierto VALUES ('Auditorio Nacional', '01-12-2024', 'Concierto de Año Nuevo', 120);
INSERT INTO P_Concierto VALUES ('Teatro Real', '15-11-2024', 'Ópera Clásica', 150);
INSERT INTO P_Concierto VALUES ('Parque Central', '10-10-2024', 'Festival de Música', 180);
INSERT INTO P_Concierto VALUES ('Sala Mozart', '20-09-2024', 'Recital de Piano', 90);
INSERT INTO P_Concierto VALUES ('Palacio de Congresos', '25-08-2024', 'Concierto Pop', 100);


INSERT INTO P_Patrocinador VALUES ('Patrocinador S.A.', 5000);
INSERT INTO P_Patrocinador VALUES ('Música y Arte Ltd.', 8000);
INSERT INTO P_Patrocinador VALUES ('Festival Corp.', 10000);
INSERT INTO P_Patrocinador VALUES ('Cultura Viva', 3000);
INSERT INTO P_Patrocinador VALUES ('Eventos Globales', 7000);


INSERT INTO P_Entrada VALUES ('Auditorio Nacional', '01-12-2024', '12345678A', 1, 50.00);
INSERT INTO P_Entrada VALUES ('Teatro Real', '15-11-2024', '23456789B', 2, 70.00);
INSERT INTO P_Entrada VALUES ('Parque Central', '10-10-2024', '34567890C', 3, 30.00);
INSERT INTO P_Entrada VALUES ('Sala Mozart', '20-09-2024', '45678901D', 4, 40.00);
INSERT INTO P_Entrada VALUES ('Palacio de Congresos', '25-08-2024', '56789012E', 5, 60.00);


INSERT INTO P_Viento VALUES ('I001', 8, 'Clásica');
INSERT INTO P_Viento VALUES ('I002', 6, 'Moderna');
INSERT INTO P_Viento VALUES ('I003', 10, 'Barroca');
INSERT INTO P_Viento VALUES ('I004', 7, 'Jazz');
INSERT INTO P_Viento VALUES ('I005', 9, 'Folk');


INSERT INTO P_Percusion VALUES ('I002', 'Batería');
INSERT INTO P_Percusion VALUES ('I003', 'Timbales');
INSERT INTO P_Percusion VALUES ('I004', 'Conga');
INSERT INTO P_Percusion VALUES ('I005', 'Xilófono');
INSERT INTO P_Percusion VALUES ('I001', 'Bongos');


INSERT INTO P_Cuerda VALUES ('I003', 4, 'Nylon');
INSERT INTO P_Cuerda VALUES ('I004', 6, 'Acero');
INSERT INTO P_Cuerda VALUES ('I005', 12, 'Carbono');
INSERT INTO P_Cuerda VALUES ('I001', 4, 'Metal');
INSERT INTO P_Cuerda VALUES ('I002', 8, 'Tripa');


INSERT INTO P_Empresa VALUES ('CIF001', 'Patrocinador S.A.', 'Entretenimiento');
INSERT INTO P_Empresa VALUES ('CIF002', 'Música y Arte Ltd.', 'Arte');
INSERT INTO P_Empresa VALUES ('CIF003', 'Festival Corp.', 'Eventos');
INSERT INTO P_Empresa VALUES ('CIF004', 'Cultura Viva', 'Cultura');
INSERT INTO P_Empresa VALUES ('CIF005', 'Eventos Globales', 'Corporativo');


INSERT INTO P_Individual VALUES ('11111111A', 'Patrocinador S.A.', 'Gestión Cultural');
INSERT INTO P_Individual VALUES ('22222222B', 'Música y Arte Ltd.', 'Producción');
INSERT INTO P_Individual VALUES ('33333333C', 'Festival Corp.', 'Organización');
INSERT INTO P_Individual VALUES ('44444444D', 'Cultura Viva', 'Divulgación');
INSERT INTO P_Individual VALUES ('55555555E', 'Eventos Globales', 'Marketing');


INSERT INTO P_Entrada_Normal VALUES ('Auditorio Nacional', '01-12-2024', '12345678A', 1);
INSERT INTO P_Entrada_Normal VALUES ('Teatro Real', '15-11-2024', '23456789B', 2);
INSERT INTO P_Entrada_Normal VALUES ('Parque Central', '10-10-2024', '34567890C', 3);
INSERT INTO P_Entrada_Normal VALUES ('Sala Mozart', '20-09-2024', '45678901D', 4);
INSERT INTO P_Entrada_Normal VALUES ('Palacio de Congresos', '25-08-2024', '56789012E', 5);


INSERT INTO P_Entrada_VIP VALUES ('Auditorio Nacional', '01-12-2024', '12345678A', 1, 2, 1, 'Zona A');
INSERT INTO P_Entrada_VIP VALUES ('Teatro Real', '15-11-2024', '23456789B', 2, 3, 2, 'Zona B');
INSERT INTO P_Entrada_VIP VALUES ('Parque Central', '10-10-2024', '34567890C', 3, 1, 1, 'Zona C');
INSERT INTO P_Entrada_VIP VALUES ('Sala Mozart', '20-09-2024', '45678901D', 4, 4, 2, 'Zona D');
INSERT INTO P_Entrada_VIP VALUES ('Palacio de Congresos', '25-08-2024', '56789012E', 5, 2, 1, 'Zona E');


INSERT INTO P_Pista VALUES ('Auditorio Nacional', '01-12-2024', '12345678A', 1, 101);
INSERT INTO P_Pista VALUES ('Teatro Real', '15-11-2024', '23456789B', 2, 102);
INSERT INTO P_Pista VALUES ('Parque Central', '10-10-2024', '34567890C', 3, 103);
INSERT INTO P_Pista VALUES ('Sala Mozart', '20-09-2024', '45678901D', 4, 104);
INSERT INTO P_Pista VALUES ('Palacio de Congresos', '25-08-2024', '56789012E', 5, 105);


INSERT INTO P_Grada VALUES ('Auditorio Nacional', '01-12-2024', '12345678A', 1, 'G01');
INSERT INTO P_Grada VALUES ('Teatro Real', '15-11-2024', '23456789B', 2, 'G02');
INSERT INTO P_Grada VALUES ('Parque Central', '10-10-2024', '34567890C', 3, 'G03');
INSERT INTO P_Grada VALUES ('Sala Mozart', '20-09-2024', '45678901D', 4, 'G04');
INSERT INTO P_Grada VALUES ('Palacio de Congresos', '25-08-2024', '56789012E', 5, 'G05');


INSERT INTO P_Asiste VALUES ('Auditorio Nacional', '01-12-2024', '12345678A');
INSERT INTO P_Asiste VALUES ('Teatro Real', '15-11-2024', '23456789B');
INSERT INTO P_Asiste VALUES ('Sala Mozart', '20-09-2024', '34567890C');


INSERT INTO P_Toca_en VALUES ('87654321B', 'Auditorio Nacional', '01-12-2024');
INSERT INTO P_Toca_en VALUES ('98765432C', 'Teatro Real', '15-11-2024');
INSERT INTO P_Toca_en VALUES ('76543210A', 'Sala Mozart', '20-09-2024');


INSERT INTO P_Patrocina VALUES ('87654321B', 'Auditorio Nacional', '01-12-2024', 'Patrocinador S.A.');
INSERT INTO P_Patrocina VALUES ('98765432C', 'Teatro Real', '15-11-2024', 'Cultura Viva');
INSERT INTO P_Patrocina VALUES ('76543210A', 'Sala Mozart', '20-09-2024', 'Festival Corp.');





----------
-- VISTAS
----------

--1) vista que muestra el identificador del instrumento que toca cada musico

CREATE VIEW VISTA_MUSICO_INSTRUMENTO AS
SELECT M.DNI AS DNI_Musico, M.Nombre AS Nombre_Musico, I.IDSerie AS ID_Instrumento
FROM P_Musico M LEFT JOIN P_Instrumento I ON M.DNI=I.DNI;

SELECT * FROM VISTA_MUSICO_INSTRUMENTO;
SELECT * FROM P_Musico;
SELECT * FROM P_Instrumento;


-- 2) vista que muestra los conciertos junto con los asistentes que compraron entradas.

CREATE VIEW VISTA_CONCIERTO_ASISTENTES AS
SELECT C.Lugar, C.Fecha, C.Nombre AS NombreConcierto, P.Nombre AS NombreAsistente, P.Apellido1, P.Apellido2
FROM P_Concierto C
JOIN P_Entrada E ON C.Lugar = E.Lugar AND C.Fecha = E.Fecha
JOIN P_Publico P ON E.DNI = P.DNI;

SELECT * FROM VISTA_CONCIERTO_ASISTENTES;
SELECT * FROM P_Concierto;
SELECT * FROM P_Entrada;
SELECT * FROM P_Publico;


-- 3) Vista que muestra los conciertos junto a sus patrocinadores

CREATE VIEW VISTA_CONCIERTOS_PATROCINADORES AS
SELECT P_Concierto.Nombre AS Concierto, P_Patrocinador.Nombre AS Patrocinador
FROM P_Patrocina
JOIN P_Concierto ON P_Patrocina.Lugar = P_Concierto.Lugar AND P_Patrocina.Fecha = P_Concierto.Fecha
JOIN P_Patrocinador ON P_Patrocina.Nombre = P_Patrocinador.Nombre;


SELECT * FROM VISTA_CONCIERTOS_PATROCINADORES;
SELECT * FROM P_Concierto;
SELECT * FROM P_Patrocinador;
SELECT * FROM P_Patrocina;


---------------------------
-- RESTRICCIONES DE INTEGRIDAD
---------------------------

-- 1) Los patrocinadores cuyo nombre tengan más de 7 letras, deberan tener una cantidad de dinero mínima de 1000

ALTER TABLE P_Patrocinador
ADD CONSTRAINT CHECK_NOMBRE_LONGITUD_CANTIDAD
CHECK (LENGTH(Nombre) <= 7 OR CantidadDinero >= 1000);

SELECT * FROM P_Patrocinador;
INSERT INTO P_Patrocinador VALUES ('EventoTop', 2000);
INSERT INTO P_Patrocinador VALUES ('EventosGlobales', 900);
--ORA-02290: restricción de control (DBDC24.CHECK_NOMBRE_LONGITUD_CANTIDAD) violada

-- 2) Restriccion para evitar que el precio de las entradas sea negativo

ALTER TABLE P_Entrada
ADD CONSTRAINT CHECK_PRECIO 
CHECK (Precio >= 0);

SELECT * FROM P_Entrada;

UPDATE P_Entrada 
SET Precio = -1
WHERE P_Entrada.Lugar = 'Sala Mozart';
-- ORA-02290: restricción de control (DBDC24.CHECK_PRECIO) violada


-- 3) Restriccion para que conciertos no duren mas de 24 horas
-- 24h -> 1440 mins
ALTER TABLE P_Concierto
ADD CONSTRAINT CHECK_DURACION_MAXIMA CHECK (Duracion <= 1440);

SELECT * FROM P_Concierto;

UPDATE P_Concierto 
SET Duracion = 1500
WHERE P_Concierto.Nombre = 'Concierto Pop';
-- ORA-02290: restricción de control (DBDC24.CHECK_DURACION_MAXIMA) violada

-------------
-- DISPARADORES
-------------

-- 1) Disparador con que el patrocinador cuyo nombre coincide con el nombre del concierto, 
-- aumentará su cantidad de dinero en 50 por cada vez que se actualice o inserte una entrada nueva.

CREATE OR REPLACE TRIGGER ACTUALIZAR_PATROCINADOR
AFTER INSERT OR UPDATE ON P_Entrada
FOR EACH ROW
BEGIN
    UPDATE P_Patrocinador
    SET CantidadDinero = CantidadDinero + 50
    WHERE Nombre = (
        SELECT Nombre
        FROM P_Concierto
        WHERE Lugar = :NEW.Lugar AND Fecha = :NEW.Fecha
    );
END;
/

SELECT * FROM P_Entrada;
SELECT * FROM P_Concierto;
SELECT * FROM P_Patrocinador;
INSERT INTO P_Concierto VALUES ('Parque Central', '10-02-2024', 'Concierto Genérico', 90);
INSERT INTO P_Patrocinador VALUES ('Concierto Genérico', 1000);
INSERT INTO P_Entrada VALUES ('Parque Central', '10-02-2024', '12345678A', 1, 50.00);
SELECT * FROM P_Patrocinador;


-- 2) Disparador para asignar automáticamente un tipo de boquilla 
-- si no se especifica en instrumentos de viento

CREATE TRIGGER BOQUILLA_DEFAULT
BEFORE INSERT ON P_Viento
FOR EACH ROW
BEGIN
    IF :NEW.TipoBoquilla IS NULL THEN
        :NEW.TipoBoquilla := 'Estándar';
    END IF;
END;
/

SELECT * FROM P_Viento;
DELETE FROM P_Viento WHERE IDSerie = 'I005';
SELECT * FROM P_Viento;
INSERT INTO P_Viento VALUES ('I005', 4, NULL);
SELECT * FROM P_Viento;


-- 3) disparador asegura que cada músico tenga un registro en el concierto 'Auditorio Nacional'

CREATE OR REPLACE TRIGGER REGISTRAR_MUSICO_EN_CONCIERTO
AFTER INSERT ON P_Musico
FOR EACH ROW
BEGIN
    INSERT INTO P_Toca_en (DNI, Lugar, Fecha)
    VALUES (:NEW.DNI, 'Auditorio Nacional', '01-12-2024');
END;
/


SELECT * FROM P_Toca_en;
INSERT INTO P_Musico (DNI, Nombre) VALUES ('98746392Y', 'Rafael Gonzalez');
SELECT * FROM P_Toca_en;

