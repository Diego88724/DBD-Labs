----------------------------------------
--
-- DBD, Diseño de Bases de Datos
-- Lab04. Disparadores (triggers)
--
-- Author: Diego Fernandez


DROP TRIGGER CONTROL_PRESUPUESTO;
DROP TRIGGER DNI_66;
DROP TRIGGER VERIFICAR_FECHA_CUADRO;
DROP TRIGGER LOGS_CAMBIO_SALARIO;
DROP TRIGGER BLOQUEAR_SALARIO_NOVIEMBRE;
DROP TRIGGER LIMITAR_EMPLEADOS;
DROP TRIGGER CONTAR_EMPLEADO_SUELDO_10K;
DROP TRIGGER VALOR_MINIMO; 
DROP TRIGGER NULL_TEST;

DROP TABLE DEPARTAMENTO CASCADE CONSTRAINTS;
DROP TABLE EMPLEADO CASCADE CONSTRAINTS;
DROP TABLE CAMBIOSALARIO_LOG CASCADE CONSTRAINTS;
DROP TABLE PRUEBA_ORDEN CASCADE CONSTRAINTS; 
DROP TABLE PRUEBA_NULL CASCADE CONSTRAINTS;

CREATE TABLE DEPARTAMENTO (Nombre varchar2(20), Presupuestopersonal number, primary key(Nombre)); 
CREATE TABLE EMPLEADO (DNI number, Salario number, suDpto varchar2(20) REFERENCES DEPARTAMENTO (nombre), categoria varchar2(20), primary key (DNI));

INSERT INTO DEPARTAMENTO VALUES ('Departamento 1', 0);
INSERT INTO DEPARTAMENTO VALUES ('Departamento 2', 0);
INSERT INTO DEPARTAMENTO VALUES ('Departamento 3', 0);
INSERT INTO DEPARTAMENTO VALUES ('Departamento 4', 0);
INSERT INTO DEPARTAMENTO VALUES ('Departamento 5', 0);

COMMIT;



--1)
CREATE OR REPLACE TRIGGER CONTROL_PRESUPUESTO
AFTER INSERT OR UPDATE OF SALARIO ON EMPLEADO
FOR EACH ROW
DECLARE
BEGIN 
    IF INSERTING THEN
        -- si se inserta un nuevo empleado, se suma su salario al presupuesto del departamento
        UPDATE DEPARTAMENTO
        SET Presupuestopersonal = PRESUPUESTOPERSONAL + :NEW.SALARIO
        WHERE Nombre = :NEW.suDpto;
    ELSE
        -- si se actualiza el salario de un empleado, se ajusta el presupuesto restando el antiguo y sumando el nuevo salario
        UPDATE DEPARTAMENTO
        SET PRESUPUESTOPERSONAL = PRESUPUESTOPERSONAL + :NEW.SALARIO - :OLD.SALARIO
        WHERE Nombre = :NEW.suDpto;
    END IF;
END;



SELECT * FROM DEPARTAMENTO WHERE NOMBRE = 'Departamento 1';

INSERT INTO EMPLEADO VALUES (1, 4300, 'Departamento 1', 'Categoria 1');
SELECT * FROM DEPARTAMENTO WHERE NOMBRE = 'Departamento 1';

UPDATE EMPLEADO SET SALARIO = SALARIO - 250 WHERE DNI = 1;
SELECT * FROM DEPARTAMENTO WHERE NOMBRE = 'Departamento 1';



ALTER TRIGGER CONTROL_PRESUPUESTO DISABLE;



-- 2)

--SELECT * FROM DEPARTAMENTO;
--SELECT * FROM EMPLEADO;

CREATE OR REPLACE TRIGGER DNI_66
AFTER INSERT OR UPDATE OF SALARIO ON EMPLEADO
REFERENCING NEW AS nuevo OLD AS antiguo
FOR EACH ROW
DECLARE
    existe NUMBER;
