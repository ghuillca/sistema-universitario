--INSERTAMOS UN DATO PARA PROBAR QUE ESTE TODO BIEN
INSERT INTO Alumno (id_alumno, nombre, apellidos, correo_personal, correo_estudiante, telefono, estado) VALUES
(1001, 'juan', 'perez carrasco', 'juanperez@gmail.com', 'u261001@uni.edu.pe', '937567435', 'Activo');

-----------------------------------------------
--VEMOS SI LOS DATOS SE AGREGARON CORRECTAMENTE HACIENDO UN SELECT
----------------------------------------------

SELECT*FROM Alumno;

-------------------------
-- YA QUE VIMOS QUE SI PROCEDEMOS A INSERTAR LOS DEMAS 
--------------------------

INSERT INTO Alumno (id_alumno, nombre, apellidos, correo_personal, correo_estudiante, telefono, estado) VALUES
(1002, 'jose', 'huillca quispe', 'josehuillca@gmail.com', 'u261002@uni.edu.pe', '986567435', 'Activo'),
(1003, 'adrian', 'rodriguez pereira', 'adrianrodriguez@gmail.com', 'u261003@uni.edu.pe', '976453982', 'Activo'),
(1004, 'jesus', 'castillo rodriguez', 'jesuscastillo@gmail.com', 'u261004@uni.edu.pe', '960 371 244', 'Activo'),
(1005, 'roy', 'yupanqui cancapa', 'royyupanqui@gmail.com', 'u261005@uni.edu.pe', '905 061 338', 'Activo'),
(1006, 'sebastian', 'urrutia gomez', 'sebasurrutia@gmail.com', 'u261006@uni.edu.pe', '972 518 601', 'Activo'),
(1007, 'smith', 'gomez najarro', 'smithgomez@gmail.com', 'u261007@uni.edu.pe', '996 793 321', 'Activo'),
(1008, 'maria', 'huillca quispe', 'mariahuillca@gmail.com', 'u261008@uni.edu.pe', '926 207 665', 'Activo'),
(1009, 'gimena', 'alarcon torres', 'gimenaalarcon@gmail.com', 'u261009@uni.edu.pe', '921 010 111', 'Activo'),
(1010, 'antonia', 'gonzales huaman', 'antoniagonzales@gmail.com', 'u261010@uni.edu.pe', '959 776 474', 'Activo'),
(1011, 'valeria', 'gutierrez sanchez', 'valeriagutierrez@gmail.com', 'u261011@uni.edu.pe', '969 557 296', 'Activo'),
(1012, 'luna', 'rojas ramos', 'lunarojas@gmail.com', 'u261012@uni.edu.pe', '956 222 661', 'Activo'),
(1013, 'estrella', 'garcia flores', 'estrellagarcia@gmail.com', 'u261013@uni.edu.pe', '989 213 443', 'Activo'),
(1014, 'rodrigo', 'peralta vasquez', 'rodrigoperalta@gmail.com', 'u261014@uni.edu.pe', '942 145 660', 'Activo'),
(1015, 'manuel', 'torres urbina', 'manueltorres@gmail.com', 'u261015@uni.edu.pe', '954 922 148', 'Activo'),
(1016, 'guillermo', 'cacho chavez', 'guillermocacho@gmail.com', 'u261016@uni.edu.pe', '949 601 191', 'Activo'),
(1017, 'alonzo', 'gomez huacso', 'alonzogomez@gmail.com', 'u261017@uni.edu.pe', '935 810 979', 'Activo'),
(1018, 'elizabeth', 'polaca arango', 'elizabethpolaca@gmail.com', 'u261018@uni.edu.pe', '917 497 492', 'Activo'),
(1019, 'jhon', 'bautista sosa', 'jhonbautista@gmail.com', 'u261019@uni.edu.pe', '925 575 056', 'Activo'),
(1020, 'jhoao', 'molina garcia', 'jhoaomolina@gmail.com', 'u261020@uni.edu.pe', '951 286 511', 'Activo');
----------------------------------------


--PROBANDO EL 'DEFAULT' QUE HICIMOS EN EL QUERY DE CRACION DE TABLAS

INSERT INTO Alumno (id_alumno, nombre, apellidos, correo_personal, correo_estudiante, telefono) VALUES
(1021, 'daniela', 'vargas torres', 'danielavargas@gmail.com', 'u261021@uni.edu.pe', '951 286 515');--aca omitimos el estado ya que deberia estar en default


