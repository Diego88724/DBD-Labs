-- LAB2 crear BBDD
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