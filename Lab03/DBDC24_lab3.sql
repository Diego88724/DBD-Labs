----------------------------------------
--
-- DBD, Diseño de Bases de Datos
-- Lab03. Restricciones de Integridad
--
-- Author: Diego Fernandez

ALTER TABLE CUADRO DROP CONSTRAINT ESTILO_CUADRO;
ALTER TABLE PINTORES DROP CONSTRAINT FECHA_VALIDA;
ALTER TABLE CUADRO DROP CONSTRAINT CODPINTOR_OLEO;
ALTER TABLE CUADRO DROP CONSTRAINT DELETE_CASCADE; 
ALTER TABLE CUADRO DROP CONSTRAINT TECNICA_PLASTICA; 
ALTER TABLE PINTORES DROP CONSTRAINT NACIONALIDAD_ALEMANA;
ALTER TABLE PINTORES DROP CONSTRAINT COD_PINTOR;


DELETE FROM CUADRO;
DELETE FROM PINTORES;
DROP TABLE CUADRO;
DROP TABLE PINTORES;

CREATE TABLE PINTORES (codpintor number primary key, nombre varchar2(20), nomartistico varchar2(20), nacionalidad varchar2(10), fechanac date, fechafalle date);
CREATE TABLE CUADRO (titulo varchar2(20), codpintor number REFERENCES PINTORES (codpintor), fecha date, tecnica varchar2(10), estilo varchar2(10), primary key (titulo,codpintor));

COMMIT;



-- 2)
-- NO CUMPLEN R.I:
INSERT INTO PINTORES
VALUES(
        NULL,
        'Nombre1',
        'Artistico1',
        'Nacional1',
        DATE '1870-10-22',
        '1945-12-12'
);
-- ORA-01400: no se puede realizar una inserción NULL en ("DBDC24"."PINTORES"."CODPINTOR")

INSERT INTO CUADRO
VALUES(
        'Cuadro1',
        NULL,
        DATE '1887-03-26',
        'Tecnica1',
        'Retrato'
    );
-- ORA-02291: restricción de integridad (DBDC24.SYS_C0065214) violada - clave principal no encontrada


-- CUMPLEN R.I:

INSERT INTO PINTORES VALUES(1,'Claude Monet','Claude Monet','Frances','14-11-1840','05-12-1926');   
INSERT INTO PINTORES VALUES(2,'Antoni Clavé','Antoni Clavé','Español','05-04-1913','05-08-2005');  
INSERT INTO PINTORES VALUES(3,'Pablo Picasso','Picasso','Español','01-01-1850','01-01-1973');  

SELECT * FROM PINTORES;
    

INSERT INTO CUADRO VALUES('Mujer con sombrilla',1,'20-05-1875','Oleo','Clasico');
INSERT INTO CUADRO VALUES('Amapolas',1,'20-05-1873','Oleo','Clasico');
INSERT INTO CUADRO VALUES('Water Lilies',1,'20-05-1919','Oleo','Moderno');
INSERT INTO CUADRO VALUES('Feuilles',2,'20-05-1975','Oleo','Clasico');
INSERT INTO CUADRO VALUES('El sueño',3,'20-05-1932','Oleo','Moderno');

SELECT * FROM CUADRO;



-- 3)
ALTER TABLE CUADRO
ADD CONSTRAINT ESTILO_CUADRO 
	CHECK (ESTILO IN ('MODERNO', 'CLASICO', 'clasico', 'moderno', 'Moderno', 'Clasico'));
    
    
INSERT INTO CUADRO VALUES('Cuadro9', 5, DATE '1931-02-14', 'Tecnica3', 'Surreal');
-- ORA-02290: restricción de control (DBDC24.ESTILO_CUADRO) violada


-- 4)

DELETE FROM PINTORES WHERE Nombre = 'Leonardo Da Vinci'; 

SELECT * FROM PINTORES;

ALTER TABLE PINTORES
ADD CONSTRAINT FECHA_VALIDA 
	CHECK ((FECHANAC BETWEEN '01-JAN-1800' AND '31-DEC-1850') OR 
    (FECHANAC BETWEEN '01-JAN-1900' AND '31-DEC-2000'));
       

INSERT INTO PINTORES VALUES(4, 'Nombre4', 'Artistico4', 'Nacional4', DATE '1875-05-30', DATE '1920-11-23');
-- ORA-02290: restricción de control (DBDC24.FECHA_VALIDA) violada



-- 5)


SELECT * 
FROM CUADRO 
WHERE CODPINTOR = 3 AND TECNICA <> 'Oleo';


ALTER TABLE CUADRO
ADD CONSTRAINT CODPINTOR_OLEO 
	CHECK (NOT ((CODPINTOR = 3) AND NOT (TECNICA = 'Oleo')));
    
