
----------------------------------------
--
-- DBD, Diseño de Bases de Datos
-- Lab02. Vistas en SQL
--
-- Author: Diego Fernandez



DROP VIEW POST80;
DROP VIEW VISTA4;
DROP VIEW VISTA5;
DROP VIEW VISTA8;
DROP VIEW VISTA9;
DROP VIEW VISTAACTORES;

DELETE FROM PELIS;
DELETE FROM CRITICOCINE;
DELETE FROM VALORACION;

DROP TABLE PELIS;
DROP TABLE CRITICOCINE;
DROP TABLE VALORACION;

CREATE TABLE PELIS (PID Number, Titulo varchar2(20), Año Number, Director varchar2(20), primary key (PID));
CREATE TABLE CRITICOCINE (CID Number , Nombre varchar2(20), primary key (CID));
CREATE TABLE VALORACION (PID Number, CID Number, Puntuacion Number, Fecha Date , Primary key (PID,CID), Foreign key (PID) REFERENCES PELIS(PID), Foreign Key (CID) REFERENCES CRITICOCINE(CID));


INSERT INTO PELIS (pid, Titulo, año, Director) VALUES (111, 'La Naranja mecanica', 1971, 'Stanley Kubrick');
INSERT INTO PELIS (pid, Titulo, año, Director) VALUES (222, 'Amélie', 2001, 'Jean-Pierre Jeunet');
INSERT INTO PELIS (pid, Titulo, año, Director) VALUES (333, 'El indomable Will', 1997, 'Gu Van Sant');
INSERT INTO PELIS (pid, Titulo, año, Director) VALUES (444, 'Joker', 2019, 'Todd Phillips');
INSERT INTO PELIS (pid, Titulo, año, Director) VALUES (555, 'Batman', 1989, 'Tim Burton');
INSERT INTO PELIS (pid, Titulo, año, Director) VALUES (666, 'Batman', 1992, 'Tim Burton');
INSERT INTO PELIS (pid, Titulo, año, Director) VALUES (777, 'Batman', 2005, 'Christopher Nolan');

INSERT INTO CRITICOCINE (cid, nombre) VALUES (123, 'Carlos Aguilar');
INSERT INTO CRITICOCINE (cid, nombre) VALUES (234, 'María Guerra');
INSERT INTO CRITICOCINE (cid, nombre) VALUES (345, 'Marcial Cantero');
INSERT INTO CRITICOCINE (cid, nombre) VALUES (456, 'Estefanía Muñiz');

INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (111, 123, 7, '1-1-1968');
INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (111, 234, 5, '1-1-1969');
INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (222, 345, 6, '10-10-2001');
INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (222, 456, 9, '12-12-2001');
INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (333, 123, 7, '1-6-1997');
INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (333, 456, 10, '1-7-1998');
INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (333, 234, 8, '1-6-1997');
INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (333, 345, 9, '1-7-1998');
INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (444, 234, 9, '8-8-2019');
INSERT INTO VALORACION (pid, cid, puntuacion, fecha) VALUES (444, 345, 6, '2-2-2020');

COMMIT;




--2)
CREATE VIEW VISTA2 AS
SELECT Titulo, Nombre, Puntuacion
FROM (PELIS P INNER JOIN VALORACION v ON P.pid= V.pid) INNER JOIN CRITICOCINE c ON v.CID=C.CID
;

SELECT * FROM VISTA2


--3)
SELECT MAX(PUNTUACION)
FROM VISTA2 INNER JOIN PELIS ON PELIS.TITULO = VISTA2.TITULO
WHERE PELIS.PID = 333
;


--4)

CREATE VIEW VISTA4 AS
SELECT Titulo, COUNT(*) AS numtuplas, AVG(Puntuacion) AS media
FROM VISTA2
GROUP BY Titulo
;


SELECT * FROM VISTA4;


--5)
CREATE VIEW VISTA5 AS
SELECT CID, MAX(Puntuacion) AS MAXIMO
FROM VALORACION
WHERE Fecha >= (SYSDATE - INTERVAL '10' YEAR)
GROUP BY CID
ORDER BY MAXIMO DESC
;


SELECT * FROM VISTA5;


--6)

CREATE VIEW POST80 AS
SELECT Titulo, Año
FROM PELIS 
WHERE Año > 1980
;

SELECT * FROM POST80;



--7)
-- añadir
INSERT INTO POST80
VALUES('Avatar', '2012');

SELECT * FROM POST80;

--borrar
DELETE FROM POST80
WHERE POST80.Titulo = 'Joker';
	
SELECT * FROM POST80;


--actualizar
UPDATE POST80
SET Año = 1970
WHERE POST80.Titulo = 'Joker';
	
SELECT * FROM POST80;

SELECT * FROM PELIS;


--8)
CREATE VIEW VISTA8 AS
SELECT DISTINCT Titulo
FROM PELIS
;

SELECT * FROM VISTA8;

UPDATE VISTA8
SET Titulo = 'Hannibal'
WHERE Titulo = 'Batman'
;
-- no deja



--9
CREATE VIEW VISTA9 AS
SELECT PID, Titulo, Año
FROM PELIS
WHERE Año > 1980
;

SELECT * FROM VISTA9;

--a
INSERT INTO VISTA9 VALUES('999', 'Crimen y Castigo', '1970');

SELECT * FROM VISTA9;

SELECT * FROM PELIS;


--b
DROP VIEW VISTA9;

CREATE VIEW VISTA9 AS
SELECT PID, Titulo, Año
FROM PELIS
WHERE Año > 1980 WITH CHECK OPTION
;

SELECT * FROM VISTA9;

--c
INSERT INTO VISTA9 VALUES('888', 'La Matanza de Texas', '1970');



--10
--a
INSERT INTO VISTA2 VALUES ('Hannibal', 'Diego Fernandez', '8');

SELECT * FROM VISTA2;

SELECT * FROM PELIS;

SELECT * FROM CRITICOCINE;

SELECT * FROM VALORACION;

--b
DELETE FROM VISTA2
WHERE Titulo = 'La Naranja mecanica' AND Nombre = 'Carlos Aguilar'
;

SELECT * FROM VISTA2;

SELECT * FROM PELIS;

SELECT * FROM CRITICOCINE;

SELECT * FROM VALORACION;

--c
UPDATE VISTA2 
SET Puntuacion = 10
WHERE Titulo = 'Joker'
AND Nombre = 'Marcial Cantero'
;

SELECT * FROM VISTA2;

SELECT * FROM PELIS;

SELECT * FROM CRITICOCINE;

SELECT * FROM VALORACION;



--11
--a
INSERT INTO VISTA5 VALUES ('724','8');

SELECT * FROM VISTA5;

SELECT * FROM VALORACION;

--b
DELETE FROM VISTA5
WHERE CID = '345' AND Maximo = '10'
;

SELECT * FROM VISTA5;

SELECT * FROM VALORACION;

--c
UPDATE VISTA5 
SET Maximo = 8
WHERE CID = '234'
;

SELECT * FROM VISTA5;

SELECT * FROM VALORACION;


--12
DROP VIEW POST80;

CREATE VIEW POST80 AS
SELECT Titulo, Año
FROM PELIS
WHERE Año > 1980 WITH READ ONLY;

SELECT * FROM POST80;

INSERT INTO POST80 VALUES ('Bohemian Rhapsody', '2018');

SELECT * FROM POST80;

--13
DROP VIEW VISTA2 CASCADE CONSTRAINTS;
DROP VIEW VISTA2;