BEGIN
    IF INSERTING THEN
        IF :nuevo.DNI = 66 AND :nuevo.Salario = 0 THEN
            SELECT COUNT(*) INTO existe
            FROM DEPARTAMENTO
            WHERE Nombre = :nuevo.suDpto;

            IF existe = 0 THEN
                INSERT INTO DEPARTAMENTO (Nombre, Presupuestopersonal)
                VALUES (:nuevo.suDpto, 100000);
            END IF;

        ELSE
            UPDATE DEPARTAMENTO
            SET Presupuestopersonal = Presupuestopersonal + :nuevo.Salario
            WHERE Nombre = :nuevo.suDpto;
        END IF;

    ELSIF UPDATING THEN
        UPDATE DEPARTAMENTO
        SET Presupuestopersonal = Presupuestopersonal + :nuevo.Salario - :antiguo.Salario
        WHERE Nombre = :nuevo.suDpto;
    END IF;
END;



--DELETE FROM EMPLEADO WHERE DNI = 66;
INSERT INTO EMPLEADO VALUES(66, 0, 'Departamento 6', 'Categoria 2');
SELECT * FROM DEPARTAMENTO;


ALTER TRIGGER DNI_66 DISABLE;




-- 3)
SELECT * FROM CUADRO;
SELECT * FROM PINTORES;

CREATE OR REPLACE TRIGGER VERIFICAR_FECHA_CUADRO
BEFORE INSERT OR UPDATE OF fecha ON CUADRO
REFERENCING NEW AS nuevo
FOR EACH ROW
DECLARE
    v_fechanac PINTORES.fechanac%TYPE;
BEGIN
    -- obtener la fecha de nacimiento del pintor correspondiente
    SELECT fechanac INTO v_fechanac
    FROM PINTORES
    WHERE codpintor = :nuevo.codpintor;

    -- verificar que la fecha del cuadro sea posterior a la de nacimiento
    IF :nuevo.fecha <= v_fechanac THEN
        RAISE_APPLICATION_ERROR(-20001, 'La fecha del cuadro debe ser posterior a la fecha de nacimiento del pintor.');
    END IF;
END;


--DELETE FROM CUADRO WHERE TITULO = 'prueba';
INSERT INTO CUADRO VALUES ('prueba', 1, '01-01-1330', 'Oleo', 'realismo');
-- ORA-20001: La fecha del cuadro debe ser posterior a la fecha de nacimiento del pintor.

ALTER TRIGGER VERIFICAR_FECHA_CUADRO DISABLE;



-- 4)

CREATE TABLE CambioSalario_log (quien varchar2(20) not null, cuando date not null, dniEmpleado number not null, salarioAntes number, salariodespues number); 

CREATE OR REPLACE TRIGGER LOGS_CAMBIO_SALARIO
AFTER INSERT OR UPDATE OF salario ON EMPLEADO
REFERENCING NEW AS nuevo OLD AS antiguo
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        -- Nuevo empleado: salarioAntes es NULL
        INSERT INTO CambioSalario_log
        VALUES (USER, SYSDATE, :nuevo.DNI, NULL, :nuevo.Salario);
    ELSIF UPDATING THEN
        -- Modificacion: guardar antes y despues
        INSERT INTO CambioSalario_log
        VALUES (USER, SYSDATE, :nuevo.DNI, :antiguo.Salario, :nuevo.Salario);
    END IF;
END;



INSERT INTO EMPLEADO VALUES (5, 3000, 'Departamento 1', 'Categoria 1');
UPDATE EMPLEADO SET salario = 3500 WHERE DNI = 5;
SELECT * FROM CambioSalario_log;

ALTER TRIGGER LOGS_CAMBIO_SALARIO DISABLE;


-- 5)

CREATE OR REPLACE TRIGGER BLOQUEAR_SALARIO_NOVIEMBRE
BEFORE DELETE OR INSERT OR UPDATE OF salario ON EMPLEADO
FOR EACH ROW
BEGIN
    IF TO_CHAR(SYSDATE, 'MON') = 'NOV' THEN
        RAISE_APPLICATION_ERROR(-20002, 'No se permite actualizar el salario durante el mes de noviembre.');
    END IF;
END;



UPDATE EMPLEADO SET SALARIO = 0 WHERE DNI = 1;
INSERT INTO EMPLEADO VALUES (67, 2000, 'Departamento 2', 'Categoria 3');
-- ORA-20002: No se permite actualizar el salario durante el mes de noviembre.

ALTER TRIGGER BLOQUEAR_SALARIO_NOVIEMBRE DISABLE;





-- 6)

CREATE OR REPLACE TRIGGER LIMITAR_EMPLEADOS
BEFORE INSERT OR UPDATE OF suDpto ON EMPLEADO
REFERENCING NEW AS nuevo
FOR EACH ROW
DECLARE
    total_empleados NUMBER;