SELECT * FROM CUADRO;

INSERT INTO CUADRO VALUES('Cuadro16', 3, '21-02-1921', 'Tecnica6', 'Moderno');
-- ORA-02290: restricción de control (DBDC24.CODPINTOR_OLEO) violada



-- 6)

-- (solo, si existe)
ALTER TABLE CUADRO DROP CONSTRAINT SYS_C0035331; 


ALTER TABLE CUADRO
ADD CONSTRAINT DELETE_CASCADE 
    FOREIGN KEY (CODPINTOR) REFERENCES PINTORES (CODPINTOR) 
    ON DELETE CASCADE;
    
    
SELECT * FROM PINTORES;
SELECT * FROM CUADRO;

DELETE FROM PINTORES WHERE CODPINTOR = 1;

SELECT * FROM PINTORES;
SELECT * FROM CUADRO;


INSERT INTO PINTORES VALUES(1,'Claude Monet','Claude Monet','Frances','14-11-1840','05-12-1926');  
INSERT INTO CUADRO VALUES('Mujer con sombrilla',1,'20-05-1875','Oleo','Clasico');
INSERT INTO CUADRO VALUES('Amapolas',1,'20-05-1873','Oleo','Clasico');
INSERT INTO CUADRO VALUES('Water Lilies',1,'20-05-1919','Oleo','Moderno');



-- 7)

INSERT INTO CUADRO VALUES('Cuadro5', 2, '14-02-1934', 'Plastica', 'Moderno');

ALTER TABLE CUADRO
ADD CONSTRAINT TECNICA_PLASTICA 
    CHECK (TECNICA IN ('PLASTICA', 'Plastica', 'plastica'));
-- no deja
-- ORA-02293: no se puede validar (DBDC24.TECNICA_PLASTICA) - restricción de control violada

SELECT * FROM CUADRO;


-- 8)
ALTER TABLE PINTORES
ADD CONSTRAINT NACIONALIDAD_ALEMANA 
    CHECK (NACIONALIDAD IN ('Aleman', 'aleman', 'ALEMAN', 'Alemana', 'alemana', 'ALEMANA')) ENABLE NOVALIDATE;
    
    
INSERT INTO PINTORES VALUES(4, 'Nombre4', 'Artistico4', 'Nacional4', '20-06-1945', '10-04-2001');
-- ORA-02290: restricción de control (DBDC24.NACIONALIDAD_ALEMANA) violada
INSERT INTO PINTORES VALUES(4, 'Nombre4', 'Artistico4', 'Aleman', '20-06-1945', '10-04-2001');
-- bien


-- 9)

ALTER TABLE CUADRO 
DISABLE CONSTRAINT ESTILO_CUADRO;

INSERT INTO CUADRO VALUES('Mi Cuadro',1,'20-05-1919','Oleo','Otro');


-- 10)

ALTER TABLE PINTORES
ADD CONSTRAINT COD_PINTOR 
	CHECK (CODPINTOR BETWEEN 1 AND 100) DEFERRABLE INITIALLY DEFERRED ENABLE NOVALIDATE;
    
SET CONSTRAINT COD_PINTOR IMMEDIATE;    

SELECT * FROM PINTORES;
INSERT INTO PINTORES VALUES(55, 'Nombre5', 'Artistico5', 'Aleman', '20-06-1945', '10-04-2001');
-- bien
INSERT INTO PINTORES VALUES(999, 'Nombre5', 'Artistico5', 'Aleman', '20-06-1945', '10-04-2001');
-- ORA-02290: restricción de control (DBDC24.COD_PINTOR) violada

SELECT * FROM PINTORES;

COMMIT;

SELECT * FROM PINTORES;


-- 11)

ALTER TABLE PINTORES DROP CONSTRAINT NACIONALIDAD_ALEMANA;

ALTER TABLE PINTORES
ADD CONSTRAINT NACIONALIDAD_ALEMANA 
    CHECK (NACIONALIDAD IN ('Aleman', 'aleman', 'ALEMAN', 'Alemana', 'alemana', 'ALEMANA')) 
    DEFERRABLE INITIALLY DEFERRED ENABLE NOVALIDATE;

SELECT * FROM PINTORES;
INSERT INTO PINTORES VALUES (11, 'Luis', 'Artistico11', 'Aleman', '12-12-1997', '27-06-2020');
SELECT * FROM PINTORES;
COMMIT;
SELECT * FROM PINTORES;



-- 12)
ALTER SESSION SET CONSTRAINTS = DEFERRED;
ALTER SESSION SET CONSTRAINTS = IMMEDIATE;
