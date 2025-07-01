----------------------------------------
--
-- DBD, Diseño de Bases de Datos
-- Lab05. Uso de Indices (Diseño Fisico)
--
-- Author: Diego Fernandez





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

--secundario, hay dos indices, el que ha generado el sistema es el primario, el nuestro es secundario




--10)