BEGIN
    -- Contar empleados actuales en el departamento de destino
    SELECT COUNT(*) INTO total_empleados
    FROM EMPLEADO
    WHERE suDpto = :nuevo.suDpto;

    
    IF total_empleados >= 3 THEN
      RAISE_APPLICATION_ERROR(-20003, 'Un departamento no puede tener más de 3 empleados.');
    END IF;
END;

SELECT * FROM EMPLEADO;
INSERT INTO EMPLEADO VALUES (6, 2000, 'Departamento 3', 'Categoria 3');
INSERT INTO EMPLEADO VALUES (7, 2000, 'Departamento 3', 'Categoria 3');
INSERT INTO EMPLEADO VALUES (8, 2000, 'Departamento 3', 'Categoria 3');
-- bien
INSERT INTO EMPLEADO VALUES (9, 2000, 'Departamento 3', 'Categoria 3');
-- ORA-20003: Un departamento no puede tener más de 3 empleados.


ALTER TRIGGER LIMITAR_EMPLEADOS DISABLE;






-- 7)

CREATE OR REPLACE TRIGGER CONTAR_EMPLEADO_SUELDO_10K
AFTER INSERT OR UPDATE ON EMPLEADO
DECLARE
    contador NUMBER;
BEGIN
    -- contar cuantos empleados tienen salario > 10.000
    SELECT COUNT(*) INTO contador
    FROM EMPLEADO
    WHERE salario > 10000;

    -- mostrar el resultado por consola
    DBMS_OUTPUT.PUT_LINE('El número de trabajadores con salario mayor a 10k es: ' || contador);
END;


SET SERVEROUTPUT ON;

UPDATE EMPLEADO SET salario = 11000 WHERE DNI = 5;
INSERT INTO EMPLEADO VALUES (57, 15000, 'Departamento 2', 'Categoria 3');
-- El número de trabajadores con salario mayor a 10k es: 2

ALTER TRIGGER CONTAR_EMPLEADO_SUELDO_10K DISABLE;


-- 8)


SET SERVEROUTPUT ON;

-- tabla con R.I.
CREATE TABLE PRUEBA_ORDEN (id NUMBER PRIMARY KEY, valor NUMBER CHECK (valor >= 10));


CREATE OR REPLACE TRIGGER VALOR_MINIMO
BEFORE INSERT OR UPDATE OF valor ON PRUEBA_ORDEN
FOR EACH ROW
BEGIN
    IF :NEW.valor < 20 THEN
        RAISE_APPLICATION_ERROR(-20001, 'El valor debe ser al menos 20 según el trigger.');
    END IF;
END;

INSERT INTO PRUEBA_ORDEN VALUES (1, 5);
-- ORA-20001: El valor debe ser al menos 20 según el trigger.
INSERT INTO PRUEBA_ORDEN VALUES (2, 15);
-- ORA-20001: El valor debe ser al menos 20 según el trigger.

INSERT INTO PRUEBA_ORDEN VALUES (3, 25);
-- bien

--SELECT * FROM PRUEBA_ORDEN;
--DELETE FROM PRUEBA_ORDEN;




CREATE TABLE PRUEBA_NULL (id NUMBER PRIMARY KEY, dato  NUMBER NOT NULL);

CREATE OR REPLACE TRIGGER NULL_TEST
BEFORE INSERT ON PRUEBA_NULL
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('Trigger activado. Valor: ' || :NEW.dato);
END;



INSERT INTO PRUEBA_NULL (id, dato) VALUES (1, NULL);

ALTER TRIGGER NULL_TEST DISABLE;


-- 9)
ALTER TRIGGER VALOR_MINIMO DISABLE;
ALTER TRIGGER VALOR_MINIMO ENABLE;



-- 10)

SELECT trigger_name
FROM user_triggers
WHERE User = 'DBDC24';

SELECT trigger_name, trigger_type, triggering_event, table_name, status
FROM user_triggers
WHERE trigger_name = 'VERIFICAR_FECHA_CUADRO';

SELECT trigger_body
FROM user_triggers
WHERE trigger_name = 'VERIFICAR_FECHA_CUADRO';

SHOW ERRORS TRIGGER VERIFICAR_FECHA_CUADRO;