------------------------------------------------------------------
-- 1. INSERTAMOS DATOS DE LOS CURSOS CON PRERIQUISITOS EN NULL YA QUE HABRA ERROR 
-------------------------------------------------------------------
INSERT INTO Curso (ID_Curso, Nombre, Creditos, Horas, Ciclo, Tipo, id_preriquisito) VALUES
-- CICLO 1
('EG-101', 'Comprensión y Redacción de Textos I', 3, 4, 'I', 'Obligatorio', NULL),
('EG-102', 'Matemática Básica', 4, 6, 'I', 'Obligatorio', NULL),
('INF-101', 'Introducción a la Ingeniería de Sistemas', 3, 4, 'I', 'Obligatorio', NULL),
('INF-102', 'Algoritmos y Lógica de Programación', 4, 6, 'I', 'Obligatorio', NULL),
('EG-103', 'Introducción a la Vida Universitaria', 2, 2, 'I', 'Obligatorio', NULL),

-- CICLO 2
('EG-201', 'Comprensión y Redacción de Textos II', 3, 4, 'II', 'Obligatorio', NULL),
('EG-202', 'Cálculo I', 4, 6, 'II', 'Obligatorio', NULL),
('INF-201', 'Programación Orientada a Objetos', 4, 6, 'II', 'Obligatorio', NULL),
('INF-202', 'Arquitectura de Computadoras', 3, 4, 'II', 'Obligatorio', NULL),
('EG-203', 'Ciudadanía y Reflexión Ética', 3, 4, 'II', 'Obligatorio', NULL),

-- CICLO 3
('EG-301', 'Cálculo II', 4, 6, 'III', 'Obligatorio', NULL),
('INF-301', 'Estructuras de Datos y Algoritmos', 4, 6, 'III', 'Obligatorio', NULL),
('INF-302', 'Sistemas Operativos', 4, 4, 'III', 'Obligatorio', NULL),
('INF-303', 'Física General', 4, 6, 'III', 'Obligatorio', NULL),
('INF-304', 'Teoría General de Sistemas', 3, 4, 'III', 'Obligatorio', NULL),

-- CICLO 4
('EG-401', 'Estadística Inferencial', 4, 6, 'IV', 'Obligatorio', NULL),
('INF-401', 'Diseño y Modelado de Base de Datos', 4, 6, 'IV', 'Obligatorio', NULL),
('INF-402', 'Redes y Conectividad I', 4, 4, 'IV', 'Obligatorio', NULL),
('INF-403', 'Análisis y Diseño de Sistemas', 4, 4, 'IV', 'Obligatorio', NULL),
('INF-404', 'Programación Web Integral', 4, 6, 'IV', 'Obligatorio', NULL),

-- CICLO 5
('INF-501', 'Administración de Base de Datos', 4, 6, 'V', 'Obligatorio', NULL),
('INF-502', 'Enrutamiento y Conmutación de Redes', 4, 6, 'V', 'Obligatorio', NULL),
('INF-503', 'Ingeniería de Requerimientos', 3, 4, 'V', 'Obligatorio', NULL),
('INF-504', 'Desarrollo de Aplicaciones Móviles', 4, 6, 'V', 'Obligatorio', NULL),
('INF-505', 'Investigación de Operaciones', 4, 4, 'V', 'Obligatorio', NULL),

-- CICLO 6
('INF-601', 'Arquitectura y Patrones de Software', 4, 4, 'VI', 'Obligatorio', NULL),
('INF-602', 'Seguridad en Redes y Conectividad', 3, 4, 'VI', 'Obligatorio', NULL),
('INF-603', 'Calidad y Pruebas de Software', 3, 4, 'VI', 'Obligatorio', NULL),
('INF-604', 'Sistemas Distribuidos', 4, 4, 'VI', 'Obligatorio', NULL),
('INF-605', 'Metodologías Ágiles de Desarrollo', 3, 4, 'VI', 'Obligatorio', NULL),

-- CICLO 7
('INF-701', 'Inteligencia de Negocios (BI)', 4, 4, 'VII', 'Obligatorio', NULL),
('INF-702', 'Diseño e Implementación de Redes WAN', 4, 4, 'VII', 'Obligatorio', NULL),
('INF-703', 'Gestión de Proyectos de TI', 4, 4, 'VII', 'Obligatorio', NULL),
('INF-704', 'Desarrollo de Servicios Web y Cloud', 4, 6, 'VII', 'Obligatorio', NULL),
('INF-705', 'Taller de Investigación I', 3, 4, 'VII', 'Obligatorio', NULL),

