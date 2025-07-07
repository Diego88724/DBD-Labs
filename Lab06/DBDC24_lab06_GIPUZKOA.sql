----------------------------------------
--
-- DBD, Diseño de Bases de Datos
-- Lab06. Bases de Datos Distribuidas
-- 
-- File: DBDC24_lab6_GIPUZKOA.sql
-- Author: Diego Fernandez


DROP TABLE NPELICULAS;
DROP TABLE NACTOR;
DROP DATABASE LINK ARABA;


CREATE TABLE NPELICULAS (COD NUMBER, TITULO VARCHAR2(20), DIRECTOR VARCHAR2(20), PRIMARY KEY (COD));
CREATE TABLE NACTOR (DNI NUMBER, NOMBRE VARCHAR2(20), PAIS VARCHAR2(20), PRIMARY KEY (DNI));

INSERT INTO NPELICULAS VALUES(1111,'Gran Torino','Clint Eastwood');
INSERT INTO NPELICULAS VALUES(1112,'Avatar','James Cameron');
INSERT INTO NPELICULAS VALUES(1113,'Los Increíbles','Brad Bird');
INSERT INTO NPELICULAS VALUES(1114,'True Grit','Henry Hathaway');

INSERT INTO NACTOR VALUES(111, 'Ignacio Zuloaga', 'Euskal Herria');
INSERT INTO NACTOR VALUES(112, 'Pablo Picasso', 'España');
INSERT INTO NACTOR VALUES(113, 'Vincent Van Gogh', 'Holanda');
INSERT INTO NACTOR VALUES(114, 'Claude Monet','Francia');
INSERT INTO NACTOR VALUES(115, 'Salvador Dalí', 'España');

COMMIT;

SELECT * FROM NACTOR;
SELECT * FROM NPELICULAS;


SELECT NAME,VALUE FROM V$PARAMETER WHERE NAME = 'global_names'

CREATE DATABASE LINK ARABA CONNECT TO DBDC24 IDENTIFIED BY DBDC24 
 USING '(DESCRIPTION = (ADDRESS = (PROTOCOL = TCP)
                      (HOST = dif-oracle-araba.ehu.es)
                      (PORT = 1522))
                      (CONNECT_DATA = (SID = ARABA)))'; 
                      


-- 4)
SELECT * FROM ESPECTACULO@ARABA;
                      







