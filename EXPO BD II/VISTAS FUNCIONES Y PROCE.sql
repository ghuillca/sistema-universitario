--============================================================
--FUNCIONES
-- VISTAS, PROCEDIMIENTOS ALMACENADOS Y ROLES
--============================================================



--------------------------------------------------------------
-- 3.1 FUNCION: PROMEDIO PONDERADO DEL ALUMNO (POR CREDITOS)
--------------------------------------------------------------
CREATE OR REPLACE FUNCTION fn_promedio_ponderado(
    p_id_alumno INT
) 
RETURNS NUMERIC(4,2) AS $$
DECLARE
    v_promedio NUMERIC(4,2);
BEGIN
    SELECT 
        ROUND(
            SUM(dm.nota_final * c.creditos) / SUM(c.creditos), 
            2
        ) INTO v_promedio
    FROM public.matricula m
    JOIN public.detalle_matricula dm ON m.id_matricula = dm.id_matricula
    JOIN public.curso c ON dm.id_curso = c.id_curso
    WHERE m.id_alumno = p_id_alumno
      AND dm.nota_final IS NOT NULL; -- Ignora cursos sin nota registrada todavía

    -- Si el alumno no tiene notas registradas, devolvemos 0.00 en lugar de NULL
    RETURN COALESCE(v_promedio, 0.00);
END;
$$ LANGUAGE plpgsql;


select * from alumno;


SELECT fn_promedio_ponderado(1003) AS promedio_alumno;





--------------------------------------------------------------
-- 3.2 FUNCION: CREDITOS APROBADOS POR EL ALUMNO (NOTA >= 10.5)
--------------------------------------------------------------
CREATE OR REPLACE FUNCTION fn_creditos_aprobados(
    p_id_alumno INT
) 
RETURNS INT AS $$
DECLARE
    v_total_creditos INT;
BEGIN
    SELECT 
        SUM(c.creditos) INTO v_total_creditos
    FROM public.matricula m
    JOIN public.detalle_matricula dm ON m.id_matricula = dm.id_matricula
    JOIN public.curso c ON dm.id_curso = c.id_curso
    WHERE m.id_alumno = p_id_alumno
      AND dm.nota_final >= 10.5; -- Filtro : solo cursos aprobados

    -- Si el alumno no ha aprobado ningún curso aún, devolvemos 0 en vez de NULL
    RETURN COALESCE(v_total_creditos, 0);
END;
$$ LANGUAGE plpgsql;

SELECT fn_creditos_aprobados(1200) AS creditos_totales;




--============================================================
-- VISTAS
--============================================================

--------------------------------------------------------------
--  1VISTA: ALUMNOS ACTIVOS
--------------------------------------------------------------
CREATE OR REPLACE VIEW vista_alumnos_activos AS
SELECT 
     id_alumno
    nombre,
    apellidos,
    correo_personal,      
    correo_estudiante,  
    telefono,
    estado
FROM public.alumno
WHERE estado = 'Activo';


SELECT * FROM vista_alumnos_activos;


--------------------------------------------------------------
--  2VISTA: CARGA DOCENTE (PROFESOR + CURSOS + HORARIOS)
--------------------------------------------------------------
CREATE OR REPLACE VIEW vista_carga_docente AS
SELECT DISTINCT
    p.ID_Profesor,
    p.Nombre AS Profesor_Nombre,
    p.Apellidos AS Profesor_Apellidos,
    p.Especialidad,
    c.ID_Curso,
    c.Nombre AS Curso_Nombre,
    c.Ciclo AS Curso_Ciclo,
    ah.Aula,
    ah.Dia_Semana,
    ah.Hora_I AS Hora_Inicio,
    ah.Hora_F AS Hora_Fin
FROM Profesor p
INNER JOIN Detalle_Matricula dm ON p.ID_Profesor = dm.ID_Profesor
INNER JOIN Curso c ON dm.ID_Curso = c.ID_Curso
INNER JOIN Aula_Horario ah ON dm.ID_Horario = ah.ID_Horario;


SELECT * FROM vista_carga_docente;



--============================================================
--  PROCEDIMIENTOS ALMACENADOS
--============================================================