-- CICLO 8
('INF-801', 'Big Data y Data Analytics', 4, 4, 'VIII', 'Obligatorio', NULL),
('INF-802', 'Seguridad de la Información (Ciberseguridad)', 4, 4, 'VIII', 'Obligatorio', NULL),
('INF-803', 'Gobernanza y Gestión de Servicios TI (ITIL)', 3, 4, 'VIII', 'Obligatorio', NULL),
('INF-804', 'Inteligencia Artificial y Machine Learning', 4, 6, 'VIII', 'Obligatorio', NULL),
('INF-805', 'Taller de Investigación II', 3, 4, 'VIII', 'Obligatorio', NULL),

-- CICLO 9
('INF-901', 'Minería de Datos', 4, 4, 'IX', 'Obligatorio', NULL),
('INF-902', 'Auditoría y Control de TI', 3, 4, 'IX', 'Obligatorio', NULL),
('INF-903', 'Arquitectura Empresarial (TOGAF)', 4, 4, 'IX', 'Obligatorio', NULL),
('INF-904', 'Taller de Proyecto de Fin de Carrera I', 4, 6, 'IX', 'Obligatorio', NULL),
('EL-905', 'Electivo I: Computación Gráfica y Videojuegos', 3, 4, 'IX', 'Electivo', NULL),

-- CICLO 10
('INF-1001', 'Deep Learning y Visión Artificial', 4, 4, 'X', 'Obligatorio', NULL),
('INF-1002', 'Ética y Legislación Informática', 2, 2, 'X', 'Obligatorio', NULL),
('INF-1003', 'Emprendimiento e Innovación Tecnológica', 3, 4, 'X', 'Obligatorio', NULL),
('INF-1004', 'Taller de Proyecto de Fin de Carrera II', 4, 6, 'X', 'Obligatorio', NULL),
('EL-1005', 'Electivo II: DevSecOps y Automatización Cloud', 3, 4, 'X', 'Electivo', NULL);


-----------------------------------------------------------
-- 2. ASIGNACIÓN DE PRERREQUISITOS PARA QUE NO PUEDAN LLEVAR CURSOS ADELANTADOS 
-----------------------------------------------------------


