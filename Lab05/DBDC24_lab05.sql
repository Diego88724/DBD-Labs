----------------------------------------
--
-- DBD, Diseño de Bases de Datos
-- Lab05. Uso de Indices (Diseño Fisico)
--
-- Author: Diego Fernandez



DROP INDEX NOMBRES;
DROP INDEX NOMBRE_APELLIDO;
DROP INDEX DNI;
DROP INDEX DNI_MATRICULACIONES;
DROP INDEX NACIMIENTO;
DROP INDEX APELLIDOS;


SELECT COUNT(*) FROM ALUMNOS;
SELECT COUNT(*) FROM MATRICULACIONES;

--6)
SET TIMING ON;

SELECT COUNT(NOMBRE)
FROM ALUMNOS
WHERE Nombre='Alfredo';

SET TIMING OFF; 

Exec SYS.flush_buffer_cache; 




--7)
SET TIMING ON;

SELECT *
FROM ALUMNOS
WHERE Dni BETWEEN '11999999' AND '10000000'
;

SET TIMING OFF; 



--8) no hay mucha diferencia



--9) 

SET TIMING ON;

CREATE INDEX NOMBRES ON ALUMNOS (NOMBRE);

SET TIMING OFF; 
-- Transcurrido: 00:00:03.473
--secundario, hay dos indices, el que ha generado el sistema es el primario, el nuestro es secundario




--10)

SET TIMING ON;

CREATE INDEX NOMBRE_APELLIDO ON ALUMNOS (NOMBRE, APELLIDOS);

SET TIMING OFF; 
-- no hay suficiente espacio temporal

--11)

Exec SYS.flush_buffer_cache; 


SET TIMING ON;

SELECT COUNT(NOMBRE)
FROM ALUMNOS
WHERE Nombre='Alfredo';

SET TIMING OFF; 



--12)

SET TIMING ON;

CREATE INDEX DNI ON ALUMNOS (DNI);

SET TIMING OFF;


--13)

Exec SYS.flush_buffer_cache; 

--a)

SET TIMING ON;

SELECT a.NOMBRE 
FROM ALUMNOS a JOIN MATRICULACIONES m ON a.DNI = m.DNI
WHERE a.DNI BETWEEN 10000000 AND 11999999
GROUP BY a.NOMBRE
HAVING COUNT(m.ASIGNATURA) > 10;

SET TIMING OFF;

--b)

Exec SYS.flush_buffer_cache; 

CREATE INDEX DNI_MATRICULACIONES ON MATRICULACIONES(DNI);

SET TIMING ON;

SELECT a.NOMBRE 
FROM ALUMNOS a JOIN MATRICULACIONES m ON a.DNI = m.DNI
WHERE a.DNI BETWEEN 10000000 AND 11999999
GROUP BY a.NOMBRE
HAVING COUNT(m.ASIGNATURA) > 10;

SET TIMING OFF;



--14)

Exec SYS.flush_buffer_cache;

DROP INDEX NOMBRES;


CREATE BITMAP INDEX NOMBRES ON ALUMNOS (NOMBRE);


SET TIMING ON;

SELECT COUNT(NOMBRE)
FROM ALUMNOS
WHERE Nombre='Alfredo';

SET TIMING OFF;



--15)

Exec SYS.flush_buffer_cache;
	
DROP INDEX NOMBRES;

CREATE INDEX NOMBRES ON ALUMNOS (NOMBRE) REVERSE;

SET TIMING ON;

SELECT *
FROM ALUMNOS
WHERE Nombre='Alfredo';

SET TIMING OFF;



--16)


SELECT index_name, index_type, table_name, dropped 
FROM all_indexes 
WHERE table_name = 'ALUMNOS'; 


SELECT segment_name, sum(bytes) / 1024 / 1024 AS size_mb
FROM dba_extents 
WHERE segment_name = 'NOMBRES'
GROUP BY segment_name;



--17)

Exec SYS.flush_buffer_cache;

DROP INDEX NOMBRES;
DROP INDEX NOMBRE_APELLIDO;
DROP INDEX DNI;
DROP INDEX DNI_MATRICULACIONES;

SET TIMING ON;

UPDATE ALUMNOS SET Nacimiento = '28-MAR-95', Apellidos = 'Martinez'
WHERE Nombre = 'Alfredo'; 

SET TIMING OFF;


CREATE INDEX NACIMIENTO ON ALUMNOS(NACIMIENTO);
CREATE INDEX APELLIDOS ON ALUMNOS(APELLIDOS);

Exec SYS.flush_buffer_cache;


SET TIMING ON;

UPDATE ALUMNOS SET Nacimiento = '28-MAR-95', Apellidos = 'Martinez'
WHERE Nombre = 'Alfredo'; 

SET TIMING OFF;



-----------

DROP TABLE ALUMNOS;
DROP TABLE MATRICULACIONES;