--------------------------------------------------------------
-- 1 SP: MATRICULAR ALUMNO (CREA REGISTRO EN MATRICULA)
--------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_matricular_alumno(
    IN p_id_matricula INT,
    IN p_id_alumno INT,
    IN p_ciclo VARCHAR(10),
    IN p_fecha DATE,
    OUT p_resultado VARCHAR(100)
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- 1. Validar si el alumno existe en la base de datos
    IF NOT EXISTS (SELECT 1 FROM Alumno WHERE ID_Alumno = p_id_alumno) THEN
        p_resultado := 'Error: El ID de alumno proporcionado no existe.';
        RETURN;
    END IF;

    -- 2. Insertar el registro en la tabla Matricula
    INSERT INTO Matricula (ID_Matricula, ID_Alumno, Fecha, Ciclo, Fecha_Matricula)
    VALUES (p_id_matricula, p_id_alumno, p_fecha, p_ciclo, CURRENT_TIMESTAMP);

    p_resultado := 'Éxito: Matrícula ' || p_id_matricula || ' registrada correctamente.';
    
EXCEPTION
    WHEN unique_violation THEN
        p_resultado := 'Error: El ID de Matrícula ya se encuentra registrado.';
    WHEN OTHERS THEN
        p_resultado := 'Error inesperado: ' || SQLERRM;
END;
$$;
-----------------------------------------------------------
CALL sp_matricular_alumno(
    22,         -- p_id_matricula
    1024,           -- p_id_alumno
    '2026-I',     -- p_ciclo
    '2026-03-15', -- p_fecha (formato YYYY-MM-DD)
    NULL          -- Aquí pasas NULL o una variable, el sistema escribirá la respuesta aquí
);
-----------------------------------------------------------

select *from matricula;


--------------------------------------------------------------
-- 2 SP: REGISTRAR PAGO
--------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_registrar_pago(
    IN p_id_pago INT,
    IN p_id_alumno INT,
    IN p_monto DECIMAL(10,2),
    IN p_fecha_pago DATE,
    IN p_estado VARCHAR(20),
    IN p_tipo VARCHAR(50),
    OUT p_resultado VARCHAR(100)
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- 1. Validar si el alumno existe
    IF NOT EXISTS (SELECT 1 FROM Alumno WHERE ID_Alumno = p_id_alumno) THEN
        p_resultado := 'Error: El ID de alumno proporcionado no existe.';
        RETURN;
    END IF;

    -- 2. Validar que el monto no sea negativo o cero
    IF p_monto <= 0 THEN
        p_resultado := 'Error: El monto del pago debe ser mayor a cero.';
        RETURN;
    END IF;

    -- 3. Insertar el registro en la tabla Pagos
    INSERT INTO Pagos (ID_Pago, ID_Alumno, Monto, Fecha_Pago, Estado, Tipo)
    VALUES (p_id_pago, p_id_alumno, p_monto, p_fecha_pago, p_estado, p_tipo);

    p_resultado := 'Éxito: Pago ' || p_id_pago || ' registrado correctamente por un monto de ' || p_monto || '.';
    
EXCEPTION
    WHEN unique_violation THEN
        p_resultado := 'Error: El ID de Pago ya se encuentra registrado.';
    WHEN OTHERS THEN
        p_resultado := 'Error inesperado: ' || SQLERRM;
END;
$$;

-----------------------------------------------------
CALL sp_registrar_pago(
    5001,         -- id_pago
    1029,         -- id_alumno
    350.00,       -- monto
    '2026-03-16', -- fecha_pago
    'Pagado',     -- estado
    'Matrícula',  -- tipo
    NULL          -- Espacio para recibir el mensaje de éxito/error
);
----------------------------------------------------
select *from pagos;

--------------------------------------------------------------
-- 3 SP: ACTUALIZAR NOTA Y ASISTENCIA DE UN CURSO MATRICULADO
--------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_actualizar_nota_asistencia(
    IN p_id_detalle INT,
    IN p_nota_final DECIMAL(4,2),
    IN p_asistencia INT,
    OUT p_resultado VARCHAR(100)
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- 1. Validar si el registro de detalle existe
    IF NOT EXISTS (SELECT 1 FROM Detalle_Matricula WHERE ID_Detalle = p_id_detalle) THEN
        p_resultado := 'Error: El ID de detalle de matrícula no existe.';
        RETURN;
    END IF;

    -- 2. Validar que la nota esté en el rango académico estándar (0 a 20)
    IF p_nota_final < 0 OR p_nota_final > 20 THEN
        p_resultado := 'Error: La nota debe estar en el rango de 0 a 20.';
        RETURN;
    END IF;

    -- 3. Validar que la asistencia no sea un valor inválido
    IF p_asistencia < 0 THEN
        p_resultado := 'Error: Las horas de asistencia no pueden ser menores a cero.';
        RETURN;
    END IF;

    -- 4. Modificar el registro con los nuevos valores
    UPDATE Detalle_Matricula
    SET Nota_Final = p_nota_final,
        Asistencia = p_asistencia
    WHERE ID_Detalle = p_id_detalle;

    p_resultado := 'Éxito: Nota (' || p_nota_final || ') y Asistencia (' || p_asistencia || ') actualizadas.';
    
EXCEPTION
    WHEN OTHERS THEN
        p_resultado := 'Error inesperado: ' || SQLERRM;
END;
$$;

select * from profesor;
--------------------------------------------------------------------------
CALL sp_actualizar_nota_asistencia(
    104,     -- id_detalle (El código del curso matriculado del alumno)
    16.5,   -- nota_final (Nota dentro del rango de 0 a 20)
    32,     -- asistencia (Horas de asistencia)
   
);
--------------------------------------------------------------------------



--============================================================
-- 6. ROLES (ADMIN, DOCENTE, ESTUDIANTE, TESORERIA)
--============================================================

--------------------------------------------------------------
-- 6.1 CREACION DE ROLES DE BASE DE DATOS
--------------------------------------------------------------
CREATE ROLE Admin
CREATE ROLE Docente
CREATE ROLE Estudiante
CREATE ROLE Tesoreria


--------------------------------------------------------------
-- 6.2 PERMISOS DEL ROL ADMIN (CONTROL TOTAL)
--------------------------------------------------------------
GRANT ALL PRIVILEGES ON DATABASE universidad TO admin;


--------------------------------------------------------------
-- 6.3 PERMISOS DEL ROL DOCENTE
--       PUEDE VER ALUMNOS/CURSOS/HORARIOS Y REGISTRAR NOTAS
--------------------------------------------------------------
GRANT SELECT ON Alumno TO Docente;
GRANT SELECT ON Curso TO Docente;
GRANT SELECT ON Aula_Horario TO Docente;
GRANT SELECT ON Matricula TO Docente;
GRANT SELECT UPDATE ON Detalle_Matricula TO Docente;
GRANT EXECUTE ON PROCEDURE sp_actualizar_nota_asistencia(INT, DECIMAL, INT) TO Docente;
GRANT SELECT ON vista_historial_academico TO Docente;
GRANT SELECT ON vista_carga_docente TO Docente;


--------------------------------------------------------------
-- 6.4 PERMISOS DEL ROL ESTUDIANTE
--       SOLO PUEDE CONSULTAR CURSOS, HORARIOS Y SU PROPIO HISTORIAL
--------------------------------------------------------------
GRANT SELECT ON Curso TO Estudiante
GRANT SELECT ON Aula_Horario TO Estudiante
GRANT SELECT ON vista_historial_academico TO Estudiante
GRANT SELECT ON vista_estado_pagos_alumno TO Estudiante
GRANT EXECUTE ON PROCEDURE sp_matricular_alumno TO Estudiante


--------------------------------------------------------------
-- 6.5 PERMISOS DEL ROL TESORERIA
--       GESTIONA PAGOS Y CONSULTA DATOS BASICOS DE ALUMNOS
--------------------------------------------------------------
GRANT SELECT ON Alumno TO Tesoreria
GRANT SELECT, INSERT, UPDATE ON Pagos TO Tesoreria
GRANT SELECT ON vista_estado_pagos_alumno TO Tesoreria
GRANT EXECUTE ON PROCEDURE sp_registrar_pago TO Tesoreria