UPDATE Curso SET id_preriquisito = 'EG-101' WHERE ID_Curso = 'EG-201';
UPDATE Curso SET id_preriquisito = 'INF-705' WHERE ID_Curso = 'INF-805';
UPDATE Curso SET id_preriquisito = 'INF-805' WHERE ID_Curso = 'INF-904';
UPDATE Curso SET id_preriquisito = 'INF-904' WHERE ID_Curso = 'INF-1004';
UPDATE Curso SET id_preriquisito = 'EG-102' WHERE ID_Curso = 'EG-202';
UPDATE Curso SET id_preriquisito = 'EG-202' WHERE ID_Curso = 'EG-301';
UPDATE Curso SET id_preriquisito = 'EG-202' WHERE ID_Curso = 'EG-401';
UPDATE Curso SET id_preriquisito = 'EG-301' WHERE ID_Curso = 'INF-505';
UPDATE Curso SET id_preriquisito = 'INF-102' WHERE ID_Curso = 'INF-201';
UPDATE Curso SET id_preriquisito = 'INF-201' WHERE ID_Curso = 'INF-301';
UPDATE Curso SET id_preriquisito = 'INF-201' WHERE ID_Curso = 'INF-404';
UPDATE Curso SET id_preriquisito = 'INF-301' WHERE ID_Curso = 'INF-403';
UPDATE Curso SET id_preriquisito = 'INF-404' WHERE ID_Curso = 'INF-504';
UPDATE Curso SET id_preriquisito = 'INF-403' WHERE ID_Curso = 'INF-503';
UPDATE Curso SET id_preriquisito = 'INF-503' WHERE ID_Curso = 'INF-601';
UPDATE Curso SET id_preriquisito = 'INF-601' WHERE ID_Curso = 'INF-603';
UPDATE Curso SET id_preriquisito = 'INF-601' WHERE ID_Curso = 'INF-604';
UPDATE Curso SET id_preriquisito = 'INF-605' WHERE ID_Curso = 'INF-704';
UPDATE Curso SET id_preriquisito = 'INF-704' WHERE ID_Curso = 'EL-1005';
UPDATE Curso SET id_preriquisito = 'INF-301' WHERE ID_Curso = 'INF-401';
UPDATE Curso SET id_preriquisito = 'INF-401' WHERE ID_Curso = 'INF-501';
UPDATE Curso SET id_preriquisito = 'INF-501' WHERE ID_Curso = 'INF-701';
UPDATE Curso SET id_preriquisito = 'INF-701' WHERE ID_Curso = 'INF-801';
UPDATE Curso SET id_preriquisito = 'INF-801' WHERE ID_Curso = 'INF-901';
UPDATE Curso SET id_preriquisito = 'INF-801' WHERE ID_Curso = 'INF-804';
UPDATE Curso SET id_preriquisito = 'INF-804' WHERE ID_Curso = 'INF-1001';
UPDATE Curso SET id_preriquisito = 'INF-202' WHERE ID_Curso = 'INF-302';
UPDATE Curso SET id_preriquisito = 'INF-202' WHERE ID_Curso = 'INF-402';
UPDATE Curso SET id_preriquisito = 'INF-402' WHERE ID_Curso = 'INF-502';
UPDATE Curso SET id_preriquisito = 'INF-502' WHERE ID_Curso = 'INF-602';
UPDATE Curso SET id_preriquisito = 'INF-502' WHERE ID_Curso = 'INF-702';
UPDATE Curso SET id_preriquisito = 'INF-602' WHERE ID_Curso = 'INF-802';
UPDATE Curso SET id_preriquisito = 'INF-503' WHERE ID_Curso = 'INF-703';
UPDATE Curso SET id_preriquisito = 'INF-703' WHERE ID_Curso = 'INF-803';
UPDATE Curso SET id_preriquisito = 'INF-803' WHERE ID_Curso = 'INF-902';
UPDATE Curso SET id_preriquisito = 'INF-803' WHERE ID_Curso = 'INF-903';

--------------------------------------------
--NOS ASEGURAMOS QUE ESTE TODO BIEN HACIENDO UN SELECT DE LA TABLA CURSO
--------------------------------------------
SELECT * FROM Curso; --funciono (:

-------------------------------------------
--AGREGAREMOS LOS NOMBRES DE LOS PROFESORES(YA QUE SOLO TENEMOS UNA CARRERA SERAN POCOS)
-------------------------------------------

INSERT INTO Profesor (id_profesor, nombre, apellidos, especialidad, correo_inst) VALUES
(02001, 'asuncion', 'flores mendoza', 'Administración y Modelado de Bases de Datos', 'aflores@uni.edu.pe'),
(02002, 'walter', 'cueva rivera', 'Ingeniería de Software y Metodologías Ágiles', 'wcueva@uni.edu.pe'),
(02003, 'manuel', 'sanchez perez', 'Redes, Conectividad y Ciberseguridad', 'msanchez@uni.edu.pe'),
(02004, 'karina', 'zegarra salcedo', 'Gestión de Proyectos TI y Gobernanza', 'kzegarra@uni.edu.pe'),
(02005, 'christian', 'ovalle vega', 'Inteligencia Artificial y Ciencia de Datos', 'covalle@uni.edu.pe'),
(02006, 'maria', 'davila ruiz', 'Ciencias, Cálculo y Estadística', 'mdavila@uni.edu.pe'),
(02007, 'ricardo', 'quispe palomino', 'Desarrollo Web Fullstack y Cloud Computing', 'rquispe@uni.edu.pe'),
(02008, 'elena', 'alarcon torres', 'Metodologías de Investigación y Asesoría de Tesis', 'ealarcon@uni.edu.pe'),
(02009, 'david', 'mendoza castro', 'Seguridad Informática y DevSecOps', 'dmendoza@uni.edu.pe'),
(02010, 'beatriz', 'morales urbina', 'Ciencia de la Computación y Big Data', 'bmorales@uni.edu.pe'),
(02011, 'hugo', 'espinoza flores', 'Arquitectura Empresarial y Marcos de Trabajo TI', 'hespinoza@uni.edu.pe'),
(02012, 'patricia', 'gomez najarro', 'Auditoría de Sistemas y Gobernanza de TI', 'pgomez@uni.edu.pe'),
(02013, 'javier', 'silva guerrero', 'Diseño de Videojuegos y Computación Gráfica', 'jsilva@uni.edu.pe'),
(02014, 'carmen', 'rojas ramos', 'Estadística y Modelos Matemáticos', 'crojas@uni.edu.pe'),
(02015, 'luis', 'torres cacho', 'Desarrollo de Aplicaciones Móviles e IoT', 'ltorres@uni.edu.pe'),
(02016, 'alejandro', 'ramirez diaz', 'Sistemas Distribuidos y Computación Paralela', 'aramirez@uni.edu.pe'),
(02017, 'sofia', 'luna palomino', 'Diseño de Interfaces (UX/UI) y Frontend', 'sluna@uni.edu.pe'),
(02018, 'fernando', 'bautista sosa', 'Física Aplicada y Electrónica', 'fbautista@uni.edu.pe'),
(02019, 'gabriel', 'molina garcia', 'Enrutamiento Avanzado y Telecomunicaciones', 'gmolina@uni.edu.pe'),
(02020, 'liliana', 'gutierrez sanchez', 'Inteligencia Artificial y Deep Learning', 'lgutierrez@uni.edu.pe');

INSERT INTO Profesor (id_profesor, nombre, apellidos, especialidad, correo_inst) VALUES
(02021, 'rosa', 'medina flores', 'Programación Orientada a Objetos y Algoritmos', 'rmedina@uni.edu.pe'),
(02022, 'victor', 'paredes luna', 'Redes WAN y Telecomunicaciones', 'vparedes@uni.edu.pe'),
(02023, 'claudia', 'nina apaza', 'Ingeniería de Requerimientos y Análisis de Sistemas', 'cnina@uni.edu.pe'),
(02024, 'esteban', 'huanca ccama', 'Sistemas Operativos y Arquitectura de Computadoras', 'ehuanca@uni.edu.pe'),
(02025, 'monica', 'delgado rios', 'Minería de Datos y Business Intelligence', 'mdelgado@uni.edu.pe'),
(02026, 'alberto', 'vera castillo', 'Calidad y Pruebas de Software', 'avera@uni.edu.pe'),
(02027, 'pilar', 'salazar cruz', 'Física General y Matemática Aplicada', 'psalazar@uni.edu.pe'),
(02028, 'raul', 'chuquimia poma', 'Arquitectura Empresarial y TOGAF', 'rchuquimia@uni.edu.pe'),
(02029, 'veronica', 'campos leon', 'Investigación de Operaciones y Estadística', 'vcampos@uni.edu.pe'),
(02030, 'oscar', 'fernandez lujan', 'Emprendimiento e Innovación Tecnológica', 'ofernandez@uni.edu.pe');

--------------------------------
--INSERTAMOS AULA_HORARIO
-------------------------------
INSERT INTO Aula_Horario (ID_Horario, Aula, Dia_Semana, Hora, Hora_I, Hora_F) VALUES
(1, 'Aula 101', 'Lunes', '08:00 - 10:00', '08:00:00', '10:00:00'),
(2, 'Aula 102', 'Lunes', '10:00 - 12:00', '10:00:00', '12:00:00'),
(3, 'Aula 103', 'Martes', '08:00 - 10:00', '08:00:00', '10:00:00'),
(4, 'Aula 104', 'Martes', '10:00 - 12:00', '10:00:00', '12:00:00'),
(5, 'Aula 105', 'Miércoles', '08:00 - 10:00', '08:00:00', '10:00:00'),
(6, 'Aula 106', 'Miércoles', '10:00 - 12:00', '10:00:00', '12:00:00'),
(7, 'Aula 107', 'Jueves', '08:00 - 10:00', '08:00:00', '10:00:00'),
(8, 'Aula 108', 'Jueves', '10:00 - 12:00', '10:00:00', '12:00:00'),
(9, 'Aula 109', 'Viernes', '08:00 - 10:00', '08:00:00', '10:00:00'),
(10, 'Aula 110', 'Viernes', '10:00 - 12:00', '10:00:00', '12:00:00');


--------------------------------------------------------------
-- 2. MATRICULA (LOS 41 ALUMNOS, TODOS EN CICLO I - INICIO 2026)
--       NO INSERTAMOS Fecha_Matricula PORQUE ES rowversion (SE LLENA SOLA)
--------------------------------------------------------------
INSERT INTO Matricula (ID_Matricula, ID_Alumno, Fecha, Ciclo)
SELECT
    ROW_NUMBER() OVER (ORDER BY a.ID_Alumno) AS ID_Matricula,
    a.ID_Alumno,
    '2026-03-16',
    'I'
FROM Alumno a
WHERE a.Estado = 'Activo';

SELECT * FROM  MATRICULA;


--------------------------------------------------------------
-- 3. DETALLE_MATRICULA
--       CADA ALUMNO MATRICULADO SE INSCRIBE EN LOS 5 CURSOS DE CICLO I
--       (SE ASIGNA UN PROFESOR Y UN HORARIO FIJO POR CURSO)
--       NOTA_FINAL Y ASISTENCIA QUEDAN EN NULL PORQUE EL CICLO RECIEN EMPIEZA
--------------------------------------------------------------
INSERT INTO Detalle_Matricula (ID_Detalle, ID_Curso, ID_Matricula, ID_Profesor, ID_Horario, Nota_Final, Asistencia)
SELECT
    ROW_NUMBER() OVER (ORDER BY m.ID_Matricula, x.ID_Curso) AS ID_Detalle,
    x.ID_Curso,
    m.ID_Matricula,
    x.ID_Profesor,
    x.ID_Horario,
    NULL,
    NULL
FROM Matricula m
CROSS JOIN (VALUES
    ('EG-101',  2006, 1),  -- Comprensión y Redacción de Textos I  -> maria davila
    ('EG-102',  2027, 2),  -- Matemática Básica                    -> pilar salazar
    ('INF-101', 2002, 3),  -- Introducción a Ing. de Sistemas      -> walter cueva
    ('INF-102', 2021, 4),  -- Algoritmos y Lógica de Programación  -> rosa medina
    ('EG-103',  2008, 5)   -- Introducción a la Vida Universitaria -> elena alarcon
) AS x(ID_Curso, ID_Profesor, ID_Horario)
WHERE m.Ciclo = 'I';

SELECT * FROM Detalle_Matricula;




--------------------------------------------------------------
-- 4. PAGOS (MATRICULA + PENSION DE MARZO PARA CADA ALUMNO ACTIVO)
--       ALGUNOS QUEDAN EN 'Pendiente' PARA SIMULAR CASOS REALES
--------------------------------------------------------------
INSERT INTO Pagos (ID_Pago, ID_Alumno, Monto, Fecha_Pago, Estado, Tipo)
SELECT
    ROW_NUMBER() OVER (ORDER BY a.ID_Alumno, p.Tipo) AS ID_Pago,
    a.ID_Alumno,
    p.Monto,
    '2026-03-01'::date + (p.OffsetDias * INTERVAL '1 day'),
    CASE WHEN a.ID_Alumno % 7 = 0 THEN 'Pendiente' ELSE 'Pagado' END,
    p.Tipo
FROM Alumno a
CROSS JOIN (VALUES
    (350.00, 'Matrícula', 0),
    (450.00, 'Pensión Marzo', 15)
) AS p(Monto, Tipo, OffsetDias)
WHERE a.Estado = 'Activo';

SELECT * FROM PAGOS;



INSERT INTO Alumno (id_alumno, nombre, apellidos, correo_personal, correo_estudiante, telefono, estado) VALUES
(1200, 'ganzito', 'donald trump', 'ganzito@gmail.com', 'u261200@uni.edu.pe', '956745634', 'Activo');

INSERT INTO Matricula(id_matricula,id_alumno,fecha,ciclo) VALUES
(23, 1200, '2026-07-19','II');

select *from matricula;

select * from detalle_matricula;

INSERT INTO detalle_matricula (id_detalle,id_curso,id_matricula,id_profesor,id_horario) VALUES
(111,'EG-201',23,2008,10),
(112,'EG-202',23,2010,9),
(113,'INF-201',23,2015,5),
(114,'INF-202',23,2017,2),
(115,'EG-203',23,2003,3);

select * from detalle_matricula 
where id_matricula = 23;

select * from pagos;

INSERT INTO pagos(id_pago, id_alumno, monto,fecha_pago, estado, tipo) VALUES
(45,1200,350,'2026-07-19','pagado','matricula'),
(46,1200,450,'2026-07-19','pagado','Pension Marzo');


