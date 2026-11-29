-- Consolidated initial seed data (ordered 1 to 11, without USE db_escolar)

-- ============================================================================
-- (1) Periodo_Escolar & Institucion
-- ============================================================================
INSERT INTO Periodo_Escolar (id_periodo, desc_periodo) VALUES
(221, '22/1'),
(222, '22/2'),
(231, '23/1'),
(232, '23/2'),
(241, '24/1'),
(242, '24/2'),
(251, '25/1'),
(252, '25/2');

INSERT INTO Institucion (nom_inst, abreviatura) VALUES
('Escuela Superior de Ingeniería Mecánica y Eléctrica Unidad Zacatenco', 'ESIME Zacatenco'),
('Escuela Superior de Ingeniería Mecánica y Eléctrica Unidad Azcapotzalco', 'ESIME Azcapotzalco'),
('Escuela Superior de Ingeniería Química e Industrias Extractivas', 'ESIQIE'),  
('Escuela Superior de Física y Matemáticas', 'ESFM'),
('Escuela Superior de Cómputo', 'ESCOM'),  
('Escuela Nacional de Ciencias Biológicas', 'ENCB'),
('Escuela Superior de Ingeniería y Arquitectura Unidad Zacatenco', 'ESIA Zacatenco'),
('Escuela Superior de Ingeniería y Arquitectura Unidad Ticomán', 'ESIA Ticomán'),
('Escuela Superior de Comercio y Administración Unidad Santo Tomás', 'ESCA Santo Tomás'),
('Escuela Superior de Comercio y Administración Unidad Tepepan', 'ESCA Tepepan'),
('Escuela Superior de Turismo', 'EST'),
('Escuela Superior de Economía', 'ESE'),
('Unidad Profesional Interdisciplinaria de Ingeniería y Ciencias Sociales y Administrativas', 'UPIICSA'),
('Unidad Profesional Interdisciplinaria de Biotecnología', 'UPIBI'),
('Unidad Profesional Interdisciplinaria de Ingeniería Campus Guanajuato', 'UPIIG'),
('Escuela Superior de Enfermería y Obstetricia', 'ESEO'),
('Escuela Nacional de Medicina y Homeopatía', 'ENMH'),
('Escuela Superior de Medicina', 'ESM');

-- ============================================================================
-- (2) Carrera & Plan_Estudios
-- ============================================================================
INSERT INTO Carrera (desc_carr, abr_carr, no_sem, id_inst, cred_total, max_semestres) VALUES
('Ingeniería Industrial', 'I', 8, 13, 273, 12),
('Ingeniería en Informática', 'N', 8, 13, 362, 12),
('Ingeniería en Transporte', 'T', 8, 13, 339, 12),
('Administración Industrial', 'A', 8, 13, 338, 12),
('Ciencias de la Informática', 'C', 8, 13, 300, 12);

INSERT INTO Plan_Estudios (desc_plan, no_plan, abr_carr) VALUES
('Plan 2020', 20, 'A'),
('Plan 2010', 10, 'A'),
('Plan 2021', 21, 'N'), 
('Plan 2010', 10, 'N'), 
('Plan 2021', 20, 'T'), 
('Plan 2010', 10, 'I'),
('Plan 2021', 21, 'I');

-- ============================================================================
-- (3) Edificio & Academia
-- ============================================================================
INSERT INTO Edificio(desc_edificio, abr_edificio, id_inst) VALUES 
('Ingeniería', 'CI', 13),
('Ligeros', 'LL', 13),
('Pesados', 'LE', 13),
('Básicas', 'CB', 13),
('Sociales', 'CS', 13);

INSERT INTO Academia (nom_academia, id_edificio) VALUES
('Matemáticas', 4),
('Informática', 1),
('Fisica', 4),
('Computación', 1),
('Administración', 5),
('Humanidades y Ciencias Sociales', 4),
('Laboratorio de Electricidad y Control', 3),
('Producción', 1),
('Quimica', 4),
('Derecho', 5),
('Finanzas', 5),
('Mercadotecnia y Recursos Humanos', 5),
('Economia', 5),
('Tecnologia informatica', 5),
('Ciencias Basicas de la Ingenieria', 1),
('Ingeneria Industrial', 1),
('Investigacion de Operaciones', 1),
('Sistemas de Transporte', 1),
('Tecnologias Ferroviarias', 3),
('Laboratorios de Procesos de Manufactura', 3),
('Laboratorios de Control de Calidad', 3),
('Laboratorios de Ingenieria de Metodos', 3),
('Laboratorios de Sistemas Automotrices', 3),
('Laboratorios de Automatizacion y Robotica', 3);

-- ============================================================================
-- (4) Materia & Mapa_Curricular
-- ============================================================================
-- Ingenieria en Informatica
-- Semestre 1
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Matemáticas discretas', 3, 1, 1),
('Obligatoria', 'Fundamentos de física', 4, 0, 3),
('Obligatoria', 'Física general experimental', 0, 2, 3),
('Obligatoria', 'Comunicación profesional interdisciplinaria', 2, 1, 6),
('Obligatoria', 'Fundamentos de administración', 3, 1, 5),
('Obligatoria', 'Responsabilidad social y ética', 2, 1, 6),
('Obligatoria', 'Lógica de programación', 2, 2, 2);

-- Semestre 2
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Cálculo diferencial e integral', 3, 1, 1),
('Obligatoria', 'Psicología en el trabajo', 2, 1, 6),
('Obligatoria', 'Metodología de la investigación', 2, 1, 6),
('Obligatoria', 'Sistemas digitales', 1, 2, 2),
('Obligatoria', 'Aplicación de sistemas digitales', 2, 1, 2),
('Obligatoria', 'Fundamentos de ingeniería de software', 2, 2, 2),
('Obligatoria', 'Estructura de datos', 2, 2, 2),
('Obligatoria', 'Programación de bajo nivel', 2, 2, 2);

-- Semestre 3
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Probabilidad', 3, 1, 1),
('Obligatoria', 'Algoritmos computacionales', 2, 2, 2),
('Obligatoria', 'Ingeniería de requerimientos', 2, 2, 2),
('Obligatoria', 'Diseño de interfaces de usuario', 2, 1, 2),
('Obligatoria', 'Arquitectura y organización de las computadoras', 3, 1, 2),
('Obligatoria', 'Construcción de bases de datos', 2, 2, 2),
('Obligatoria', 'Programación orientada a objetos', 2, 2, 2);

-- Semestre 4
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Estadística', 3, 1, 1),
('Obligatoria', 'Dispositivos programables', 1, 3, 2),
('Obligatoria', 'Ingeniería de diseño', 2, 2, 2),
('Obligatoria', 'Administración de bases de datos', 2, 2, 2),
('Obligatoria', 'Seguridad informática', 2, 2, 2),
('Obligatoria', 'Sistemas operativos', 3, 1, 2),
('Obligatoria', 'Adquisición de datos', 2, 2, 2);

-- Semestre 5
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Álgebra lineal', 3, 1, 1),
('Obligatoria', 'Métodos numéricos', 3, 1, 1),
('Obligatoria', 'Contabilidad financiera y de costos', 3, 1, 5),
('Obligatoria', 'Aplicación de la ciencia económica', 3, 1, 5),
('Obligatoria', 'Teoría de la computación y compiladores', 3, 1, 2),
('Obligatoria', 'Comunicación de datos', 3, 1, 2),
('Obligatoria', 'Programación WEB', 2, 2, 2);

-- Semestre 6
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Modelos determinísticos de investigación de operaciones', 3, 1, 1),
('Obligatoria', 'Ingeniería económica', 2, 1, 5),
('Obligatoria', 'Presupuesto y finanzas', 3, 1, 5),
('Obligatoria', 'Redes y conectividad', 3, 1, 2),
('Obligatoria', 'Fundamentos de inteligencia artificial', 3, 1, 2),
('Obligatoria', 'Ingeniería de pruebas', 2, 2, 2),
('Obligatoria', 'Programación móvil', 2, 2, 2);

-- Semestre 7
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Redes y modelos de simulación', 3, 1, 2),
('Obligatoria', 'Administración estratégica', 2, 2, 5),
('Obligatoria', 'Legislación informática', 3, 1, 2),
('Obligatoria', 'Formulación y evaluación de proyectos', 1, 3, 5),
('Obligatoria', 'Ingeniería del conocimiento', 2, 2, 2),
('Obligatoria', 'Internet de las cosas', 2, 2, 2),
('Obligatoria', 'Seguridad en redes', 3, 1, 2);

-- Semestre 8
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Habilidades directivas', 1, 2, 5),
('Obligatoria', 'Informática empresarial', 2, 1, 2),
('Obligatoria', 'Proyecto de titulación', 0, 3, 2),
('Obligatoria', 'Gestión de proyectos', 1, 3, 5),
('Obligatoria', 'Calidad y normalización de software', 2, 2, 2),
('Obligatoria', 'Administración de tecnologías', 2, 2, 2),
('Obligatoria', 'Fundamentos de analítica de datos', 2, 2, 2),
('Obligatoria', 'Computación en la nube', 2, 2, 2);

-- Optativas 
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Optativa', 'Hackeo ético (Informática)', 2, 1, 2),
('Optativa', 'Virología y criptografía (Computación)', 2, 1, 4),
('Optativa', 'Monitoreo y administración de redes (Computación)', 2, 1, 4),
('Optativa', 'Escenarios virtuales (Computación)', 2, 1, 4),
('Optativa', 'Ambientes virtuales inmersivos (Computación)', 2, 1, 4),
('Optativa', 'Simuladores virtuales (Computación)', 2, 1, 4),
('Optativa', 'Sistemas embebidos (Laboratorio de electricidad y control)', 2, 1, 7),
('Optativa', 'Informática en ambientes productivos (Producción)', 2, 1, 8),
('Optativa', 'Big Data y toma de decisiones (Informática)', 2, 1, 2);

--  Materias Ingenieria Industrial (Se omiten las materias que ya se registraron)
-- Semestre 1
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Cálculo vectorial', 3, 0, 15), -- Ciencias Basicas de la Ingenieria
('Obligatoria', 'Dibujo industrial asistido por computadora', 1, 2, 16), -- Ingenieria Industrial
('Obligatoria', 'Tecnologia informática', 1, 3, 2); -- Informática

-- Semestre 2
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Mecánica clasica', 4, 0, 15), -- Ciencias Basicas de la Ingenieria
('Obligatoria', 'Laboratorio de mecánica clásica', 0, 2, 15), -- Ciencias Basicas de la Ingenieria
('Obligatoria', 'Administración de capital humano', 1, 3, 5), -- Administración
('Obligatoria', 'Legislación industrial', 3, 1, 10), -- Derecho 
('Obligatoria', 'Comunicación profesional', 2, 1, 6); -- Humanidades y Ciencias Sociales

-- Semestre 3
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Electromagnetismo', 4, 0, 3), -- Fisica
('Obligatoria', 'Laboratorio de electromagnetismo', 0, 2, 3), -- Fisica
('Obligatoria', 'Métodos matemáticos', 3, 1, 1), -- Matemáticas
('Obligatoria', 'Quimica aplicada', 4, 0, 9), -- Quimica
('Obligatoria', 'Laboratorio de química aplicada', 0, 2, 9), -- Quimica
('Obligatoria', 'Mecánica de materiales', 2, 1, 15), -- Ciencias Basicas de la Ingenieria
('Obligatoria', 'Diseño y evaluación de estándares de trabajo', 0, 2, 16), -- Ingenieria Industrial
('Obligatoria', 'Productividad y diseño del trabajo', 3, 0, 16); -- Ingenieria Industrial

-- Semestre 4
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Nonnalización y metrologia dimensional', 1, 2, 16), -- Ingenieria Industrial
('Obligatoria', 'Dinamica de mecanismos', 2, 1, 15), -- Ciencias Basicas de la Ingenieria
('Obligatoria', 'Quimica industrial', 4, 0, 9), -- Quimica
('Obligatoria', 'Laboratorio de quimica industrial', 0, 2, 9), -- Quimica
('Obligatoria', 'Electricidad y electrónica', 3, 0, 7), -- Laboratorio de Electricidad y Control
('Obligatoria', 'Tecnologia de materiales', 3, 0, 20), -- Laboratorios de Procesos de Manufactura
('Obligatoria', 'Sistemas neumáticos hidráulicos', 1, 2, 23); -- Laboratorios de Sistemas Automotrices

-- Semestre 5
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Plantas y procesos industriales', 3, 0, 16), -- Ingenieria Industrial
('Obligatoria', 'Electricidad aplicada', 1, 1, 7), -- Laboratorio de Electricidad y Control
('Obligatoria', 'Determinación y aplicación de estándares', 3, 0, 16), -- Ingenieria Industrial
('Obligatoria', 'Ingenieria de estándares', 0, 2, 16), -- Ingenieria Industrial
('Obligatoria', 'Pruebas de control de calidad', 0, 3, 21), -- Laboratorios de Control de Calidad
('Obligatoria', 'instrumentación y control', 3, 0, 7), -- Laboratorio de Electricidad y Control
('Obligatoria', 'Planeación financiera', 3, 1, 11), -- Finanzas
('Obligatoria', 'Mercadotecnia', 3, 1, 12), -- Mercadotecnia y Recursos Humanos
('Obligatoria', 'Planeación y control de imentarios', 3, 1, 16); -- Ingenieria Industrial

-- Semestre 6
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Modelos estocásticos de investigación de operaciones', 3, 1, 17), -- Investigacion de Operaciones
('Obligatoria', 'Planeación y control maestro de la producción', 3, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Conformado de materiales', 1, 1, 20), -- Laboratorios de Procesos de Manufactura
('Obligatoria', 'Manufactura esbelta', 2, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Distribución de planta y manejo de materiales', 3, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Sistemas hibridos', 1, 1, 2), -- Informática
('Obligatoria', 'Manufactura integral', 2, 1, 16); -- Ingenieria Industrial

-- Semestre 7
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Mecanizado industrial', 1, 1, 20), -- Laboratorios de Procesos de Manufactura
('Obligatoria', 'Manufactura aditiva y sustractiva', 1, 2, 20), -- Laboratorios de Procesos de Manufactura
('Obligatoria', 'Mantenimiento', 3, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Seguridad y salud en el trabajo', 3, 1, 16), -- Ingenieria Industrial 
('Obligatoria', 'Logistica', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Simulación de sistemas', 3, 1, 2), -- Informática
('Obligatoria', 'Gestión de la innovación', 2, 1, 5); -- Administración

-- Semestre 8
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Gestión de la cadena de suministro', 2, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Gestión ambiental', 3, 1, 9), -- Quimica
('Obligatoria', 'Sistemas integrados de manufactura', 2, 2, 16), -- Ingenieria Industrial
('Obligatoria', 'Gestión de proyectos', 1, 3, 5), -- Administración
('Obligatoria', 'Emprendimiento', 1, 2, 5), -- Administración
('Obligatoria', 'Sistemas de gestión de calidad', 1, 2, 21), -- Laboratorios de Control de Calidad
('Obligatoria', 'Habilidades directivas', 1, 2, 5); -- Administración

-- Optativas
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Optativa', 'Diseño y validación de un prototipo', 1, 2, 16), -- Ingenieria Industrial
('Optativa', 'Desarrollo del producto', 1, 2, 16), -- Ingenieria Industrial
('Optativa', 'Planificación avanzada de la calidad del producto', 1, 2, 21), -- Laboratorios de Control de Calidad
('Optativa', 'Seguridad en el trabajo', 1, 2, 16), -- Ingenieria Industrial
('Optativa', 'Salud en el trabajo', 1, 2, 16), -- Ingenieria Industrial
('Optativa', 'Gestión de riesgo y protección civil', 1, 2, 16), -- Ingenieria Industrial
('Optativa', 'Ingenieria de operaciones', 1, 2, 17), -- Investigacion de Operaciones
('Optativa', 'Solución a problemas de la alta dirección', 1, 2, 5), -- Administración
('Optativa', 'Implementación de sistemas de gestión', 1, 2, 5), -- Administración
('Optativa', 'Tecnologias inteligentes', 1, 2, 2), -- Informática
('Optativa', 'Integración de las tecnologías en la industria 5.0', 1, 2, 2), -- Informática
('Optativa', 'Comercialización internacional y digital', 1, 2, 13); -- Economia

-- Ingenieria en transporte
-- Semestre 1
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Fundamentos matemáticos', 4, 0, 15), -- Ciencias Basicas de la Ingenieria
('Obligatoria', 'Elementos del cálculo vectorial', 3, 0, 15), -- Ciencias Basicas de la Ingenieria
('Obligatoria', 'Dibujo asistido por computadora', 1, 3, 16), -- Ingenieria Industrial
('Obligatoria', 'Sistemas y la ingenieria en transporte', 3, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Metodologia de la ingenieria', 2, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Comunicación profesional interdisciplinaria', 2, 1, 6); -- Humanidades y Ciencias Sociales

-- Semestre 2
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Mecánica clásica', 4, 0, 15), -- Ciencias Basicas de la Ingenieria
('Obligatoria', 'Laboratorio de mecánica clásica', 0, 2, 15), -- Ciencias Basicas de la Ingenieria
('Obligatoria', 'Proyecto de vias terrestres', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Sistemas de información geográfica', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Sistema de transporte carretero', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Sistema de transporte ferroviario', 2, 1, 18); -- Sistemas de Transporte

-- Semestre 3
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Química energética y ambiental', 4, 0, 9), -- Quimica
('Obligatoria', 'Laboratorio de química energética y ambiental', 0, 2, 9), -- Quimica
('Obligatoria', 'Sistema de transporte marítimo', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Sistema de transporte aéreo', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Programación y bases de datos', 2, 1, 2); -- Informática

-- Semestre 4
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Tecnología de vehículos y laboratorios', 3, 1, 23), -- Laboratorios de Sistemas Automotrices
('Obligatoria', 'Sistema de transporte multimodal', 3, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Ingeniería de tránsito', 3, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Legislación para el transporte', 3, 1, 10), -- Derecho
('Obligatoria', 'Tecnología aplicada al transporte', 2, 1, 18); -- Sistemas de Transporte

-- Semestre 5
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Matemáticas aplicadas', 3, 1, 1), -- Matemáticas
('Obligatoria', 'Estadística aplicada', 3, 1, 1), -- Matemáticas
('Obligatoria', 'Administración estratégica para el transporte', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Gestión y seguridad de pasajeros y carga', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Cadena de suministro de proceso', 3, 1, 16); -- Ingenieria Industrial

-- Semestre 6
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Macroeconomía', 3, 1, 13), -- Economia
('Obligatoria', 'Capital humano en empresas de transporte', 3, 1, 5), -- Administración
('Obligatoria', 'Ingeniería en transporte terrestre', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Planeación del transporte', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Cadena de suministro, almacenes e inventarios', 2, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Economía de la ingeniería', 3, 1, 13); -- Economia

-- Semestre 7
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Modelos de reemplazo y mantenimiento', 2, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Ingeniería en transporte aéreo', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Ingeniería en transporte marítimo', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Cadena de suministro diseño de red', 2, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Seguridad integral del transporte', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Modelos de transporte', 2, 1, 18); -- Sistemas de Transporte

-- Semestre 8
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Proyecto de titulación', 1, 3, 18), -- Sistemas de Transporte
('Obligatoria', 'Gestión integral de proyectos de transporte', 1, 3, 18), -- Sistemas de Transporte
('Obligatoria', 'Dirección y operación de terminales', 2, 2, 18), -- Sistemas de Transporte
('Obligatoria', 'Cadena de suministro global', 2, 1, 16), -- Ingenieria Industrial
('Obligatoria', 'Dirección y operación de flotas', 2, 2, 18), -- Sistemas de Transporte
('Obligatoria', 'Modelos de transporte aplicación', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Calidad de servicio en empresas de transporte', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Mercados internacionales', 2, 1, 13); -- Economia

-- Optativas
INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Optativa', 'Ingeniería de operaciones para la cadena de suministro', 2, 1, 16), -- Ingenieria Industrial
('Optativa', 'Implementación de sistemas de gestión para el transporte', 2, 1, 18), -- Sistemas de Transporte
('Optativa', 'Gobierno corporativo', 2, 1, 5), -- Administración
('Optativa', 'Transporte y regionalización económica', 2, 1, 13), -- Economia
('Optativa', 'Economía social y su impacto en el transporte', 2, 1, 13), -- Economia
('Optativa', 'Economía del transporte y sustentabilidad', 2, 1, 13), -- Economia
('Optativa', 'Derecho corporativo en el transporte', 2, 1, 10), -- Derecho
('Optativa', 'Derecho del trabajo en el transporte', 2, 1, 10), -- Derecho
('Optativa', 'Legislación específica para el transporte', 2, 1, 10), -- Derecho
('Optativa', 'Métodos para la demanda', 2, 1, 17), -- Investigacion de Operaciones
('Optativa', 'Administración de la demanda', 2, 1, 17), -- Investigacion de Operaciones
('Optativa', 'Simulación de sistemas para la demanda', 2, 1, 17); -- Investigacion de Operaciones

INSERT INTO Materia (tipo_materia, nom_materia, horas_teoria, horas_prac, id_academia) VALUES
('Obligatoria', 'Introducción a la ingeniería en transporte', 3, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Cálculo diferencial', 3, 1, 1), -- Matemáticas
('Obligatoria', 'Electricidad y magnetismo', 4, 0, 3), -- Física
('Obligatoria', 'Laboratorio de electricidad y magnetismo', 0, 2, 3), -- Física
('Obligatoria', 'Probabilidad y estadística', 3, 1, 1), -- Matemáticas
('Obligatoria', 'Investigación de operaciones', 3, 1, 17), -- Investigación de Operaciones
('Obligatoria', 'Logística y transporte multimodal', 2, 1, 18), -- Sistemas de Transporte
('Obligatoria', 'Seminario de ingeniería en transporte', 2, 2, 18); -- Sistemas de Transporte

-- Semestre 1
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 1, 1, 7, '01'),  -- Matemáticas discretas
(3, 'N', 2, 1, 8, '02'),  -- Fundamentos de física
(3, 'N', 3, 1, 2, '03'),  -- Física general experimental
(3, 'N', 4, 1, 5, '04'),  -- Comunicación profesional interdisciplinaria
(3, 'N', 5, 1, 7, '05'),  -- Fundamentos de administración
(3, 'N', 6, 1, 5, '06'),  -- Responsabilidad social y ética
(3, 'N', 7, 1, 6, '07');  -- Lógica de programación

-- Semestre 2
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 8, 2, 7, '01'),  -- Cálculo diferencial e integral
(3, 'N', 9, 2, 5, '02'),  -- Psicología en el trabajo
(3, 'N', 10, 2, 5, '03'), -- Metodología de la investigación
(3, 'N', 11, 2, 4, '04'), -- Sistemas digitales
(3, 'N', 12, 2, 5, '05'), -- Aplicación de sistemas digitales
(3, 'N', 13, 2, 6, '06'), -- Fundamentos de ingeniería de software
(3, 'N', 14, 2, 6, '07'), -- Estructura de datos
(3, 'N', 15, 2, 6, '08'); -- Programación de bajo nivel

-- Semestre 3
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 16, 3, 7, '01'), -- Probabilidad
(3, 'N', 17, 3, 6, '02'), -- Algoritmos computacionales
(3, 'N', 18, 3, 6, '03'), -- Ingeniería de requerimientos
(3, 'N', 19, 3, 5, '04'), -- Diseño de interfaces de usuario
(3, 'N', 20, 3, 7, '05'), -- Arquitectura y organización de las computadoras
(3, 'N', 21, 3, 6, '06'), -- Construcción de bases de datos
(3, 'N', 22, 3, 6, '07'); -- Programación orientada a objetos

-- Semestre 4
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 23, 4, 7, '01'), -- Estadística
(3, 'N', 24, 4, 5, '02'), -- Dispositivos programables
(3, 'N', 25, 4, 6, '03'), -- Ingeniería de diseño
(3, 'N', 26, 4, 6, '04'), -- Administración de bases de datos
(3, 'N', 27, 4, 6, '05'), -- Seguridad informática
(3, 'N', 28, 4, 7, '06'), -- Sistemas operativos
(3, 'N', 29, 4, 6, '07'); -- Adquisición de datos

-- Semestre 5
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 30, 5, 7, '01'), -- Álgebra lineal
(3, 'N', 31, 5, 7, '02'), -- Métodos numéricos
(3, 'N', 32, 5, 7, '03'), -- Contabilidad financiera y de costos
(3, 'N', 33, 5, 7, '04'), -- Aplicación de la ciencia económica
(3, 'N', 34, 5, 7, '05'), -- Teoría de la computación y compiladores
(3, 'N', 35, 5, 7, '06'), -- Comunicación de datos
(3, 'N', 36, 5, 6, '07'); -- Programación WEB

-- Semestre 6 
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 37, 6, 7, '01'), -- Modelos determinísticos de investigación de operaciones
(3, 'N', 38, 6, 5, '02'), -- Ingeniería económica
(3, 'N', 39, 6, 7, '03'), -- Presupuesto y finanzas
(3, 'N', 40, 6, 7, '04'), -- Redes y conectividad
(3, 'N', 41, 6, 7, '05'), -- Fundamentos de inteligencia artificial
(3, 'N', 42, 6, 6, '06'), -- Ingeniería de pruebas
(3, 'N', 43, 6, 6, '07'); -- Programación móvil

-- Semestre 7
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 44, 7, 7, '01'), -- Redes y modelos de simulación
(3, 'N', 45, 7, 6, '02'), -- Administración estratégica
(3, 'N', 46, 7, 7, '03'), -- Legislación informática
(3, 'N', 47, 7, 5, '04'), -- Formulación y evaluación de proyectos
(3, 'N', 48, 7, 6, '05'), -- Ingeniería del conocimiento
(3, 'N', 49, 7, 6, '06'), -- Internet de las cosas
(3, 'N', 50, 7, 7, '07'); -- Seguridad en redes

-- Semestre 8
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 51, 8, 4, '01'), -- Habilidades directivas
(3, 'N', 52, 8, 5, '02'), -- Informática empresarial
(3, 'N', 53, 8, 3, '03'), -- Proyecto de titulación
(3, 'N', 54, 8, 5, '04'), -- Gestión de proyectos
(3, 'N', 55, 8, 6, '05'), -- Calidad y normalización de software
(3, 'N', 56, 8, 6, '06'), -- Administración de tecnologías
(3, 'N', 57, 8, 6, '07'), -- Fundamentos de analítica de datos
(3, 'N', 58, 8, 6, '08'); -- Computación en la nube

-- Optativas informática
-- Optativas Semestre 5
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 59, 5, 5, '08'),  -- Hackeo ético
(3, 'N', 62, 5, 5, '09'),  -- Escenarios virtuales
(3, 'N', 65, 5, 5, '10');  -- Sistemas embebidos

-- Optativas Semestre 6
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 60, 6, 5, '08'),  -- Virología y criptografía
(3, 'N', 63, 6, 5, '09'),  -- Ambientes virtuales inmersivos
(3, 'N', 66, 6, 5, '10');  -- Informática en ambientes productivos

-- Optativas Semestre 7
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(3, 'N', 61, 7, 5, '08'),  -- Monitoreo y administración de redes
(3, 'N', 64, 7, 5, '09'),  -- Simuladores virtuales
(3, 'N', 67, 7, 5, '10');  -- Big data y toma de decisiones

-- Mapa Curricular Ingenieria Industrial
-- Ingeniería Industrial, Plan 2022 (id_plan = 7)

-- Semestre 1
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 193, 1, 6, '01'),-- Calculo diferencial
(7, 'I', 68, 1, 7, '02'),-- Cálculo vectorial
(7, 'I', 69, 1, 4, '03'),-- Dibujo industrial asistido por computadora
(7, 'I', 70, 1, 5, '04'), -- Tecnologia informática
(7, 'I', 5, 1, 7, '05'), -- Fundamentos de administración
(7, 'I', 10, 1, 5, '06'), -- Metodología de la investigación
(7, 'I', 6, 1, 5, '07'); -- Responsabilidad social y ética

-- Semestre 2
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 71, 2, 8, '01'), -- Mecánica clasica
(7, 'I', 72, 2, 2, '02'), -- Laboratorio de mecánica clásica
(7, 'I', 8, 2, 7, '03'), -- Cálculo integral
(7, 'I', 73, 2, 5, '04'), -- Administración de capital humano
(7, 'I', 74, 2, 7, '05'), -- Legislación industrial
(7, 'I', 75, 2, 5, '06'), -- Comunicación profesional
(7, 'I', 9, 2, 5, '07'), -- Psicología en el trabajo
(7, 'I', 16, 2, 7, '08'); -- Probabilidad

-- Semestre 3
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 23, 3, 7, '01'), -- Estadística
(7, 'I', 76, 3, 8, '02'), -- Electromagnetismo
(7, 'I', 77, 3, 2, '03'), -- Laboratorio de electromagnetismo
(7, 'I', 78, 3, 7, '04'), -- Métodos matemáticos
(7, 'I', 79, 3, 8, '05'), -- Quimica aplicada
(7, 'I', 80, 3, 2, '06'), -- Laboratorio de química aplicada
(7, 'I', 33, 3, 7, '07'), -- Economia
(7, 'I', 81, 3, 5, '08'), -- Mecánica de materiales
(7, 'I', 82, 3, 2, '09'), -- Diseño y evaluación de estándares de trabajo
(7, 'I', 83, 3, 6, '10'); -- Productividad y diseño del trabajo

-- Semestre 4
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 84, 4, 4, '01'), -- Nonnalización y metrologia dimensional
(7, 'I', 30, 4, 7, '02'), -- Álgebra lineal
(7, 'I', 85, 4, 5, '03'), -- Dinamica de mecanismos
(7, 'I', 86, 4, 8, '04'), -- Quimica industrial
(7, 'I', 87, 4, 2, '05'), -- Laboratorio de quimica industrial
(7, 'I', 88, 4, 6, '06'), -- Electricidad y electrónica
(7, 'I', 89, 4, 6, '07'), -- Tecnologia de materiales
(7, 'I', 90, 4, 4, '08'), -- Sistemas neumáticos hidráulicos
(7, 'I', 32, 4, 7, '09'); -- Contabilidad y costos

-- Semestre 5
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 91, 5, 6, '01'), -- Plantas y procesos industriales
(7, 'I', 92, 5, 3, '02'), -- Electricidad aplicada
(7, 'I', 93, 5, 6, '03'), -- Determinación y aplicación de estandares
(7, 'I', 94, 5, 3, '04'), -- Ingenieria de estandares
(7, 'I', 95, 5, 4, '05'), -- Pruebas de control de calidad
(7, 'I', 37, 5, 7, '06'), -- Modelos determinísticos de investigación de operaciones
(7, 'I', 96, 5, 6, '07'), -- instrumentación y control
(7, 'I', 97, 5, 7, '08'), -- Planeación financiera
(7, 'I', 98, 5, 7, '09'), -- Mercadotecnia
(7, 'I', 99, 5, 7, '10'); -- Planeación y control de inventarios

-- Semestre 6
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 100, 6, 7, '01'), -- Modelos estocásticos de investigación de operaciones
(7, 'I', 38, 6, 5, '02'), -- Ingeniería económica
(7, 'I', 101, 6, 7, '03'), -- Planeación y control maestro de la producción
(7, 'I', 102, 6, 3, '04'), -- Conformado de materiales
(7, 'I', 103, 6, 5, '05'), -- Manufactura esbelta
(7, 'I', 104, 6, 7, '06'), -- Distribución de planta y manejo de materiales
(7, 'I', 45, 6, 6, '07'), -- Administración estratégica
(7, 'I', 105, 6, 3, '08'), -- Sistemas hibridos
(7, 'I', 106, 6, 5, '09'); -- Manufactura integral

-- Semestre 7
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 107, 7, 3, '01'), -- Mecanizado industrial
(7, 'I', 108, 7, 4, '02'), -- Manufactura aditiva y sustractiva
(7, 'I', 47, 7, 5, '03'), -- Formulación y evaluación de proyectos
(7, 'I', 109, 7, 7, '04'), -- Mantenimiento
(7, 'I', 110, 7, 7, '05'), -- Seguridad y salud en el trabajo
(7, 'I', 111, 7, 5, '06'), -- Logistica
(7, 'I', 112, 7, 7, '07'), -- Simulación de sistemas
(7, 'I', 113, 7, 5, '08'); -- Gestión de la innovación

-- Semestre 8
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 114, 8, 5, '01'), -- Gestión de la cadena de suministro
(7, 'I', 115, 8, 7, '02'), -- Gestión ambiental
(7, 'I', 116, 8, 6, '03'), -- Sistemas integrados de manufactura
(7, 'I', 54, 8, 5, '04'), -- Gestión de proyectos
(7, 'I', 118, 8, 4, '05'), -- Emprendimiento
(7, 'I', 119, 8, 4, '06'), -- Sistemas de gestión de calidad
(7, 'I', 120, 8, 4, '07'); -- Habilidades directivas

-- Optativas 6to Semestre
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 121, 6, 4, '10'),
(7, 'I', 124, 6, 4, '11'),  -- Seguridad en el trabajo
(7, 'I', 127, 6, 4, '12'),  -- Ingeniería de operaciones
(7, 'I', 130, 6, 4, '13');  -- Tecnologias inteligentes

-- Semestre 7
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 122, 7, 4, '09'),  -- Desarrollo del producto
(7, 'I', 125, 7, 4, '10'),  -- Salud en el trabajo
(7, 'I', 128, 7, 4, '11'),  -- Solución a problemas de la alta dirección
(7, 'I', 131, 7, 4, '12');  -- Integración de las tecnologías en la industria 5.0

-- Semestre 8
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(7, 'I', 123, 8, 4, '08'),  -- Planificación avanzada de la calidad del producto
(7, 'I', 126, 8, 4, '09'),  -- Gestión de riesgo y protección civil
(7, 'I', 129, 8, 4, '10'),  -- Implementación de sistemas de gestión
(7, 'I', 132, 8, 4, '11');  -- Comercialización internacional y digital

-- Ingeniería en Transporte, Plan 2020 (id_plan = 5)

-- Semestre 1
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(5, 'T', 133, 1, 8, '01'), -- Fundamentos matemáticos
(5, 'T', 134, 1, 6, '02'), -- Elementos del cálculo vectorial
(5, 'T', 135, 1, 5, '03'), -- Dibujo asistido por computadora
(5, 'T', 136, 1, 7, '04'), -- Sistemas y la ingenieria en transporte
(5, 'T', 137, 1, 5, '05'), -- Metodologia de la ingenieria
(5, 'T', 4, 1, 5, '06'), -- Comunicación profesional interdisciplinaria
(5, 'T', 192, 1, 4, '07'); -- Introducción a la ingeniería en transporte

-- Semestre 2
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(5, 'T', 72, 2, 8, '01'), -- Mecánica clasica
(5, 'T', 73, 2, 2, '02'), -- Laboratorio de mecánica clásica
(5, 'T', 193, 2, 8, '03'), -- Cálculo diferencial
(5, 'T', 141, 2, 5, '04'), -- Proyecto de vias terrestres
(5, 'T', 142, 2, 5, '05'), -- Sistemas de información geográfica
(5, 'T', 143, 2, 5, '06'), -- Sistema de transporte carretero
(5, 'T', 144, 2, 5, '07'); -- Sistema de transporte ferroviario

-- Semestre 3
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(5, 'T', 145, 3, 8, '01'), -- Química energética y ambiental
(5, 'T', 146, 3, 2, '02'), -- Laboratorio de química energética y ambiental
(5, 'T', 16, 3, 7, '03'), -- Probabilidad
(5, 'T', 147, 3, 5, '04'), -- Sistema de transporte marítimo
(5, 'T', 148, 3, 5, '05'), -- Sistema de transporte aéreo
(5, 'T', 149, 3, 5, '06'), -- Programación y bases de datos
(5, 'T', 194, 3, 8, '07'), -- Electricidad y magnetismo
(5, 'T', 195, 3, 2, '08'); -- Laboratorio de electricidad y magnetismo

-- Semestre 4
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(5, 'T', 150, 4, 7, '01'), -- Tecnología de vehículos y laboratorios
(5, 'T', 23, 4, 7, '02'), -- Estadística
(5, 'T', 151, 4, 7, '03'), -- Sistema de transporte multimodal
(5, 'T', 152, 4, 7, '04'), -- Ingeniería de tránsito
(5, 'T', 153, 4, 7, '05'), -- Legislación para el transporte
(5, 'T', 154, 4, 5, '06'), -- Tecnología aplicada al transporte
(5, 'T', 196, 4, 7, '07'); -- Probabilidad y estadística

-- Semestre 5
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(5, 'T', 155, 5, 7, '01'), -- Matemáticas aplicadas
(5, 'T', 156, 5, 7, '02'), -- Estadística aplicada
(5, 'T', 30, 5, 7, '03'), -- Álgebra lineal
(5, 'T', 157, 5, 5, '04'), -- Administración estratégica para el transporte
(5, 'T', 158, 5, 5, '05'), -- Gestión y seguridad de pasajeros y carga
(5, 'T', 159, 5, 7, '06'), -- Cadena de suministro de proceso
(5, 'T', 31, 5, 7, '07'); -- Métodos numéricos

-- Semestre 6
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(5, 'T', 160, 6, 7, '01'), -- Macroeconomía
(5, 'T', 161, 6, 7, '02'), -- Capital humano en empresas de transporte
(5, 'T', 38, 6, 5, '03'), -- Ingeniería económica
(5, 'T', 162, 6, 5, '04'), -- Ingeniería en transporte terrestre
(5, 'T', 163, 6, 5, '05'), -- Planeación del transporte
(5, 'T', 164, 6, 5, '06'), -- Cadena de suministro, almacenes e inventarios
(5, 'T', 165, 6, 7, '07'), -- Economía de la ingeniería
(5, 'T', 197, 6, 7, '08'); -- Investigación de operaciones

-- Semestre 7
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(5, 'T', 166, 7, 5, '01'), -- Modelos de reemplazo y mantenimiento
(5, 'T', 47, 7, 5, '02'), -- Formulación y evaluación de proyectos
(5, 'T', 167, 7, 5, '03'), -- Ingeniería en transporte aéreo
(5, 'T', 168, 7, 5, '04'), -- Ingeniería en transporte marítimo
(5, 'T', 169, 7, 5, '05'), -- Cadena de suministro diseño de red
(5, 'T', 170, 7, 5, '06'), -- Seguridad integral del transporte
(5, 'T', 171, 7, 5, '07'), -- Modelos de transporte
(5, 'T', 198, 7, 5, '08'); -- Logística y transporte multimodal

-- Semestre 8
INSERT INTO Mapa_Curricular (id_plan, abr_carr, id_materia, semestre, creditos, no_materia) VALUES
(5, 'T', 172, 8, 5, '01'), -- Proyecto de titulación
(5, 'T', 173, 8, 5, '02'), -- Gestión integral de proyectos de transporte
(5, 'T', 174, 8, 6, '03'), -- Dirección y operación de terminales
(5, 'T', 175, 8, 5, '04'), -- Cadena de suministro global
(5, 'T', 176, 8, 6, '05'), -- Dirección y operación de flotas
(5, 'T', 177, 8, 5, '06'), -- Modelos de transporte aplicación
(5, 'T', 178, 8, 5, '07'), -- Calidad de servicio en empresas de transporte
(5, 'T', 179, 8, 5, '08'), -- Mercados internacionales
(5, 'T', 199, 8, 4, '09'); -- Seminario de ingeniería en transporte

-- ============================================================================
-- (5) Docente
-- ============================================================================
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(1, 'Juan', 'Pérez', 'García', 'PGAJ850101A45', 'juan.perez@example.com', 'jperez@ipn.mx', '5551234567', 'Av. de los Maestros', '100', 'A', 'Lindavista', 'Gustavo A. Madero', 77520),
(2, 'María', 'López', 'Martínez', 'LMMR860202B56', 'maria.lopez@example.com', 'mlopez@ipn.mx', '5552345678', 'Calz. de Guadalupe', '250', '2', 'Industrial', 'Gustavo A. Madero', 77000),
(3, 'Carlos', 'Sánchez', 'Hernández', 'SHCJ870303C67', 'carlos.sanchez@example.com', 'csanchez@ipn.mx', '5553456789', 'Av. Instituto Politécnico Nacional', '500', '1', 'Zacatenco', 'Gustavo A. Madero', 77380),
(4, 'Ana', 'Rodríguez', 'Núñez', 'RANC880404D78', 'ana.rodriguez@example.com', 'arodriguez@ipn.mx', '5554567890', 'Calle de la Reforma', '10', '3', 'Polanco', 'Miguel Hidalgo', 11560),
(5, 'Luis', 'Fernández', 'Ramos', 'FRLJ890505E89', 'luis.fernandez@example.com', 'lfernandez@ipn.mx', '5555678901', 'Av. Insurgentes Sur', '1500', '4', 'Roma Sur', 'Cuauhtémoc', 6760),
(6, 'Sofía', 'Gómez', 'Vázquez', 'GVSM900606F90', 'sofia.gomez@example.com', 'sgomez@ipn.mx', '5556789012', 'Eje Central Lázaro Cárdenas', '50', '5', 'Centro Histórico', 'Cuauhtémoc', 6000),
(7, 'José', 'Martínez', 'Ruiz', 'MRJH910707G01', 'jose.martinez@example.com', 'jmartinez@ipn.mx', '5557890123', 'Av. Universidad', '1000', '6', 'Del Valle', 'Benito Juárez', 3100),
(8, 'Laura', 'Hernández', 'González', 'HGLA920808H12', 'laura.hernandez@example.com', 'lhernandez@ipn.mx', '5558901234', 'Calz. de Tlalpan', '3000', '7', 'Villa Olímpica', 'Tlalpan', 14020),
(1, 'Andrés', 'Mendoza', 'Soto', 'MSA930101H23', 'andres.mendoza@example.com', 'amendoza@ipn.mx', '5559012345', 'Av. División del Norte', '2000', '8', 'Del Carmen', 'Coyoacán', 4100),
(2, 'Clara', 'Ramírez', 'Ortiz', 'ROC940202I34', 'clara.ramirez@example.com', 'cramirez@ipn.mx', '5550123456', 'Eje 10 Sur', '100', '9', 'Portales', 'Benito Juárez', 3300),
(3, 'Esteban', 'Morales', 'Domínguez', 'MED950303J45', 'esteban.morales@example.com', 'emorales@ipn.mx', '5551234567', 'Av. Revolución', '500', '10', 'San Pedro de los Pinos', 'Benito Juárez', 1180),
(4, 'Gabriela', 'Pérez', 'Guzmán', 'PGG960404K56', 'gabriela.perez@example.com', 'gperez@ipn.mx', '5552345678', 'Circuito Interior', '100', '11', 'Condesa', 'Cuauhtémoc', 6140),
(5, 'Hugo', 'Jiménez', 'Serrano', 'JSH970505L67', 'hugo.jimenez@example.com', 'hjimenez@ipn.mx', '5553456789', 'Av. Paseo de la Reforma', '400', '12', 'Juárez', 'Cuauhtémoc', 6600),
(6, 'Isabel', 'Díaz', 'Romero', 'DIR980606M78', 'isabel.diaz@example.com', 'idiaz@ipn.mx', '5554567890', 'Calz. México-Tacuba', '200', '13', 'Tacuba', 'Miguel Hidalgo', 11410),
(7, 'Javier', 'Martínez', 'Mendoza', 'MMM990707N89', 'javier.martinez@example.com', 'jmartinez2@ipn.mx', '5555678901', 'Av. Constituyentes', '500', '14', 'Lomas Altas', 'Miguel Hidalgo', 11950),
(8, 'Karen', 'Flores', 'Torres', 'FTK000808O90', 'karen.flores@example.com', 'kflores@ipn.mx', '5556789012', 'Periférico Sur', '4000', '15', 'Jardines del Pedregal', 'Álvaro Obregón', 1070),
(1, 'Lorenzo', 'Ruiz', 'Cruz', 'RCL010909P01', 'lorenzo.ruiz@example.com', 'lruiz@ipn.mx', '5557890123', 'Av. Aztecas', '200', '16', 'Ajusco', 'Coyoacán', 4300),
(2, 'Pedro', 'Gutiérrez', 'López', 'GGLP021010Q12', 'pedro.gutierrez@example.com', 'pg@ipn.mx', '5558901234', 'Calz. Ermita Iztapalapa', '1500', '17', 'Santa María Aztahuacan', 'Iztapalapa', 9500),
(2, 'Alejandra', 'Hernández', 'García', 'HHAG031111R23', 'alejandra.hernandez@example.com', 'ah@ipn.mx', '5559012345', 'Av. Tláhuac', '1000', '18', 'Los Olivos', 'Tláhuac', 13210),
(2, 'Roberto', 'López', 'Martínez', 'LLRM041212S34', 'roberto.lopez@example.com', 'rl@ipn.mx', '5550123456', 'Eje 6 Sur', '200', '19', 'Independencia', 'Benito Juárez', 3600),
(2, 'Diana', 'Flores', 'Pérez', 'FFDP050113T45', 'diana.flores@example.com', 'df@ipn.mx', '5551234567', 'Av. Cuauhtémoc', '500', '20', 'Doctores', 'Cuauhtémoc', 6700),
(2, 'Elena', 'Gómez', 'Fernández', 'GOFE910909A12', 'elena.gomez@example.com', 'egomez@ipn.mx', '5551234567', 'Av. Revolución', '1200', '5', 'Tacubaya', 'Miguel Hidalgo', 11870),
(2, 'Raúl', 'Jiménez', 'Sánchez', 'JISR921010B23', 'raul.jimenez@example.com', 'rjimenez@ipn.mx', '5552345678', 'Calz. México-Tacuba', '800', '1', 'Popotla', 'Miguel Hidalgo', 11400),
(2, 'Fernanda', 'Díaz', 'Ramírez', 'DIRF931111C34', 'fernanda.diaz@example.com', 'fdiaz@ipn.mx', '5553456789', 'Av. Marina Nacional', '350', '2', 'Anáhuac', 'Miguel Hidalgo', 11320),
(2, 'Omar', 'Martínez', 'Morales', 'MMOR941212D45', 'omar.martinez@example.com', 'omartinez@ipn.mx', '5554567890', 'Lago Alberto', '365', '3', 'Polanco', 'Miguel Hidalgo', 11550),
(2, 'Brenda', 'Flores', 'Domínguez', 'FLDO950113E56', 'brenda.flores@example.com', 'bflores@ipn.mx', '5555678901', 'Ejercito Nacional', '840', '4', 'Granada', 'Miguel Hidalgo', 11520),
(4, 'Guillermo', 'Ruiz', 'Cruz', 'RUCR960214F67', 'guillermo.ruiz@example.com', 'gruiz@ipn.mx', '5556789012', 'Av. Universidad', '1800', '1', 'Copilco Universidad', 'Coyoacán', 4310),
(4, 'Patricia', 'Gutiérrez', 'López', 'GULP970315G78', 'patricia.gutierrez@example.com', 'pgutierrez@ipn.mx', '5557890123', 'Miguel Ángel de Quevedo', '610', '2', 'Coyoacán Centro', 'Coyoacán', 4000),
(4, 'Héctor', 'Hernández', 'García', 'HEGA980416H89', 'hector.hernandez@example.com', 'hhernandez@ipn.mx', '5558901234', 'Calz. de Tlalpan', '4800', '3', 'Huipulco', 'Tlalpan', 14370),
(4, 'Lucía', 'López', 'Martínez', 'LOMA990517I90', 'lucia.lopez@example.com', 'llopez@ipn.mx', '5559012345', 'División del Norte', '3200', '4', 'Xotepingo', 'Coyoacán', 4110),
(4, 'Daniel', 'Flores', 'Pérez', 'FLPE000618J01', 'daniel.flores@example.com', 'dflores@ipn.mx', '5550123456', 'Av. Pacífico', '240', '5', 'La Concepción', 'Coyoacán', 4020),(2, 'Mario', 'Andrade', 'Lozano', 'ANLM870619A78', 'mario.andrade@example.com', 'mandrade@ipn.mx', '5551234567', 'Av. de las Torres', '800', '1', 'Campestre Churubusco', 'Coyoacán', 4200),
(4, 'Karla', 'Salazar', 'Vargas', 'SAVK880720B89', 'karla.salazar@example.com', 'ksalazar@ipn.mx', '5552345678', 'Calz. del Hueso', '300', '2', 'Ex Hacienda Coapa', 'Tlalpan', 14390),
(2, 'Jorge', 'Vega', 'Molina', 'VEMO890821C90', 'jorge.vega@example.com', 'jvega@ipn.mx', '5553456789', 'Canal de Miramontes', '1500', '3', 'Narciso Mendoza', 'Tlalpan', 14380),
(4, 'Adriana', 'Ríos', 'Franco', 'RIAF900922D01', 'adriana.rios@example.com', 'arios@ipn.mx', '5554567890', 'Av. Insurgentes Sur', '2000', '4', 'Chimalistac', 'Álvaro Obregón', 10700),
(1, 'Miguel', 'Ramirez', 'Garcia', 'RGMG911023A12', 'miguel.ramirez@example.com', 'mramirez@ipn.mx', '5551234567', 'Av. de los Insurgentes', '100', 'A', 'Lindavista', 'Gustavo A. Madero', 77520),
(1, 'Sofia', 'Lopez', 'Hernandez', 'LOHS921124B23', 'sofia.lopez@example.com', 'slopez@ipn.mx', '5552345678', 'Calz. de las Aguilas', '250', '2', 'Industrial', 'Gustavo A. Madero', 77000),
(1, 'Ricardo', 'Sanchez', 'Martinez', 'SAMR931225C34', 'ricardo.sanchez@example.com', 'rsanchez@ipn.mx', '5553456789', 'Eje Central', '500', '1', 'Zacatenco', 'Gustavo A. Madero', 77380),
(5, 'Valeria', 'Gomez', 'Vazquez', 'GOVL940126D45', 'valeria.gomez@example.com', 'vgomez@ipn.mx', '5554567890', 'Av. Revolucion', '10', '3', 'Polanco', 'Miguel Hidalgo', 11560),
(5, 'Javier', 'Torres', 'Perez', 'TOJV950227E56', 'javier.torres@example.com', 'jtorres@ipn.mx', '5555678901', 'Periferico Sur', '1500', '4', 'Roma Sur', 'Cuauhtemoc', 6760),
(5, 'Brenda', 'Flores', 'Gonzalez', 'FLBR960328F67', 'brenda.flores@example.com', 'bflores@ipn.mx', '5556789012', 'Calz. Ermita Iztapalapa', '50', '5', 'Centro Historico', 'Cuauhtemoc', 6000),
(6, 'Esteban', 'Ruiz', 'Cruz', 'RUES970429G78', 'esteban.ruiz@example.com', 'eruiz@ipn.mx', '5557890123', 'Av. Tlahuac', '1000', '6', 'Del Valle', 'Benito Juarez', 3100),
(6, 'Ana', 'Diaz', 'Romero', 'DIAN980530H89', 'ana.diaz@example.com', 'adiaz@ipn.mx', '5558901234', 'Eje 6 Sur', '3000', '7', 'Villa Olimpica', 'Tlalpan', 14020),
(6, 'Luis', 'Mendoza', 'Soto', 'MELU990631I90', 'luis.mendoza@example.com', 'lmendoza@ipn.mx', '5559012345', 'Av. Cuauhtemoc', '2000', '8', 'Del Carmen', 'Coyoacan', 4100);

-- Academia: Química (9)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(9, 'Eduardo', 'Campos', 'Lara', 'CALE850510Q23', 'eduardo.campos@example.com', 'ecampos@ipn.mx', '5551122334', 'Calle del Río', '15', '3', 'Jardines del Sur', 'Xochimilco', 16050),
(9, 'Carolina', 'Soto', 'Miranda', 'SOMI860621R34', 'carolina.soto@example.com', 'csoto@ipn.mx', '5552233445', 'Av. de la Paz', '22', '1', 'San Ángel', 'Álvaro Obregón', 01000),
(9, 'Roberto', 'Fuentes', 'Ortega', 'FUOR870702S45', 'roberto.fuentes@example.com', 'rfuentes@ipn.mx', '5553344556', 'Francisco Sosa', '120', 'A', 'Coyoacán', 'Coyoacán', 04000),
(9, 'Mariana', 'Ibarra', 'Esquivel', 'IBEM880813T56', 'mariana.ibarra@example.com', 'mibarra@ipn.mx', '5554455667', 'Av. México', '55', '2', 'Hipódromo Condesa', 'Cuauhtémoc', 06170),
(9, 'Oscar', 'Zamora', 'Pineda', 'ZAPI890924U67', 'oscar.zamora@example.com', 'ozamora@ipn.mx', '5555566778', 'Ámsterdam', '210', 'B', 'Condesa', 'Cuauhtémoc', 06100);

-- Academia: Derecho (10)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(10, 'Fernanda', 'Rojas', 'Aguilar', 'ROAF901005V78', 'fernanda.rojas@example.com', 'frojas@ipn.mx', '5556677889', 'Durango', '75', '4', 'Roma Norte', 'Cuauhtémoc', 06700),
(10, 'Ricardo', 'Molina', 'Solís', 'MOSR911116W89', 'ricardo.molina@example.com', 'rmolina@ipn.mx', '5557788990', 'Marsella', '30', '1', 'Juárez', 'Cuauhtémoc', 06600),
(10, 'Liliana', 'Vargas', 'Reyes', 'VARL921227X90', 'liliana.vargas@example.com', 'lvargas@ipn.mx', '5558899001', 'Liverpool', '95', 'A', 'Juárez', 'Cuauhtémoc', 06600),
(10, 'Carlos', 'Uribe', 'Ochoa', 'URCO930108Y01', 'carlos.uribe@example.com', 'curibe@ipn.mx', '5559900112', 'Amberes', '60', '2', 'Juárez', 'Cuauhtémoc', 06600),
(10, 'Andrea', 'Nava', 'Jiménez', 'NAJA940219Z12', 'andrea.nava@example.com', 'anava@ipn.mx', '5550011223', 'Florencia', '45', '3', 'Juárez', 'Cuauhtémoc', 06600);

-- Academia: Finanzas (11)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(11, 'Diego', 'Luna', 'Pacheco', 'LUPD850310A23', 'diego.luna@example.com', 'dluna@ipn.mx', '5551122334', 'Paseo de la Reforma', '265', '10', 'Juárez', 'Cuauhtémoc', 06600),
(11, 'Valentina', 'Silva', 'Mendoza', 'SIMV860421B34', 'valentina.silva@example.com', 'vsilva@ipn.mx', '5552233445', 'Insurgentes Sur', '1605', '5', 'San José Insurgentes', 'Benito Juárez', 03900),
(11, 'Alejandro', 'Cortés', 'Ríos', 'CORA870502C45', 'alejandro.cortes@example.com', 'acortes@ipn.mx', '5553344556', 'Río Churubusco', '420', '2', 'Del Carmen', 'Coyoacán', 04100),
(11, 'Isabella', 'Guerrero', 'Chávez', 'GUC880613D56', 'isabella.guerrero@example.com', 'iguerrero@ipn.mx', '5554455667', 'Félix Cuevas', '366', '3', 'Tlacoquemécatl', 'Benito Juárez', 03200),
(11, 'Samuel', 'Orozco', 'Torres', 'ORTS890724E67', 'samuel.orozco@example.com', 'sorozco@ipn.mx', '5555566778', 'Patriotismo', '201', '4', 'San Pedro de los Pinos', 'Benito Juárez', 03800);

-- Academia: Mercadotecnia y Recursos Humanos (12)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(12, 'Camila', 'Reyes', 'Corona', 'RECO900805F78', 'camila.reyes@example.com', 'creyes@ipn.mx', '5556677889', 'Tamaulipas', '150', '6', 'Condesa', 'Cuauhtémoc', 06140),
(12, 'Mateo', 'Santos', 'Gómez', 'SAGM910916G89', 'mateo.santos@example.com', 'msantos@ipn.mx', '5557788990', 'Álvaro Obregón', '286', '1', 'Roma Norte', 'Cuauhtémoc', 06700),
(12, 'Renata', 'Morales', 'Luna', 'MOLR921027H90', 'renata.morales@example.com', 'rmorales@ipn.mx', '5558899001', 'Michoacán', '90', '2', 'Condesa', 'Cuauhtémoc', 06140),
(12, 'Joaquín', 'Aguilar', 'Vargas', 'AGVJ931108I01', 'joaquin.aguilar@example.com', 'jaguilar@ipn.mx', '5559900112', 'Nuevo León', '238', '3', 'Hipódromo', 'Cuauhtémoc', 06100),
(12, 'Ximena', 'Cordero', 'Rojas', 'CORX941219J12', 'ximena.cordero@example.com', 'xcoro@ipn.mx', '5559900112', 'Nuevo León', '238', '3', 'Hipódromo', 'Cuauhtémoc', 06100);

-- Academia: Economía (13)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(13, 'Emilio', 'Olivares', 'Castro', 'OICE950310K23', 'emilio.olivares@example.com', 'eolivares@ipn.mx', '5550011223', 'Horacio', '1856', '4', 'Polanco', 'Miguel Hidalgo', 11550),
(13, 'Valeria', 'Peña', 'Nieto', 'PENV960421L34', 'valeria.pena@example.com', 'vpena@ipn.mx', '5551122334', 'Masaryk', '29', '5', 'Polanco', 'Miguel Hidalgo', 11560),
(13, 'Santiago', 'García', 'Salgado', 'GASS970502M45', 'santiago.garcia@example.com', 'sgarcia@ipn.mx', '5552233445', 'Campos Elíseos', '345', '6', 'Polanco', 'Miguel Hidalgo', 11550),
(13, 'Luciana', 'Herrera', 'Márquez', 'HEML980613N56', 'luciana.herrera@example.com', 'lherrera@ipn.mx', '5553344556', 'Arquímedes', '130', '7', 'Polanco', 'Miguel Hidalgo', 11550),
(13, 'Daniel', 'Mendoza', 'Vásquez', 'MEVD990724O67', 'daniel.mendoza@example.com', 'dmendoza@ipn.mx', '5554455667', 'Newton', '186', '8', 'Polanco', 'Miguel Hidalgo', 11550);

-- Academia: Tecnología Informática (14)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(14, 'Miranda', 'Sánchez', 'Pérez', 'SAPM900805P78', 'miranda.sanchez@example.com', 'msanchez@ipn.mx', '5555566778', 'Homero', '1330', '1', 'Polanco', 'Miguel Hidalgo', 11550),
(14, 'Sebastián', 'Ríos', 'González', 'RIGS910916Q89', 'sebastian.rios@example.com', 'srios@ipn.mx', '5556677889', 'Sudermann', '250', '2', 'Polanco', 'Miguel Hidalgo', 11550),
(14, 'Regina', 'Ortiz', 'Cruz', 'ORCR921027R90', 'regina.ortiz@example.com', 'rortiz@ipn.mx', '5557788990', 'Tennyson', '79', '3', 'Polanco', 'Miguel Hidalgo', 11550),
(14, 'Leonardo', 'Castro', 'Soto', 'CASL931108S01', 'leonardo.castro@example.com', 'lcastro@ipn.mx', '5558899001', 'Lope de Vega', '342', '4', 'Polanco', 'Miguel Hidalgo', 11550),
(14, 'Paulina', 'Duarte', 'Jiménez', 'DUJP941219T12', 'paulina.duarte@example.com', 'pduarte@ipn.mx', '5559900112', 'Ejército Nacional', '453', '5', 'Granada', 'Miguel Hidalgo', 11520);

-- Academia: Ingeniería Industrial (16)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(16, 'Francisco', 'Villa', 'Dorantes', 'VIDF850310U23', 'francisco.villa@example.com', 'fvilla@ipn.mx', '5550011223', 'Río San Joaquín', '498', '1', 'Ampliación Granada', 'Miguel Hidalgo', 11529),
(16, 'Catalina', 'López', 'Roldán', 'LORC860421V34', 'catalina.lopez@example.com', 'clopez@ipn.mx', '5551122334', 'Cervantes Saavedra', '301', '2', 'Granada', 'Miguel Hidalgo', 11520),
(16, 'Manuel', 'Chávez', 'Treviño', 'CHTM870502W45', 'manuel.chavez@example.com', 'mchavez@ipn.mx', '5552233445', 'Lago Alberto', '320', '3', 'Anáhuac I Sección', 'Miguel Hidalgo', 11320),
(16, 'Elisa', 'Fuentes', 'Salinas', 'FUSE880613X56', 'elisa.fuentes@example.com', 'efuentes@ipn.mx', '5553344556', 'Ferrocarril de Cuernavaca', '510', '4', 'Anáhuac II Sección', 'Miguel Hidalgo', 11320),
(16, 'Arturo', 'Ocampo', 'Ponce', 'OAPA890724Y67', 'arturo.ocampo@example.com', 'aocampo@ipn.mx', '5554455667', 'Presa Falcón', '17', '5', 'Irrigación', 'Miguel Hidalgo', 11500);

-- Academia: Investigación de Operaciones (17)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(17, 'Julia', 'Vargas', 'Domínguez', 'VADJ900805Z78', 'julia.vargas@example.com', 'jvargas@ipn.mx', '5555566778', 'Bahía de la Ascensión', '31', '6', 'Verónica Anzures', 'Miguel Hidalgo', 11300),
(17, 'Gabriel', 'Romero', 'Espinoza', 'ROEG910916A89', 'gabriel.romero@example.com', 'gromero@ipn.mx', '5556677889', 'Bahía de Ballenas', '74', '1', 'Verónica Anzures', 'Miguel Hidalgo', 11300),
(17, 'Rodrigo', 'Mendez', 'Aguilar', 'MEAR931108C01', 'rodrigo.mendez@example.com', 'rmendez@ipn.mx', '5558899001', 'Laguna de Términos', '221', '3', 'Anáhuac I Sección', 'Miguel Hidalgo', 11320),
(17, 'Mariana', 'Solis', 'Herrera', 'SOHM941219D12', 'mariana.solis@example.com', 'msolis@ipn.mx', '5559900112', 'Lago Como', '67', '4', 'Anáhuac II Sección', 'Miguel Hidalgo', 11320);

-- Academia: Sistemas de Transporte (18)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(18, 'Armando', 'Torres', 'Salinas', 'TOSA850310E23', 'armando.torres@example.com', 'atorres@ipn.mx', '5550011223', 'Lago Xochimilco', '145', '1', 'Anáhuac I Sección', 'Miguel Hidalgo', 11320),
(18, 'Isabel', 'Rojas', 'Mendoza', 'ROMI860421F34', 'isabel.rojas@example.com', 'irojas@ipn.mx', '5551122334', 'Lago Zirahuén', '88', '2', 'Anáhuac II Sección', 'Miguel Hidalgo', 11320),
(18, 'Jorge', 'Pérez', 'Lugo', 'PELJ870502G45', 'jorge.perez@example.com', 'jperez@ipn.mx', '5552233445', 'Lago Erne', '212', '3', 'Pensil Norte', 'Miguel Hidalgo', 11430),
(18, 'Laura', 'Gómez', 'Díaz', 'GODL880613H56', 'laura.gomez@example.com', 'lgomez@ipn.mx', '5553344556', 'Lago Muritz', '95', '4', 'Pensil Sur', 'Miguel Hidalgo', 11430),
(18, 'Miguel', 'Sánchez', 'Ortiz', 'SAOM890724I67', 'miguel.sanchez@example.com', 'msanchez@ipn.mx', '5554455667', 'Lago Mayor', '33', '5', 'Lago Norte', 'Miguel Hidalgo', 11410);

-- Academia: Tecnologías Ferroviarias (19)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(19, 'Eva', 'Martínez', 'Reyes', 'MARE900805J78', 'eva.martinez@example.com', 'emartinez@ipn.mx', '5555566778', 'Lago Ness', '118', '6', 'Lago Sur', 'Miguel Hidalgo', 11410),
(19, 'Fernando', 'López', 'Juárez', 'LOJF910916K89', 'fernando.lopez@example.com', 'flopez@ipn.mx', '5556677889', 'Lago Ginebra', '47', '1', '5 de Mayo', 'Miguel Hidalgo', 11450),
(19, 'Cristina', 'Hernández', 'Campos', 'HECR921027L90', 'cristina.hernandez@example.com', 'chernandez@ipn.mx', '5557788990', 'Lago Constanza', '90', '2', 'Modelo Pensil', 'Miguel Hidalgo', 11440),
(19, 'David', 'García', 'Fuentes', 'GAFD931108M01', 'david.garcia@example.com', 'dgarcia@ipn.mx', '5558899001', 'Lago Bolsena', '155', '3', 'Legaria', 'Miguel Hidalgo', 11420),
(19, 'Alicia', 'Ramírez', 'Soto', 'RASA941219N12', 'alicia.ramirez@example.com', 'aramirez@ipn.mx', '5559900112', 'Lago Valencia', '63', '4', 'Mariano Escobedo', 'Miguel Hidalgo', 11310);

-- Academia: Laboratorios de Procesos de Manufactura (20)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(20, 'Víctor', 'Morales', 'Luna', 'MOLV850310O23', 'victor.morales@example.com', 'vmorales@ipn.mx', '5550011223', 'Golfo de Adén', '27', '1', 'Argentina Antigua', 'Miguel Hidalgo', 11270),
(20, 'Sofía', 'Cruz', 'Mendoza', 'CRSM860421P34', 'sofia.cruz@example.com', 'scruz@ipn.mx', '5551122334', 'Golfo de California', '84', '2', 'Argentina Poniente', 'Miguel Hidalgo', 11230),
(20, 'Hugo', 'Torres', 'Vargas', 'TOVH870502Q45', 'hugo.torres@example.com', 'htorres@ipn.mx', '5552233445', 'Golfo de México', '112', '3', 'Santo Tomás', 'Miguel Hidalgo', 11340),
(20, 'Patricia', 'Ríos', 'Salinas', 'RISP880613R56', 'patricia.rios@example.com', 'prios@ipn.mx', '5553344556', 'Golfo de Tehuantepec', '58', '4', 'Santo Tomás', 'Miguel Hidalgo', 11340),
(20, 'Javier', 'López', 'Gómez', 'LOGJ890724S67', 'javier.lopez@example.com', 'jlopez@ipn.mx', '5554455667', 'Golfo de Campeche', '190', '5', 'Agricultura', 'Miguel Hidalgo', 11360);

-- Academia: Laboratorios de Control de Calidad (21)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(21, 'Gloria', 'Fuentes', 'Díaz', 'FUDG900805T78', 'gloria.fuentes@example.com', 'gfuentes@ipn.mx', '5555566778', 'Mar Báltico', '225', '6', 'Nextitla', 'Miguel Hidalgo', 11420),
(21, 'Andrés', 'Hernández', 'Reyes', 'HERA910916U89', 'andres.hernandez@example.com', 'ahernandez@ipn.mx', '5556677889', 'Mar del Norte', '78', '1', 'Popotla', 'Miguel Hidalgo', 11400),
(21, 'Carmen', 'García', 'Campos', 'GACC921027V90', 'carmen.garcia@example.com', 'cgarcia@ipn.mx', '5557788990', 'Mar Rojo', '142', '2', 'Tacuba', 'Miguel Hidalgo', 11410),
(21, 'Luis', 'Ramírez', 'Soto', 'RASL931108W01', 'luis.ramirez@example.com', 'lramirez@ipn.mx', '5558899001', 'Mar Negro', '65', '3', 'Tacubaya', 'Miguel Hidalgo', 11870),
(21, 'Ana', 'Vargas', 'López', 'VALL941219X12', 'ana.vargas@example.com', 'avargas@ipn.mx', '5559900112', 'Mar Caspio', '189', '4', 'Reforma Pensil', 'Miguel Hidalgo', 11430);

-- Academia: Laboratorios de Ingeniería de Métodos (22)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(22, 'Raúl', 'Sánchez', 'Mendoza', 'SAMR850310Y23', 'raul.sanchez@example.com', 'rsanchez@ipn.mx', '5550011223', 'Mar Egeo', '55', '1', 'San Diego Ocoyoacac', 'Miguel Hidalgo', 11460),
(22, 'Isabel', 'Cruz', 'Torres', 'CRTI860421Z34', 'isabel.cruz@example.com', 'icruz@ipn.mx', '5551122334', 'Mar Amarillo', '120', '2', 'Lomas de Sotelo', 'Miguel Hidalgo', 11200),
(22, 'Pedro', 'Lara', 'Fuentes', 'LAFP870502A45', 'pedro.lara@example.com', 'plara@ipn.mx', '5552233445', 'Mar de Java', '88', '3', '10 de Abril', 'Miguel Hidalgo', 11250),
(22, 'María', 'Ríos', 'González', 'RIGM880613B56', 'maria.rios@example.com', 'mrios@ipn.mx', '5553344556', 'Mar de las Antillas', '210', '4', 'Lomas de Chapultepec', 'Miguel Hidalgo', 11000),
(22, 'Carlos', 'Ocampo', 'Vargas', 'OCVC890724C67', 'carlos.ocampo@example.com', 'cOcampo@ipn.mx', '5554455667', 'Mar Arábigo', '45', '5', 'Bosque de Chapultepec', 'Miguel Hidalgo', 11100);

-- Academia: Laboratorios de Sistemas Automotrices (23)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(23, 'Gabriela', 'Soto', 'Ríos', 'SORG900805D78', 'gabriela.soto@example.com', 'gsoto@ipn.mx', '5555566778', 'Prolongación Carpio', '471', '6', 'Plutarco Elías Calles', 'Miguel Hidalgo', 11350),
(23, 'Roberto', 'Mendoza', 'Cruz', 'MECR910916E89', 'roberto.mendoza@example.com', 'rmendoza@ipn.mx', '5556677889', 'Plan de Ayala', '620', '1', 'Santo Tomás', 'Miguel Hidalgo', 11340),
(23, 'Teresa', 'Fuentes', 'Lara', 'FULT921027F90', 'teresa.fuentes@example.com', 'tfuentes@ipn.mx', '5557788990', 'Manuel Carpio', '435', '2', 'Santa María la Ribera', 'Cuauhtémoc', 06400),
(23, 'Jorge', 'Vargas', 'Gómez', 'VAGG931108G01', 'jorge.vargas@example.com', 'jvargas@ipn.mx', '5558899001', 'Salvador Díaz Mirón', '388', '3', 'Agricultura', 'Miguel Hidalgo', 11360),
(23, 'Silvia', 'López', 'Hernández', 'LOHS941219H12', 'silvia.lopez@example.com', 'slopez@ipn.mx', '5559900112', 'Nopaltzin', '152', '4', 'Tlatilco', 'Azcapotzalco', 02860);

-- Academia: Laboratorios de Automatización y Robótica (24)
INSERT INTO Docente (id_academia, nom_doc, ap_doc, am_doc, rfc, email_p_doc, email_i_doc, tel_doc, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
(24, 'Alejandro', 'Reyes', 'Campos', 'RECA850310I23', 'alejandro.reyes@example.com', 'areyes@ipn.mx', '5550011223', 'Avenida Santa Ana', '1000', '1', 'San Francisco Culhuacán', 'Coyoacán', 04260),
(24, 'Beatriz', 'Torres', 'Salinas', 'TOSB860421J34', 'beatriz.torres@example.com', 'btorres@ipn.mx', '5551122334', 'Calzada de la Virgen', '1500', '2', 'CTM Culhuacán', 'Coyoacán', 04480),
(24, 'César', 'Mendoza', 'Vargas', 'MEVC870502K45', 'cesar.mendoza@example.com', 'cmendoza@ipn.mx', '5552233445', 'Canal Nacional', '2000', '3', 'Campestre Churubusco', 'Coyoacán', 04200),
(24, 'Diana', 'Lara', 'Fuentes', 'LAFD880613L56', 'diana.lara@example.com', 'dlara@ipn.mx', '5553344556', 'Eje 3 Oriente', '2500', '4', 'Ex-Ejido de San Francisco Culhuacán', 'Coyoacán', 04420),
(24, 'Ernesto', 'Ocampo', 'Ponce', 'OAPE890724M67', 'ernesto.ocampo@example.com', 'eocampo@ipn.mx', '5554455667', 'Calzada Taxqueña', '1800', '5', 'Paseos de Taxqueña', 'Coyoacán', 04250);

-- ============================================================================
-- (6) Alumno & Historial_Academico
-- ============================================================================
INSERT INTO Alumno 
(no_boleta, nom_al, ap_al, am_al, curp, email_p_alumno, email_i_alumno, telf_alumno, telm_alumno, calle, no_ext, no_int, colonia, delegacion, cp) 
VALUES 
('2020600407', 'Eric Gustavo', 'Gonzalez', 'Garcia', 'GOGE010116HDFNRRA5', 'e.gus.gg@gmail.com', 'egonzalezg@alumno.ipn.mx', 5555301166, 5573408674, 'Jose Maria Correa', '264', 9, 'Rio Viaducto de la Piedad', 'Iztacalco', '08200'),
('2022600021', 'Sofia', 'Hernandez', 'Gomez', 'HEGO010101HDFNRRA5', 'sofia.hg@gmail.com', 'shernandezg@alumno.ipn.mx', 5512345678, 5587654321, 'Av. Insurgentes Sur', '1234', 'A', 'Del Valle', 'Benito Juárez', '03100'),
('2022600022', 'Miguel', 'Lopez', 'Martinez', 'LOMA020202HDFNRRA5', 'miguel.lm@gmail.com', 'mlopem@alumno.ipn.mx', 5598765432, 5512345678, 'Calle Reforma', '200', '5', 'Centro', 'Cuauhtémoc', '06000'),
('2022600023', 'Ana', 'Garcia', 'Sanchez', 'GASA030303HDFNRRA5', 'ana.gs@gmail.com', 'agarcias@alumno.ipn.mx', 5511223344, 5599887766, 'Calzada de Tlalpan', '456', '10', 'Portales', 'Benito Juárez', '03300'),
('2022600001', 'Luis', 'Hernandez', 'Hernandez', 'HeHL010101HDFNRRA5', 'luis.hh@gmail.com', 'lhernandez@alumno.ipn.mx', 5598372427, 5531913127, 'Periférico', 622, 2, 'Doctores', 'Álvaro Obregón', '40076'),
('2022600002', 'Luis', 'Fernandez', 'Garcia', 'FeGL010101HDFNRRA5', 'luis.fg@gmail.com', 'lfernandez@alumno.ipn.mx', 5598860057, 5560161866, 'Calle Madero', 344, 2, 'Roma', 'Miguel Hidalgo', '28609'),
('2022600003', 'Luis', 'Gomez', 'Hernandez', 'GoHL010101HDFNRRA5', 'luis.gh@gmail.com', 'lgomez@alumno.ipn.mx', 5554360097, 5568806697, 'Calle Reforma', 689, 12, 'Doctores', 'Gustavo A. Madero', '94649'),
('2022600004', 'Pedro', 'Martinez', 'Gomez', 'MaGP010101HDFNRRA5', 'pedro.mg@gmail.com', 'pmartinez@alumno.ipn.mx', 5575185334, 5537099001, 'Calle Reforma', 1859, 2, 'Obrera', 'Venustiano Carranza', '25746'),
('2022600005', 'Carmen', 'Gomez', 'Perez', 'GoPC010101HDFNRRA5', 'carmen.gp@gmail.com', 'cgomez@alumno.ipn.mx', 5578365738, 5569699145, 'Calle Reforma', 1117, 9, 'Portales', 'Azcapotzalco', '42074'),
('2022600006', 'Ana', 'Perez', 'Garcia', 'PeGA010101HDFNRRA5', 'ana.pg@gmail.com', 'aperez@alumno.ipn.mx', 5530845119, 5576501176, 'Av. Revolución', 1208, 15, 'Narvarte', 'Azcapotzalco', '10250'),
('2022600007', 'Luis', 'Gonzalez', 'Fernandez', 'GoFL010101HDFNRRA5', 'luis.gf@gmail.com', 'lgonzalez@alumno.ipn.mx', 5599970561, 5551060904, 'Calle Madero', 319, 7, 'Condesa', 'Álvaro Obregón', '40446'),
('2022600008', 'Sofia', 'Gonzalez', 'Martinez', 'GoMS010101HDFNRRA5', 'sofia.gm@gmail.com', 'sgonzalez@alumno.ipn.mx', 5567457326, 5572081695, 'Calzada de Tlalpan', 1449, 1, 'Santa Maria la Ribera', 'Álvaro Obregón', '10555'),
('2022600009', 'Juan', 'Gonzalez', 'Hernandez', 'GoHJ010101HDFNRRA5', 'juan.gh@gmail.com', 'jgonzalez@alumno.ipn.mx', 5533145160, 5535584281, 'Calzada de Tlalpan', 1516, 10, 'Portales', 'Azcapotzalco', '97049'),
('2022600010', 'Jose', 'Lopez', 'Gonzalez', 'LoGJ010101HDFNRRA5', 'jose.lg@gmail.com', 'jlopez@alumno.ipn.mx', 5581486043, 5514299313, 'Eje Central', 69, 4, 'Obrera', 'Álvaro Obregón', '35759'),
('2022600011', 'Laura', 'Martinez', 'Fernandez', 'MaFL010101HDFNRRA5', 'laura.mf@gmail.com', 'lmartinez@alumno.ipn.mx', 5580013861, 5597951925, 'Circuito Interior', 368, 15, 'Portales', 'Cuauhtémoc', '93884'),
('2022600012', 'Maria', 'Rodriguez', 'Lopez', 'RoLM010101HDFNRRA5', 'maria.rl@gmail.com', 'mrodriguez@alumno.ipn.mx', 5566387443, 5567592156, 'Calzada de Tlalpan', 870, 13, 'Narvarte', 'Tlalpan', '13432'),
('2022600014', 'Juan', 'Fernandez', 'Sanchez', 'FeSJ010101HDFNRRA5', 'juan.fs@gmail.com', 'jfernandez@alumno.ipn.mx', 5543178369, 5513663418, 'Av. Insurgentes Sur', 1763, 11, 'Del Valle', 'Iztapalapa', '11381'),
('2022600015', 'Laura', 'Garcia', 'Rodriguez', 'GaRL010101HDFNRRA5', 'laura.gr@gmail.com', 'lgarcia@alumno.ipn.mx', 5528538538, 5597535866, 'Av. Insurgentes Sur', 1537, 10, 'Polanco', 'Coyoacán', '76709'),
('2022600016', 'Miguel', 'Sanchez', 'Martinez', 'SaMM010101HDFNRRA5', 'miguel.sm@gmail.com', 'msanchez@alumno.ipn.mx', 5525211112, 5573911111, 'Eje Central', 1099, 5, 'Roma', 'Gustavo A. Madero', '30125'),
('2022600017', 'Carmen', 'Rodriguez', 'Sanchez', 'RoSC010101HDFNRRA5', 'carmen.rs@gmail.com', 'crodriguez@alumno.ipn.mx', 5549879185, 5555547777, 'Av. Universidad', 1150, 16, 'Centro', 'Benito Juárez', '33860'),
('2022600018', 'Ana', 'Lopez', 'Martinez', 'LoMA010101HDFNRRA5', 'ana.lm@gmail.com', 'alopez@alumno.ipn.mx', 5518393009, 5522077752, 'Av. Revolución', 1354, 18, 'Condesa', 'Coyoacán', '84888'),
('2022600019', 'Jose', 'Hernandez', 'Fernandez', 'HeFJ010101HDFNRRA5', 'jose.hf@gmail.com', 'jhernandez@alumno.ipn.mx', 5525398106, 5594334557, 'Av. Insurgentes Sur', 1781, 9, 'Santa Maria la Ribera', 'Miguel Hidalgo', '29185'),
('2022600020', 'Pedro', 'Hernandez', 'Perez', 'HePP010101HDFNRRA5', 'pedro.hp@gmail.com', 'phernandez@alumno.ipn.mx', 5570455617, 5559837457, 'Viaducto', 1183, 18, 'Doctores', 'Gustavo A. Madero', '31487'),
('2022600024', 'Carlos', 'Ramirez', 'Lopez', 'RALC010101HDFNRRA5', 'carlos.rl@gmail.com', 'cramirez@alumno.ipn.mx', 5512345678, 5587654321, 'Calle Juarez', '123', 'A', 'Centro', 'Cuauhtémoc', '06000'),
('2022600025', 'Lucia', 'Martinez', 'Hernandez', 'MAHL010101HDFNRRA5', 'lucia.mh@gmail.com', 'lmartinez@alumno.ipn.mx', 5598765432, 5512345678, 'Calle Hidalgo', '456', 'B', 'Roma', 'Cuauhtémoc', '06700'),
('2022600026', 'Fernando', 'Gomez', 'Perez', 'GOPF010101HDFNRRZ5', 'fernando.gp@gmail.com', 'fgomezp2226@alumno.ipn.mx', 5511223344, 5599887767, 'Calle Morelos', '789', 'C', 'Condesa', 'Cuauhtémoc', '06140'),
('2022600027', 'Isabel', 'Lopez', 'Garcia', 'LOGI010101HDFNRSA6', 'isabel.lg@gmail.com', 'ilopezg2227@alumno.ipn.mx', 5598372427, 5531913128, 'Calle Allende', '101', 'D', 'Polanco', 'Miguel Hidalgo', '11560'),
('2022600028', 'Jorge', 'Hernandez', 'Martinez', 'HEMJ010101HDFNRSB6', 'jorge.hm@gmail.com', 'jhernandezm2228@alumno.ipn.mx', 5598860057, 5560161867, 'Calle Zaragoza', '202', 'E', 'Narvarte', 'Benito Juárez', '03020'),
('2022600029', 'Patricia', 'Gonzalez', 'Sanchez', 'GOSP010101HDFNRSC6', 'patricia.gs@gmail.com', 'pgonzalezs2229@alumno.ipn.mx', 5554360097, 5568806698, 'Calle Victoria', '303', 'F', 'Del Valle', 'Benito Juárez', '03100'),
('2022600030', 'Ricardo', 'Martinez', 'Lopez', 'MOLR010101HDFNRSD6', 'ricardo.ml@gmail.com', 'rmartinezl2230@alumno.ipn.mx', 5575185334, 5537099002, 'Calle Independencia', '404', 'G', 'Coyoacán', 'Coyoacán', '04000'),
('2022600031', 'Sandra', 'Perez', 'Gomez', 'PEGS010101HDFNRSE6', 'sandra.pg@gmail.com', 'sperezg2231@alumno.ipn.mx', 5578365738, 5569699146, 'Calle Revolución', '505', 'H', 'Tlalpan', 'Tlalpan', '14000'),
('2022600032', 'Victor', 'Sanchez', 'Ramirez', 'SAVR010101HDFNRRA5', 'victor.sr@gmail.com', 'vsanchez@alumno.ipn.mx', 5530845119, 5576501176, 'Calle Reforma', '606', 'I', 'Azcapotzalco', 'Azcapotzalco', '02000'),
('2022600033', 'Yolanda', 'Rodriguez', 'Fernandez', 'ROFY010101HDFNRRA5', 'yolanda.rf@gmail.com', 'yrodriguez@alumno.ipn.mx', 5599970561, 5551060904, 'Calle Juarez', '707', 'J', 'Iztapalapa', 'Iztapalapa', '09000'),
('2022600034', 'Zoe', 'Garcia', 'Martinez', 'GAMZ010101HDFNRRA5', 'zoe.gm@gmail.com', 'zgarcia@alumno.ipn.mx', 5567457326, 5572081695, 'Calle Hidalgo', '808', 'K', 'Gustavo A. Madero', 'Gustavo A. Madero', '07000'),
('2022600035', 'Alberto', 'Lopez', 'Hernandez', 'LOHA010101HDFNRRA5', 'alberto.lh@gmail.com', 'alopez@alumno.ipn.mx', 5533145160, 5535584281, 'Calle Morelos', '909', 'L', 'Venustiano Carranza', 'Venustiano Carranza', '15000'),
('2022600036', 'Beatriz', 'Martinez', 'Gonzalez', 'MAGB010101HDFNRRA5', 'beatriz.mg@gmail.com', 'bmartinez@alumno.ipn.mx', 5581486043, 5514299313, 'Calle Allende', '1010', 'M', 'Miguel Hidalgo', 'Miguel Hidalgo', '11000'),
('2022600037', 'Carlos', 'Perez', 'Ramirez', 'PERC010101HDFNRRA5', 'carlos.pr@gmail.com', 'cperez@alumno.ipn.mx', 5580013861, 5597951925, 'Calle Zaragoza', '1111', 'N', 'Álvaro Obregón', 'Álvaro Obregón', '01000'),
('2022600038', 'Diana', 'Sanchez', 'Lopez', 'SOLD010101HDFNRRA5', 'diana.sl@gmail.com', 'dsanchez@alumno.ipn.mx', 5566387443, 5567592156, 'Calle Victoria', '1212', 'O', 'Benito Juárez', 'Benito Juárez', '03100'),
('2022600039', 'Eduardo', 'Gonzalez', 'Martinez', 'GOME010101HDFNRRA5', 'eduardo.gm@gmail.com', 'egonzalez@alumno.ipn.mx', 5543178369, 5513663418, 'Calle Independencia', '1313', 'P', 'Coyoacán', 'Coyoacán', '04000'),
('2022600040', 'Fernanda', 'Ramirez', 'Sanchez', 'RASO010101HDFNRRA5', 'fernanda.rs@gmail.com', 'framirez@alumno.ipn.mx', 5528538538, 5597535866, 'Calle Revolución', '1414', 'Q', 'Tlalpan', 'Tlalpan', '14000'),
('2022600041', 'Gabriel', 'Lopez', 'Garcia', 'LOGG010101HDFNRRA5', 'gabriel.lg@gmail.com', 'glopez@alumno.ipn.mx', 5525211112, 5573911111, 'Calle Reforma', '1515', 'R', 'Azcapotzalco', 'Azcapotzalco', '02000'),
('2022600042', 'Hector', 'Martinez', 'Hernandez', 'MAHH010101HDFNRRA5', 'hector.mh@gmail.com', 'hmartinez@alumno.ipn.mx', 5549879185, 5555547777, 'Calle Juarez', '1616', 'S', 'Iztapalapa', 'Iztapalapa', '09000'),
('2022600043', 'Irene', 'Garcia', 'Lopez', 'GALI010101HDFNRRA5', 'irene.gl@gmail.com', 'igarcia@alumno.ipn.mx', 5518393009, 5522077752, 'Calle Hidalgo', '1717', 'T', 'Gustavo A. Madero', 'Gustavo A. Madero', '07000'),
('2022600044', 'Daniel', 'Ramirez', 'Hernandez', 'RAHD010101HDFNRRA5', 'daniel.rh@gmail.com', 'dramirez@alumno.ipn.mx', 5512345678, 5587654321, 'Calle Juarez', '123', 'A', 'Centro', 'Cuauhtémoc', '06000'),
('2022600045', 'Elena', 'Martinez', 'Lopez', 'MALE010101HDFNRRA5', 'elena.ml@gmail.com', 'emartinez@alumno.ipn.mx', 5598765432, 5512345678, 'Calle Hidalgo', '456', 'B', 'Roma', 'Cuauhtémoc', '06700'),
('2022600046', 'Fernando', 'Gomez', 'Perez', 'GOPF010101HDFNRST6', 'fernando.gp@gmail.com', 'fgomezp2246@alumno.ipn.mx', 5511223344, 5599887768, 'Calle Morelos', '789', 'C', 'Condesa', 'Cuauhtémoc', '06140'),
('2022600047', 'Isabel', 'Lopez', 'Garcia', 'LOGI010101HDFNRSU6', 'isabel.lg@gmail.com', 'ilopezg2247@alumno.ipn.mx', 5598372427, 5531913129, 'Calle Allende', '101', 'D', 'Polanco', 'Miguel Hidalgo', '11560'),
('2022600048', 'Jorge', 'Hernandez', 'Martinez', 'HEMJ010101HDFNRSV6', 'jorge.hm@gmail.com', 'jhernandezm2248@alumno.ipn.mx', 5598860057, 5560161868, 'Calle Zaragoza', '202', 'E', 'Narvarte', 'Benito Juárez', '03020'),
('2022600049', 'Patricia', 'Gonzalez', 'Sanchez', 'GOSP010101HDFNRSW6', 'patricia.gs@gmail.com', 'pgonzalezs2249@alumno.ipn.mx', 5554360097, 5568806699, 'Calle Victoria', '303', 'F', 'Del Valle', 'Benito Juárez', '03100'),
('2022600050', 'Ricardo', 'Martinez', 'Lopez', 'MOLR010101HDFNRSX6', 'ricardo.ml@gmail.com', 'rmartinezl2250@alumno.ipn.mx', 5575185334, 5537099003, 'Calle Independencia', '404', 'G', 'Coyoacán', 'Coyoacán', '04000'),
('2022600051', 'Sandra', 'Perez', 'Gomez', 'PEGS010101HDFNRSY6', 'sandra.pg@gmail.com', 'sperezg2251@alumno.ipn.mx', 5578365738, 5569699147, 'Calle Revolución', '505', 'H', 'Tlalpan', 'Tlalpan', '14000'),
('2022600052', 'Victor', 'Sanchez', 'Ramirez', 'SAVR010101HDFNRSZ6', 'victor.sr@gmail.com', 'vsanchezr2252@alumno.ipn.mx', 5530845119, 5576501178, 'Calle Reforma', '606', 'I', 'Azcapotzalco', 'Azcapotzalco', '02000'),
('2022600053', 'Yolanda', 'Rodriguez', 'Fernandez', 'ROFY010101HDFNRTA7', 'yolanda.rf@gmail.com', 'yrodriguezf2253@alumno.ipn.mx', 5599970561, 5551060906, 'Calle Juarez', '707', 'J', 'Iztapalapa', 'Iztapalapa', '09000'),
('2022600054', 'Zoe', 'Garcia', 'Martinez', 'GAMZ010101HDFNRTB7', 'zoe.gm@gmail.com', 'zgarciam2254@alumno.ipn.mx', 5567457326, 5572081697, 'Calle Hidalgo', '808', 'K', 'Gustavo A. Madero', 'Gustavo A. Madero', '07000'),
('2022600055', 'Alberto', 'Lopez', 'Hernandez', 'LOHA010101HDFNRTC7', 'alberto.lh@gmail.com', 'alopezh2255@alumno.ipn.mx', 5533145160, 5535584283, 'Calle Morelos', '909', 'L', 'Venustiano Carranza', 'Venustiano Carranza', '15000'),
('2022600056', 'Beatriz', 'Martinez', 'Gonzalez', 'MAGB010101HDFNRTD7', 'beatriz.mg@gmail.com', 'bmartinezg2256@alumno.ipn.mx', 5581486043, 5514299315, 'Calle Allende', '1010', 'M', 'Miguel Hidalgo', 'Miguel Hidalgo', '11000'),
('2022600057', 'Carlos', 'Perez', 'Ramirez', 'PERC010101HDFNRTE7', 'carlos.pr@gmail.com', 'cperezr2257@alumno.ipn.mx', 5580013861, 5597951927, 'Calle Zaragoza', '1111', 'N', 'Álvaro Obregón', 'Álvaro Obregón', '01000'),
('2022600058', 'Diana', 'Sanchez', 'Lopez', 'SOLD010101HDFNRTF7', 'diana.sl@gmail.com', 'dsanchezl2258@alumno.ipn.mx', 5566387443, 5567592158, 'Calle Victoria', '1212', 'O', 'Benito Juárez', 'Benito Juárez', '03100'),
('2022600059', 'Eduardo', 'Gonzalez', 'Martinez', 'GOME010101HDFNRTG7', 'eduardo.gm@gmail.com', 'egonzalezm2259@alumno.ipn.mx', 5543178369, 5513663420, 'Calle Independencia', '1313', 'P', 'Coyoacán', 'Coyoacán', '04000'),
('2022600060', 'Fernanda', 'Ramirez', 'Sanchez', 'RASO010101HDFNRTH7', 'fernanda.rs@gmail.com', 'framirezs2260@alumno.ipn.mx', 5528538538, 5597535868, 'Calle Revolución', '1414', 'Q', 'Tlalpan', 'Tlalpan', '14000'),
('2022600061', 'Gabriel', 'Lopez', 'Garcia', 'LOGG010101HDFNRTI7', 'gabriel.lg@gmail.com', 'glopezg2261@alumno.ipn.mx', 5525211112, 5573911115, 'Calle Reforma', '1515', 'R', 'Azcapotzalco', 'Azcapotzalco', '02000'),
('2022600062', 'Hector', 'Martinez', 'Hernandez', 'MAHH010101HDFNRTJ7', 'hector.mh@gmail.com', 'hmartinezh2262@alumno.ipn.mx', 5549879185, 5555547779, 'Calle Juarez', '1616', 'S', 'Iztapalapa', 'Iztapalapa', '09000'),
('2022600063', 'Irene', 'Garcia', 'Lopez', 'GALI010101HDFNRTK7', 'irene.gl@gmail.com', 'igarcial2263@alumno.ipn.mx', 5518393009, 5522077754, 'Calle Hidalgo', '1717', 'T', 'Gustavo A. Madero', 'Gustavo A. Madero', '07000');

INSERT INTO Alumno 
(no_boleta, nom_al, ap_al, am_al, curp, email_p_alumno, email_i_alumno, telf_alumno, telm_alumno, calle, no_ext, no_int, colonia, delegacion, cp) 
VALUES 
('2022600064', 'Andrea', 'Mendoza', 'Lopez', 'MELA010101HDFNRRA5', 'andrea.ml@gmail.com', 'amendoza@alumno.ipn.mx', 5512345678, 5587654321, 'Calle Juarez', '123', 'A', 'Centro', 'Cuauhtémoc', '06000'),
('2022600065', 'Bruno', 'Martinez', 'Hernandez', 'MAHB010101HDFNRRA5', 'bruno.mh@gmail.com', 'bmartinez@alumno.ipn.mx', 5598765432, 5512345678, 'Calle Hidalgo', '456', 'B', 'Roma', 'Cuauhtémoc', '06700'),
('2022600066', 'Claudia', 'Gomez', 'Perez', 'GOPC010101HDFNRRA5', 'claudia.gp@gmail.com', 'cgomez@alumno.ipn.mx', 5511223344, 5599887766, 'Calle Morelos', '789', 'C', 'Condesa', 'Cuauhtémoc', '06140'),
('2022600067', 'David', 'Lopez', 'Garcia', 'LOGD010101HDFNRRA5', 'david.lg@gmail.com', 'dlopez@alumno.ipn.mx', 5598372427, 5531913127, 'Calle Allende', '101', 'D', 'Polanco', 'Miguel Hidalgo', '11560'),
('2022600068', 'Elena', 'Hernandez', 'Martinez', 'HEME010101HDFNRRA5', 'elena.hm@gmail.com', 'ehernandez@alumno.ipn.mx', 5598860057, 5560161866, 'Calle Zaragoza', '202', 'E', 'Narvarte', 'Benito Juárez', '03020'),
('2022600069', 'Fernando', 'Gonzalez', 'Sanchez', 'GOSF010101HDFNRRA5', 'fernando.gs@gmail.com', 'fgonzalez@alumno.ipn.mx', 5554360097, 5568806697, 'Calle Victoria', '303', 'F', 'Del Valle', 'Benito Juárez', '03100'),
('2022600070', 'Gabriela', 'Martinez', 'Lopez', 'MOLG010101HDFNRRA5', 'gabriela.ml@gmail.com', 'gmartinez@alumno.ipn.mx', 5575185334, 5537099001, 'Calle Independencia', '404', 'G', 'Coyoacán', 'Coyoacán', '04000'),
('2022600071', 'Hector', 'Perez', 'Gomez', 'PEGH010101HDFNRRA5', 'hector.pg@gmail.com', 'hperez@alumno.ipn.mx', 5578365738, 5569699145, 'Calle Revolución', '505', 'H', 'Tlalpan', 'Tlalpan', '14000'),
('2022600072', 'Isabel', 'Sanchez', 'Ramirez', 'SARI010101HDFNRRA5', 'isabel.sr@gmail.com', 'isanchez@alumno.ipn.mx', 5530845119, 5576501176, 'Calle Reforma', '606', 'I', 'Azcapotzalco', 'Azcapotzalco', '02000'),
('2022600073', 'Jorge', 'Rodriguez', 'Fernandez', 'ROFJ010101HDFNRRA5', 'jorge.rf@gmail.com', 'jrodriguez@alumno.ipn.mx', 5599970561, 5551060904, 'Calle Juarez', '707', 'J', 'Iztapalapa', 'Iztapalapa', '09000'),
('2022600074', 'Karen', 'Garcia', 'Martinez', 'GAMK010101HDFNRRA5', 'karen.gm@gmail.com', 'kgarcia@alumno.ipn.mx', 5567457326, 5572081695, 'Calle Hidalgo', '808', 'K', 'Gustavo A. Madero', 'Gustavo A. Madero', '07000'),
('2022600075', 'Luis', 'Lopez', 'Hernandez', 'LOHL010101HDFNRRA5', 'luis.lh@gmail.com', 'llopez@alumno.ipn.mx', 5533145160, 5535584281, 'Calle Morelos', '909', 'L', 'Venustiano Carranza', 'Venustiano Carranza', '15000'),
('2022600076', 'Marta', 'Martinez', 'Gonzalez', 'MAGM010101HDFNRRA5', 'marta.mg@gmail.com', 'mmartinez@alumno.ipn.mx', 5581486043, 5514299313, 'Calle Allende', '1010', 'M', 'Miguel Hidalgo', 'Miguel Hidalgo', '11000'),
('2022600077', 'Nicolas', 'Perez', 'Ramirez', 'PERN010101HDFNRRA5', 'nicolas.pr@gmail.com', 'nperez@alumno.ipn.mx', 5580013861, 5597951925, 'Calle Zaragoza', '1111', 'N', 'Álvaro Obregón', 'Álvaro Obregón', '01000'),
('2022600078', 'Olga', 'Sanchez', 'Lopez', 'SLOO010101HDFNRRA5', 'olga.sl@gmail.com', 'osanchez@alumno.ipn.mx', 5566387443, 5567592156, 'Calle Victoria', '1212', 'O', 'Benito Juárez', 'Benito Juárez', '03100'),
('2022600079', 'Pablo', 'Gonzalez', 'Martinez', 'GOMP010101HDFNRRA5', 'pablo.gm@gmail.com', 'pgonzalez@alumno.ipn.mx', 5543178369, 5513663418, 'Calle Independencia', '1313', 'P', 'Coyoacán', 'Coyoacán', '04000'),
('2022600080', 'Queta', 'Ramirez', 'Sanchez', 'RASQ010101HDFNRRA5', 'queta.rs@gmail.com', 'qramirez@alumno.ipn.mx', 5528538538, 5597535866, 'Calle Revolución', '1414', 'Q', 'Tlalpan', 'Tlalpan', '14000'),
('2022600081', 'Raul', 'Lopez', 'Garcia', 'LOGR010101HDFNRRA5', 'raul.lg@gmail.com', 'rlopez@alumno.ipn.mx', 5525211112, 5573911111, 'Calle Reforma', '1515', 'R', 'Azcapotzalco', 'Azcapotzalco', '02000'),
('2022600082', 'Sara', 'Martinez', 'Hernandez', 'MAHS010101HDFNRRA5', 'sara.mh@gmail.com', 'smartinez@alumno.ipn.mx', 5549879185, 5555547777, 'Calle Juarez', '1616', 'S', 'Iztapalapa', 'Iztapalapa', '09000'),
('2022600083', 'Tomas', 'Garcia', 'Lopez', 'GALT010101HDFNRRA5', 'tomas.gl@gmail.com', 'tgarcia@alumno.ipn.mx', 5518393009, 5522077752, 'Calle Hidalgo', '1717', 'T', 'Gustavo A. Madero', 'Gustavo A. Madero', '07000');

INSERT INTO Alumno (no_boleta, nom_al, ap_al, am_al, curp, email_p_alumno, email_i_alumno, telf_alumno, telm_alumno, calle, no_ext, no_int, colonia, delegacion, cp) VALUES
('2022600084', 'Uriel', 'Gonzalez', 'Sanchez', 'GOSU010101HDFNRRA5', 'uriel.gs@gmail.com', 'ugonzalezs2284@alumno.ipn.mx', 5512345678, 5587654321, 'Calle Pirules', '123', 'A', 'Jardines del Pedregal', 'Álvaro Obregón', '01900'),
('2022600085', 'Valeria', 'Hernandez', 'Gomez', 'HEGV010101HDFNRRA5', 'valeria.hg@gmail.com', 'vhernandezg2285@alumno.ipn.mx', 5598765432, 5512345678, 'Av. Oasis', '456', 'B', 'Los Girasoles', 'Coyoacán', '04920'),
('2022600086', 'Walter', 'Lopez', 'Martinez', 'LOMW010101HDFNRRA5', 'walter.lm@gmail.com', 'wlopezm2286@alumno.ipn.mx', 5511223344, 5599887766, 'Calle Nogales', '789', 'C', 'Santa María la Ribera', 'Cuauhtémoc', '06400'),
('2022600087', 'Ximena', 'Garcia', 'Sanchez', 'GASX010101HDFNRRA5', 'ximena.gs@gmail.com', 'xgarcias2287@alumno.ipn.mx', 5598372427, 5531913127, 'Paseo de la Cascada', '101', 'D', 'Jardines del Pedregal', 'Álvaro Obregón', '01900'),
('2022600088', 'Yahir', 'Fernandez', 'Garcia', 'FEGY010101HDFNRRA5', 'yahir.fg@gmail.com', 'yfernandezg2288@alumno.ipn.mx', 5598860057, 5560161866, 'Calle Lluvia', '202', 'E', 'Pedregal de Santo Domingo', 'Coyoacán', '04369'),
('2022600089', 'Zoe', 'Gomez', 'Hernandez', 'GOHZ010101HDFNRRA5', 'zoe.gh@gmail.com', 'zgomezh2289@alumno.ipn.mx', 5554360097, 5568806697, 'Av. Universidad', '303', 'F', 'Copilco Universidad', 'Coyoacán', '04360'),
('2022600090', 'Alan', 'Martinez', 'Gomez', 'MAGA010101HDFNRRA5', 'alan.mg@gmail.com', 'amartinezg2290@alumno.ipn.mx', 5575185334, 5537099001, 'Calle Cráter', '404', 'G', 'Jardines del Pedregal', 'Álvaro Obregón', '01900'),
('2022600091', 'Brenda', 'Gomez', 'Perez', 'GOPB010101HDFNRRA5', 'brenda.gp@gmail.com', 'bgomezp2291@alumno.ipn.mx', 5578365738, 5569699145, 'Calle Volcán', '505', 'H', 'Lomas de Chapultepec', 'Miguel Hidalgo', '11000'),
('2022600092', 'Cesar', 'Perez', 'Garcia', 'PEGC010101HDFNRRA5', 'cesar.pg@gmail.com', 'cperezg2292@alumno.ipn.mx', 5530845119, 5576501176, 'Calle Agua', '606', 'I', 'Jardines del Pedregal', 'Álvaro Obregón', '01900'),
('2022600093', 'Daniela', 'Gonzalez', 'Fernandez', 'GODD010101HDFNRRA5', 'daniela.gf@gmail.com', 'dgonzalezf2293@alumno.ipn.mx', 5599970561, 5551060904, 'Calle Fuego', '707', 'J', 'Pedregal de Santo Domingo', 'Coyoacán', '04369'),
('2022600094', 'Esteban', 'Gonzalez', 'Martinez', 'GOME010101HDFNRRA5', 'esteban.gm@gmail.com', 'egonzalezm2294@alumno.ipn.mx', 5567457326, 5572081695, 'Av. San Jerónimo', '808', 'K', 'Jardines del Pedregal', 'Álvaro Obregón', '01900'),
('2022600095', 'Fatima', 'Gonzalez', 'Hernandez', 'GOHF010101HDFNRRA5', 'fatima.gh@gmail.com', 'fgonzalezh2295@alumno.ipn.mx', 5533145160, 5535584281, 'Calle Roca', '909', 'L', 'Pedregal de Santo Domingo', 'Coyoacán', '04369'),
('2022600096', 'Gerardo', 'Lopez', 'Gonzalez', 'LOGG010101HDFNRRA5', 'gerardo.lg@gmail.com', 'glopezg2296@alumno.ipn.mx', 5581486043, 5514299313, 'Calle Hielo', '1010', 'M', 'Jardines del Pedregal', 'Álvaro Obregón', '01900'),
('2022600097', 'Hector', 'Martinez', 'Fernandez', 'MAFH010101HDFNRRA5', 'hector.mf@gmail.com', 'hmartinezf2297@alumno.ipn.mx', 5580013861, 5597951925, 'Av. Paseo del Pedregal', '1111', 'N', 'Jardines del Pedregal', 'Álvaro Obregón', '01900'),
('2022600098', 'Ingrid', 'Rodriguez', 'Lopez', 'ROLI010101HDFNRRA5', 'ingrid.rl@gmail.com', 'irodriguezl2298@alumno.ipn.mx', 5566387443, 5567592156, 'Calle Lava', '1212', 'O', 'Pedregal de Santo Domingo', 'Coyoacán', '04369'),
('2022600099', 'Javier', 'Fernandez', 'Sanchez', 'FESJ010101HDFNRRA5', 'javier.fs@gmail.com', 'jfernandezs2299@alumno.ipn.mx', 5543178369, 5513663418, 'Calle Cráter', '1313', 'P', 'Jardines del Pedregal', 'Álvaro Obregón', '01900'),
('2022600100', 'Kevin', 'Garcia', 'Rodriguez', 'GARK010101HDFNRRA5', 'kevin.gr@gmail.com', 'kgarciar22100@alumno.ipn.mx', 5528538538, 5597535866, 'Calle Nubes', '1414', 'Q', 'Lomas de Chapultepec', 'Miguel Hidalgo', '11000'),
('2022600101', 'Laura', 'Sanchez', 'Martinez', 'SAML010101HDFNRRA5', 'laura.sm@gmail.com', 'lsanchezm22101@alumno.ipn.mx', 5525211112, 5573911111, 'Calle Viento', '1515', 'R', 'Jardines del Pedregal', 'Álvaro Obregón', '01900'),
('2022600102', 'Mario', 'Rodriguez', 'Sanchez', 'ROSM010101HDFNRRA5', 'mario.rs@gmail.com', 'mrodriguezs22102@alumno.ipn.mx', 5549879185, 5555547777, 'Calle Jardín', '1616', 'S', 'Florida', 'Álvaro Obregón', '01030'),
('2022600103', 'Nancy', 'Lopez', 'Martinez', 'LOMN010101HDFNRRA5', 'nancy.lm@gmail.com', 'nlopezm22103@alumno.ipn.mx', 5518393009, 5522077752, 'Av. México', '1717', 'T', 'Hipódromo Condesa', 'Cuauhtémoc', '06170'),
('2022600104', 'Oscar', 'Hernandez', 'Fernandez', 'HEFO010101HDFNRRA5', 'oscar.hf@gmail.com', 'ohernandezf22104@alumno.ipn.mx', 5525398106, 5594334557, 'Calle Tamaulipas', '1818', 'U', 'Condesa', 'Cuauhtémoc', '06140'),
('2022600105', 'Patricia', 'Hernandez', 'Perez', 'HEPP010101HDFNRRA5', 'patricia.hp@gmail.com', 'phernandezp22105@alumno.ipn.mx', 5570455617, 5559837457, 'Calle Ámsterdam', '1919', 'V', 'Hipódromo', 'Cuauhtémoc', '06100'),
('2022600106', 'Ruben', 'Ramirez', 'Lopez', 'RALR010101HDFNRRA5', 'ruben.rl@gmail.com', 'rramirezl22106@alumno.ipn.mx', 5512345678, 5587654321, 'Calle Nuevo León', '2020', 'W', 'Hipódromo Condesa', 'Cuauhtémoc', '06170'),
('2022600107', 'Sandra', 'Martinez', 'Hernandez', 'MAHS010101HDFNRRA5', 'sandra.mh@gmail.com', 'smartinezh22107@alumno.ipn.mx', 5598765432, 5512345678, 'Calle Michoacán', '2121', 'X', 'Condesa', 'Cuauhtémoc', '06140'),
('2022600108', 'Tomas', 'Gomez', 'Perez', 'GOPT010101HDFNRRA5', 'tomas.gp@gmail.com', 'tgomezp22108@alumno.ipn.mx', 5511223344, 5599887766, 'Calle Veracruz', '2222', 'Y', 'Hipódromo', 'Cuauhtémoc', '06100'),
('2022600109', 'Ursula', 'Lopez', 'Garcia', 'LOGU010101HDFNRRA5', 'ursula.lg@gmail.com', 'ulopezg22109@alumno.ipn.mx', 5598372427, 5531913127, 'Calle Sonora', '2323', 'Z', 'Roma Norte', 'Cuauhtémoc', '06700'),
('2022600110', 'Victor', 'Hernandez', 'Martinez', 'HEMV010101HDFNRRA5', 'victor.hm@gmail.com', 'vhernandezm22110@alumno.ipn.mx', 5598860057, 5560161866, 'Calle Durango', '2424', 'A', 'Roma Norte', 'Cuauhtémoc', '06700'),
('2022600111', 'Wendy', 'Gonzalez', 'Sanchez', 'GOSW010101HDFNRRA5', 'wendy.gs@gmail.com', 'wgonzalezs22111@alumno.ipn.mx', 5554360097, 5568806697, 'Calle Orizaba', '2525', 'B', 'Roma Sur', 'Cuauhtémoc', '06760'),
('2022600112', 'Xavier', 'Martinez', 'Lopez', 'MALX010101HDFNRRA5', 'xavier.ml@gmail.com', 'xmartinezl22112@alumno.ipn.mx', 5575185334, 5537099001, 'Av. Insurgentes Sur', '2626', 'C', 'San Ángel', 'Álvaro Obregón', '01000'),
('2022600113', 'Yazmin', 'Perez', 'Gomez', 'PEGY010101HDFNRRA5', 'yazmin.pg@gmail.com', 'yperezg22113@alumno.ipn.mx', 5578365738, 5569699145, 'Calle Río Churubusco', '2727', 'D', 'Del Carmen', 'Coyoacán', '04100'),
('2022600114', 'Zabdiel', 'Sanchez', 'Ramirez', 'SARZ010101HDFNRRA5', 'zabdiel.sr@gmail.com', 'zsanchezr22114@alumno.ipn.mx', 5530845119, 5576501176, 'Calle Xola', '2828', 'E', 'Narvarte', 'Benito Juárez', '03020'),
('2022600115', 'Armando', 'Rodriguez', 'Fernandez', 'ROFA010101HDFNRRA5', 'armando.rf@gmail.com', 'arodriguezf22115@alumno.ipn.mx', 5599970561, 5551060904, 'Calle San Francisco', '2929', 'F', 'San Francisco Culhuacán', 'Coyoacán', '04260'),
('2022600116', 'Berenice', 'Garcia', 'Martinez', 'GAMB010101HDFNRRA5', 'berenice.gm@gmail.com', 'bgarciam22116@alumno.ipn.mx', 5567457326, 5572081695, 'Calle Coyoacán', '3030', 'G', 'Xoco', 'Benito Juárez', '03330'),
('2022600117', 'Carlos', 'Lopez', 'Hernandez', 'LOHC010101HDFNRRA5', 'carlos.lh@gmail.com', 'clopezh22117@alumno.ipn.mx', 5533145160, 5535584281, 'Av. Universidad', '3131', 'H', 'Oxtopulco Universidad', 'Coyoacán', '04318'),
('2022600118', 'Diana', 'Martinez', 'Gonzalez', 'MAGD010101HDFNRRA5', 'diana.mg@gmail.com', 'dmartinezg22118@alumno.ipn.mx', 5581486043, 5514299313, 'Calle Cerro del Agua', '3232', 'I', 'Copilco Universidad', 'Coyoacán', '04360'),
('2022600119', 'Eduardo', 'Perez', 'Ramirez', 'PERE010101HDFNRRA5', 'eduardo.pr@gmail.com', 'eperezr22119@alumno.ipn.mx', 5580013861, 5597951925, 'Av. Aztecas', '3333', 'J', 'Ajusco', 'Coyoacán', '04300'),
('2022600120', 'Fabiola', 'Sanchez', 'Lopez', 'SALF010101HDFNRRA5', 'fabiola.sl@gmail.com', 'fsanchezl22120@alumno.ipn.mx', 5566387443, 5567592156, 'Calle Nezahualcóyotl', '3434', 'K', 'Santa Úrsula Coapa', 'Coyoacán', '04650'),
('2022600121', 'Gustavo', 'Gonzalez', 'Martinez', 'GOMG010101HDFNRRA5', 'gustavo.gm@gmail.com', 'ggonzalezm22121@alumno.ipn.mx', 5543178369, 5513663418, 'Calle Moctezuma', '3535', 'L', 'Pedregal de Santa Úrsula', 'Coyoacán', '04600'),
('2022600122', 'Hector', 'Ramirez', 'Sanchez', 'RASH010101HDFNRRA5', 'hector.rs@gmail.com', 'hramirezs22122@alumno.ipn.mx', 5528538538, 5597535866, 'Calle Cuauhtémoc', '3636', 'M', 'Del Carmen', 'Coyoacán', '04100'),
('2022600123', 'Ivan', 'Lopez', 'Garcia', 'LOGI010101HDFNRRA5', 'ivan.lg@gmail.com', 'ilopezg22123@alumno.ipn.mx', 5525211112, 5573911111, 'Calle Allende', '3737', 'N', 'Del Carmen', 'Coyoacán', '04100'),
('2022600124', 'Jimena', 'Martinez', 'Hernandez', 'MAHJ010101HDFNRRA5', 'jimena.mh@gmail.com', 'jmartinezh22124@alumno.ipn.mx', 5549879185, 5555547777, 'Calle Londres', '3838', 'O', 'Del Carmen', 'Coyoacán', '04100'),
('2022600125', 'Kevin', 'Garcia', 'Lopez', 'GALK010101HDFNRRA5', 'kevin.gl@gmail.com', 'kgarcial22125@alumno.ipn.mx', 5518393009, 5522077752, 'Calle Viena', '3939', 'P', 'Del Carmen', 'Coyoacán', '04100'),
('2022600126', 'Leonardo', 'Hernandez', 'Fernandez', 'HEFL010101HDFNRRA5', 'leonardo.hf@gmail.com', 'lhernandezf22126@alumno.ipn.mx', 5525398106, 5594334557, 'Calle Centenario', '4040', 'Q', 'Del Carmen', 'Coyoacán', '04100'),
('2022600127', 'Mariana', 'Perez', 'Gomez', 'PEGM010101HDFNRRA5', 'mariana.pg@gmail.com', 'mperezg22127@alumno.ipn.mx', 5570455617, 5559837457, 'Av. División del Norte', '4141', 'R', 'Parque San Andrés', 'Coyoacán', '04040'),
('2022600128', 'Nicolas', 'Sanchez', 'Ramirez', 'SARN010101HDFNRRA5', 'nicolas.sr@gmail.com', 'nsanchezr22128@alumno.ipn.mx', 5512345678, 5587654321, 'Calle Miguel Ángel de Quevedo', '4242', 'S', 'Romero de Terreros', 'Coyoacán', '04310'),
('2022600129', 'Olivia', 'Martinez', 'Lopez', 'MALO010101HDFNRRA5', 'olivia.ml@gmail.com', 'omartinezl22129@alumno.ipn.mx', 5598765432, 5512345678, 'Calle Felipe Carrillo Puerto', '4343', 'T', 'Villa Coyoacán', 'Coyoacán', '04000'),
('2022600130', 'Pedro', 'Gomez', 'Perez', 'GOPP010101HDFNRRA5', 'pedro.gp@gmail.com', 'pgomezp22130@alumno.ipn.mx', 5511223344, 5599887766, 'Calle Melchor Ocampo', '4444', 'U', 'Santa Catarina', 'Coyoacán', '04010'),
('2022600131', 'Quetzalli', 'Lopez', 'Garcia', 'LOGQ010101HDFNRRA5', 'quetzalli.lg@gmail.com', 'qlopezg22131@alumno.ipn.mx', 5598372427, 5531913127, 'Calle Alberto Zamora', '4545', 'V', 'Santa Catarina', 'Coyoacán', '04010'),
('2022600132', 'Ricardo', 'Hernandez', 'Martinez', 'HEMR010101HDFNRRA5', 'ricardo.hm@gmail.com', 'rhernandezm22132@alumno.ipn.mx', 5598860057, 5560161866, 'Calle Tres Cruces', '4646', 'W', 'Santa Catarina', 'Coyoacán', '04010'),
('2022600133', 'Samuel', 'Gonzalez', 'Sanchez', 'GOSS010101HDFNRRA5', 'samuel.gs@gmail.com', 'sgonzalezs22133@alumno.ipn.mx', 5554360097, 5568806697, 'Av. Francisco Sosa', '4747', 'X', 'Barrio de Santa Catarina', 'Coyoacán', '04010'),
('2022600134', 'Tania', 'Martinez', 'Lopez', 'MALT010101HDFNRRA5', 'tania.ml@gmail.com', 'tmartinezl22134@alumno.ipn.mx', 5575185334, 5537099001, 'Calle Ignacio Aldama', '4848', 'Y', 'Barrio La Concepción', 'Coyoacán', '04020'),
('2022600135', 'Ulises', 'Perez', 'Gomez', 'PEGU010101HDFNRRA5', 'ulises.pg@gmail.com', 'uperezg22135@alumno.ipn.mx', 5578365738, 5569699145, 'Calle Pedro Sainz de Baranda', '4949', 'Z', 'Barrio La Concepción', 'Coyoacán', '04020'),
('2022600136', 'Valentina', 'Sanchez', 'Ramirez', 'SARV010101HDFNRRA5', 'valentina.sr@gmail.com', 'vsanchezr22136@alumno.ipn.mx', 5530845119, 5576501176, 'Calle Fernández Leal', '5050', 'A', 'Barrio La Concepción', 'Coyoacán', '04020'),
('2022600137', 'William', 'Rodriguez', 'Fernandez', 'ROFW010101HDFNRRA5', 'william.rf@gmail.com', 'wrodriguezf22137@alumno.ipn.mx', 5599970561, 5551060904, 'Av. Miguel Hidalgo', '5151', 'B', 'Barrio San Lucas', 'Coyoacán', '04030'),
('2022600138', 'Xochitl', 'Garcia', 'Martinez', 'GAMX010101HDFNRRA5', 'xochitl.gm@gmail.com', 'xgarciam22138@alumno.ipn.mx', 5567457326, 5572081695, 'Calle Xicoténcatl', '5252', 'C', 'Barrio San Lucas', 'Coyoacán', '04030'),
('2022600139', 'Yael', 'Lopez', 'Hernandez', 'LOHY010101HDFNRRA5', 'yael.lh@gmail.com', 'ylopezh22139@alumno.ipn.mx', 5533145160, 5535584281, 'Calle General Anaya', '5353', 'D', 'Barrio San Diego Churubusco', 'Coyoacán', '04120'),
('2022600140', 'Zaira', 'Martinez', 'Gonzalez', 'MAGZ010101HDFNRRA5', 'zaira.mg@gmail.com', 'zmartinezg22140@alumno.ipn.mx', 5581486043, 5514299313, 'Calle 5 de Mayo', '5454', 'E', 'Barrio San Diego Churubusco', 'Coyoacán', '04120');

INSERT INTO Historial_Academico (no_boleta, id_plan) VALUES
(2020600407, 3),
(2022600021, 3),
(2022600022, 3),
(2022600023, 3),
(2022600001, 3),
(2022600002, 3),
(2022600003, 3),
(2022600004, 3),
(2022600005, 3),
(2022600006, 3),
(2022600007, 3),
(2022600008, 3),
(2022600009, 3),
(2022600010, 3),
(2022600011, 3),
(2022600012, 3),
(2022600014, 3),
(2022600015, 3),
(2022600016, 3),
(2022600017, 3),
(2022600018, 3),
(2022600019, 3),
(2022600020, 3),
(2022600024, 3),
(2022600025, 3),
(2022600026, 3),
(2022600027, 3),
(2022600028, 3),
(2022600029, 3),
(2022600030, 3),
(2022600031, 3),
(2022600032, 3),
(2022600033, 3),
(2022600034, 3),
(2022600035, 3),
(2022600036, 3),
(2022600037, 3),
(2022600038, 3),
(2022600039, 3),
(2022600040, 3),
(2022600041, 3),
(2022600042, 3),
(2022600043, 3),
(2022600044, 7),
(2022600045, 7),
(2022600046, 7),
(2022600047, 7),
(2022600048, 7),
(2022600049, 7),
(2022600050, 7),
(2022600051, 7),
(2022600052, 7),
(2022600053, 7),
(2022600054, 7),
(2022600055, 7),
(2022600056, 7),
(2022600057, 7),
(2022600058, 7),
(2022600059, 7),
(2022600060, 7),
(2022600061, 7),
(2022600062, 7),
(2022600063, 7),
(2022600064, 5),
(2022600065, 5),
(2022600066, 5),
(2022600067, 5),
(2022600068, 5),
(2022600069, 5),
(2022600070, 5),
(2022600071, 5),
(2022600072, 5),
(2022600073, 5),
(2022600074, 5),
(2022600075, 5),
(2022600076, 5),
(2022600077, 5),
(2022600078, 5),
(2022600079, 5),
(2022600080, 5),
(2022600081, 5),
(2022600082, 5),
(2022600083, 5),
(2022600084, 3),
(2022600085, 3),
(2022600086, 3),
(2022600087, 3),
(2022600088, 3),
(2022600089, 3),
(2022600090, 3),
(2022600091, 3),
(2022600092, 3),
(2022600093, 3),
(2022600094, 3),
(2022600095, 3),
(2022600096, 3),
(2022600097, 3),
(2022600098, 3),
(2022600099, 3),
(2022600100, 3),
(2022600101, 3),
(2022600102, 3),
(2022600103, 3),
(2022600104, 3),
(2022600105, 3),
(2022600106, 7),
(2022600107, 7),
(2022600108, 7),
(2022600109, 7),
(2022600110, 7),
(2022600111, 7),
(2022600112, 7),
(2022600113, 7),
(2022600114, 7),
(2022600115, 7),
(2022600116, 7),
(2022600117, 7),
(2022600118, 7),
(2022600119, 7),
(2022600120, 7),
(2022600121, 7),
(2022600122, 7),
(2022600123, 7),
(2022600124, 7),
(2022600125, 7),
(2022600126, 7),
(2022600127, 7),
(2022600128, 5),
(2022600129, 5),
(2022600130, 5),
(2022600131, 5),
(2022600132, 5),
(2022600133, 5),
(2022600134, 5),
(2022600135, 5),
(2022600136, 5),
(2022600137, 5),
(2022600138, 5),
(2022600139, 5),
(2022600140, 5);

-- ============================================================================
-- (7) Grupo
-- ============================================================================
-- Secuencias Informatica por periodo
INSERT INTO Grupo (semestre, abr_carr, turno, no_grupo, id_periodo, id_plan) VALUES
-- Periodo 24/2
(1, 'N', 'M', 1, 242, 3),
(1, 'N', 'M', 2, 242, 3),
(1, 'N', 'M', 3, 242, 3),
(1, 'N', 'M', 4, 242, 3),
(1, 'N', 'V', 1, 242, 3),
(1, 'N', 'V', 2, 242, 3),
(1, 'N', 'V', 3, 242, 3),
(1, 'N', 'V', 4, 242, 3),
(2, 'N', 'M', 1, 242, 3),
(2, 'N', 'M', 2, 242, 3),
(2, 'N', 'M', 3, 242, 3),
(2, 'N', 'M', 4, 242, 3),
(2, 'N', 'V', 1, 242, 3),
(2, 'N', 'V', 2, 242, 3),
(2, 'N', 'V', 3, 242, 3),
(2, 'N', 'V', 4, 242, 3),
(3, 'N', 'M', 1, 242, 3),
(3, 'N', 'M', 2, 242, 3),
(3, 'N', 'M', 3, 242, 3),
(3, 'N', 'M', 4, 242, 3),
(3, 'N', 'V', 1, 242, 3),
(3, 'N', 'V', 2, 242, 3),
(3, 'N', 'V', 3, 242, 3),
(3, 'N', 'V', 4, 242, 3),
(4, 'N', 'M', 1, 242, 3),
(4, 'N', 'M', 2, 242, 3),
(4, 'N', 'M', 3, 242, 3),
(4, 'N', 'M', 4, 242, 3),
(4, 'N', 'V', 1, 242, 3),
(4, 'N', 'V', 2, 242, 3),
(4, 'N', 'V', 3, 242, 3),
(4, 'N', 'V', 4, 242, 3),
(5, 'N', 'M', 1, 242, 3),
(5, 'N', 'M', 2, 242, 3),
(5, 'N', 'M', 3, 242, 3),
(5, 'N', 'M', 4, 242, 3),
(5, 'N', 'V', 1, 242, 3),
(5, 'N', 'V', 2, 242, 3),
(5, 'N', 'V', 3, 242, 3),
(5, 'N', 'V', 4, 242, 3),
-- Periodo 25/1
(1, 'N', 'M', 1, 251, 3),
(1, 'N', 'M', 2, 251, 3),
(1, 'N', 'M', 3, 251, 3),
(1, 'N', 'M', 4, 251, 3),
(1, 'N', 'V', 1, 251, 3),
(1, 'N', 'V', 2, 251, 3),
(1, 'N', 'V', 3, 251, 3),
(1, 'N', 'V', 4, 251, 3),
(2, 'N', 'M', 1, 251, 3),
(2, 'N', 'M', 2, 251, 3),
(2, 'N', 'M', 3, 251, 3),
(2, 'N', 'M', 4, 251, 3),
(2, 'N', 'V', 1, 251, 3),
(2, 'N', 'V', 2, 251, 3),
(2, 'N', 'V', 3, 251, 3),
(2, 'N', 'V', 4, 251, 3),
(3, 'N', 'M', 1, 251, 3),
(3, 'N', 'M', 2, 251, 3),
(3, 'N', 'M', 3, 251, 3),
(3, 'N', 'M', 4, 251, 3),
(3, 'N', 'V', 1, 251, 3),
(3, 'N', 'V', 2, 251, 3),
(3, 'N', 'V', 3, 251, 3),
(3, 'N', 'V', 4, 251, 3),
(4, 'N', 'M', 1, 251, 3),
(4, 'N', 'M', 2, 251, 3),
(4, 'N', 'M', 3, 251, 3),
(4, 'N', 'M', 4, 251, 3),
(4, 'N', 'V', 1, 251, 3),
(4, 'N', 'V', 2, 251, 3),
(4, 'N', 'V', 3, 251, 3),
(4, 'N', 'V', 4, 251, 3),
(5, 'N', 'M', 1, 251, 3),
(5, 'N', 'M', 2, 251, 3),
(5, 'N', 'M', 3, 251, 3),
(5, 'N', 'M', 4, 251, 3),
(5, 'N', 'V', 1, 251, 3),
(5, 'N', 'V', 2, 251, 3),
(5, 'N', 'V', 3, 251, 3),
(5, 'N', 'V', 4, 251, 3),
-- Optativas
(5, 'N', 'M', 7, 242, 3),
(5, 'N', 'M', 8, 242, 3),
(5, 'N', 'M', 9, 242, 3),
(5, 'N', 'V', 7, 242, 3),
(5, 'N', 'V', 8, 242, 3),
(5, 'N', 'V', 9, 242, 3),
(5, 'N', 'M', 7, 251, 3),
(5, 'N', 'M', 8, 251, 3),
(5, 'N', 'M', 9, 251, 3),
(5, 'N', 'V', 7, 251, 3),
(5, 'N', 'V', 8, 251, 3),
(5, 'N', 'V', 9, 251, 3),
-- Industrial
(1, 'I', 'M', 1, 242, 7),
(1, 'I', 'M', 2, 242, 7),
(1, 'I', 'M', 3, 242, 7),
(1, 'I', 'M', 4, 242, 7),
(1, 'I', 'V', 1, 242, 7),
(1, 'I', 'V', 2, 242, 7),
(1, 'I', 'V', 3, 242, 7),
(1, 'I', 'V', 4, 242, 7),
(2, 'I', 'M', 1, 242, 7),
(2, 'I', 'M', 2, 242, 7),
(2, 'I', 'M', 3, 242, 7),
(2, 'I', 'M', 4, 242, 7),
(2, 'I', 'V', 1, 242, 7),
(2, 'I', 'V', 2, 242, 7),
(2, 'I', 'V', 3, 242, 7),
(2, 'I', 'V', 4, 242, 7),
(3, 'I', 'M', 1, 242, 7),
(3, 'I', 'M', 2, 242, 7),
(3, 'I', 'M', 3, 242, 7),
(3, 'I', 'M', 4, 242, 7),
(3, 'I', 'V', 1, 242, 7),
(3, 'I', 'V', 2, 242, 7),
(3, 'I', 'V', 3, 242, 7),
(3, 'I', 'V', 4, 242, 7),
(4, 'I', 'M', 1, 242, 7),
(4, 'I', 'M', 2, 242, 7),
(4, 'I', 'M', 3, 242, 7),
(4, 'I', 'M', 4, 242, 7),
(4, 'I', 'V', 1, 242, 7),
(4, 'I', 'V', 2, 242, 7),
(4, 'I', 'V', 3, 242, 7),
(4, 'I', 'V', 4, 242, 7),
(5, 'I', 'M', 1, 242, 7),
(5, 'I', 'M', 2, 242, 7),
(5, 'I', 'M', 3, 242, 7),
(5, 'I', 'M', 4, 242, 7),
(5, 'I', 'V', 1, 242, 7),
(5, 'I', 'V', 2, 242, 7),
(5, 'I', 'V', 3, 242, 7),
(5, 'I', 'V', 4, 242, 7),
-- Periodo 25/1
(1, 'I', 'M', 1, 251, 7),
(1, 'I', 'M', 2, 251, 7),
(1, 'I', 'M', 3, 251, 7),
(1, 'I', 'M', 4, 251, 7),
(1, 'I', 'V', 1, 251, 7),
(1, 'I', 'V', 2, 251, 7),
(1, 'I', 'V', 3, 251, 7),
(1, 'I', 'V', 4, 251, 7),
(2, 'I', 'M', 1, 251, 7),
(2, 'I', 'M', 2, 251, 7),
(2, 'I', 'M', 3, 251, 7),
(2, 'I', 'M', 4, 251, 7),
(2, 'I', 'V', 1, 251, 7),
(2, 'I', 'V', 2, 251, 7),
(2, 'I', 'V', 3, 251, 7),
(2, 'I', 'V', 4, 251, 7),
(3, 'I', 'M', 1, 251, 7),
(3, 'I', 'M', 2, 251, 7),
(3, 'I', 'M', 3, 251, 7),
(3, 'I', 'M', 4, 251, 7),
(3, 'I', 'V', 1, 251, 7),
(3, 'I', 'V', 2, 251, 7),
(3, 'I', 'V', 3, 251, 7),
(3, 'I', 'V', 4, 251, 7),
(4, 'I', 'M', 1, 251, 7),
(4, 'I', 'M', 2, 251, 7),
(4, 'I', 'M', 3, 251, 7),
(4, 'I', 'M', 4, 251, 7),
(4, 'I', 'V', 1, 251, 7),
(4, 'I', 'V', 2, 251, 7),
(4, 'I', 'V', 3, 251, 7),
(4, 'I', 'V', 4, 251, 7),
(5, 'I', 'M', 1, 251, 7),
(5, 'I', 'M', 2, 251, 7),
(5, 'I', 'M', 3, 251, 7),
(5, 'I', 'M', 4, 251, 7),
(5, 'I', 'V', 1, 251, 7),
(5, 'I', 'V', 2, 251, 7),
(5, 'I', 'V', 3, 251, 7),
(5, 'I', 'V', 4, 251, 7),
-- Transporte
(1, 'T', 'M', 1, 242, 5),
(1, 'T', 'M', 2, 242, 5),
(1, 'T', 'M', 3, 242, 5),
(1, 'T', 'M', 4, 242, 5),
(1, 'T', 'V', 1, 242, 5),
(1, 'T', 'V', 2, 242, 5),
(1, 'T', 'V', 3, 242, 5),
(1, 'T', 'V', 4, 242, 5),
(2, 'T', 'M', 1, 242, 5),
(2, 'T', 'M', 2, 242, 5),
(2, 'T', 'M', 3, 242, 5),
(2, 'T', 'M', 4, 242, 5),
(2, 'T', 'V', 1, 242, 5),
(2, 'T', 'V', 2, 242, 5),
(2, 'T', 'V', 3, 242, 5),
(2, 'T', 'V', 4, 242, 5),
(3, 'T', 'M', 1, 242, 5),
(3, 'T', 'M', 2, 242, 5),
(3, 'T', 'M', 3, 242, 5),
(3, 'T', 'M', 4, 242, 5),
(3, 'T', 'V', 1, 242, 5),
(3, 'T', 'V', 2, 242, 5),
(3, 'T', 'V', 3, 242, 5),
(3, 'T', 'V', 4, 242, 5),
(4, 'T', 'M', 1, 242, 5),
(4, 'T', 'M', 2, 242, 5),
(4, 'T', 'M', 3, 242, 5),
(4, 'T', 'M', 4, 242, 5),
(4, 'T', 'V', 1, 242, 5),
(4, 'T', 'V', 2, 242, 5),
(4, 'T', 'V', 3, 242, 5),
(4, 'T', 'V', 4, 242, 5),
(5, 'T', 'M', 1, 242, 5),
(5, 'T', 'M', 2, 242, 5),
(5, 'T', 'M', 3, 242, 5),
(5, 'T', 'M', 4, 242, 5),
(5, 'T', 'V', 1, 242, 5),
(5, 'T', 'V', 2, 242, 5),
(5, 'T', 'V', 3, 242, 5),
(5, 'T', 'V', 4, 242, 5),
-- Periodo 25/1
(1, 'T', 'M', 1, 251, 5),
(1, 'T', 'M', 2, 251, 5),
(1, 'T', 'M', 3, 251, 5),
(1, 'T', 'M', 4, 251, 5),
(1, 'T', 'V', 1, 251, 5),
(1, 'T', 'V', 2, 251, 5),
(1, 'T', 'V', 3, 251, 5),
(1, 'T', 'V', 4, 251, 5),
(2, 'T', 'M', 1, 251, 5),
(2, 'T', 'M', 2, 251, 5),
(2, 'T', 'M', 3, 251, 5),
(2, 'T', 'M', 4, 251, 5),
(2, 'T', 'V', 1, 251, 5),
(2, 'T', 'V', 2, 251, 5),
(2, 'T', 'V', 3, 251, 5),
(2, 'T', 'V', 4, 251, 5),
(3, 'T', 'M', 1, 251, 5),
(3, 'T', 'M', 2, 251, 5),
(3, 'T', 'M', 3, 251, 5),
(3, 'T', 'M', 4, 251, 5),
(3, 'T', 'V', 1, 251, 5),
(3, 'T', 'V', 2, 251, 5),
(3, 'T', 'V', 3, 251, 5),
(3, 'T', 'V', 4, 251, 5),
(4, 'T', 'M', 1, 251, 5),
(4, 'T', 'M', 2, 251, 5),
(4, 'T', 'M', 3, 251, 5),
(4, 'T', 'M', 4, 251, 5),
(4, 'T', 'V', 1, 251, 5),
(4, 'T', 'V', 2, 251, 5),
(4, 'T', 'V', 3, 251, 5),
(4, 'T', 'V', 4, 251, 5),
(5, 'T', 'M', 1, 251, 5),
(5, 'T', 'M', 2, 251, 5),
(5, 'T', 'M', 3, 251, 5),
(5, 'T', 'M', 4, 251, 5),
(5, 'T', 'V', 1, 251, 5),
(5, 'T', 'V', 2, 251, 5),
(5, 'T', 'V', 3, 251, 5),
(5, 'T', 'V', 4, 251, 5),
-- Optativas
(5, 'T', 'M', 7, 242, 5),
(5, 'T', 'M', 8, 242, 5),
(5, 'T', 'M', 9, 242, 5),
(5, 'T', 'V', 7, 242, 5),
(5, 'T', 'V', 8, 242, 5),
(5, 'T', 'V', 9, 242, 5),
(5, 'T', 'M', 7, 251, 5),
(5, 'T', 'M', 8, 251, 5),
(5, 'T', 'M', 9, 251, 5),
(5, 'T', 'V', 7, 251, 5),
(5, 'T', 'V', 8, 251, 5),
(5, 'T', 'V', 9, 251, 5);

-- Para generar historial academico
INSERT INTO Grupo (semestre, abr_carr, turno, no_grupo, id_periodo, id_plan) VALUES
-- Periodo 22/1
(1, 'N', 'M', 1, 221, 3);

INSERT INTO Grupo (semestre, abr_carr, turno, no_grupo, id_periodo, id_plan) VALUES
-- Periodo 22/2
(1, 'N', 'M', 1, 222, 3),
(2, 'N', 'V', 1, 222, 3);

INSERT INTO Grupo (semestre, abr_carr, turno, no_grupo, id_periodo, id_plan) VALUES
-- Periodo 23/1
(3, 'N', 'V', 1, 231, 3);

-- ============================================================================
-- (8) Grupo_Horario
-- ============================================================================
-- INSERTS SEMESTRE 1 grupo 1 informatica matutino
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 1, 'M', 1, '01', 40, '11:00:00', '13:00:00', NULL, NULL, '7:00:00', '9:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 1, 'M', 1, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '9:00:00', '11:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 1, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 3),
('N', 242, 1, 'M', 1, '05', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 3),
('N', 242, 1, 'M', 1, '03', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 1, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', 3),-- Miercoles y Viernes
('N', 242, 1, 'M', 1, '07', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 3); -- LUNES Y VIERNES
-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 1, 'M', 2, '01', 40, '10:00:00', '12:00:00', NULL, NULL, '8:00:00', '10:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 1, 'M', 2, '02', 40, '12:00:00', '14:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 3), -- LUNES Y MIERCOLES
('N', 242, 1, 'M', 2, '04', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 3),
('N', 242, 1, 'M', 2, '05', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 3),
('N', 242, 1, 'M', 2, '03', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 1, 'M', 2, '06', 40, NULL, NULL, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', 3),-- MIERCOLES Y VIERNES
('N', 242, 1, 'M', 2, '07', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 3); -- LUNES Y VIERNES

-- SEMESTRE 1 GRUPO 1 Informatica Vespertino
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 1, 'V', 1, '01', 40, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 1, 'V', 1, '02', 40, '19:00:00', '21:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 1, 'V', 1, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 3),
('N', 242, 1, 'V', 1, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 3),
('N', 242, 1, 'V', 1, '03', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 1, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', 3),-- Miercoles y Viernes
('N', 242, 1, 'V', 1, '07', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 3); -- LUNES Y VIERNES
-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 1, 'V', 2, '01', 40, '16:00:00', '18:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 1, 'V', 2, '02', 40, '18:00:00', '20:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 3), -- LUNES Y MIERCOLES
('N', 242, 1, 'V', 2, '04', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 3),
('N', 242, 1, 'V', 2, '05', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 3),
('N', 242, 1, 'V', 2, '03', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 1, 'V', 2, '06', 40, NULL, NULL, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', 3),-- MIERCOLES Y VIERNES
('N', 242, 1, 'V', 2, '07', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 3); -- LUNES Y VIERNES    

-- SEMESTRE 2 Grupo 1 Informatica Matutino
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 2, 'M', 1, '01', 40, '12:00:00', '14:00:00', NULL, NULL, '7:00:00', '9:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 2, 'M', 1, '02', 40, '10:00:00', '12:00:00', NULL, NULL, '9:00:00', '11:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 2, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 3),
('N', 242, 2, 'M', 1, '05', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 3),
('N', 242, 2, 'M', 1, '03', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 2, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', 3),-- Miercoles y Viernes
('N', 242, 2, 'M', 1, '07', 40, '07:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3), -- LUNES
('N', 242, 2, 'M', 1, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '12:00:00', 3); -- VIERNES

-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 2, 'M', 2, '01', 40, '11:00:00', '13:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 2, 'M', 2, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 3), -- LUNES Y MIERCOLES
('N', 242, 2, 'M', 2, '04', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 3),
('N', 242, 2, 'M', 2, '05', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 3),
('N', 242, 2, 'M', 2, '03', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 2, 'M', 2, '06', 40, NULL, NULL, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', 3),-- MIERCOLES Y VIERNES
('N', 242, 2, 'M', 2, '07', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3), -- LUNES
('N', 242, 2, 'M', 2, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 3); -- VIERNES


-- SEMESTRE 2 GRUPO 1 INFORMATICA VESPERTINO
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 2, 'V', 1, '01', 40, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 2, 'V', 1, '02', 40, '19:00:00', '21:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 2, 'V', 1, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 3),
('N', 242, 2, 'V', 1, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 3),
('N', 242, 2, 'V', 1, '03', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 2, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', 3),-- Miercoles y Viernes
('N', 242, 2, 'V', 1, '07', 40, '14:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3), -- LUNES
('N', 242, 2, 'V', 1, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '20:00:00', 3); -- VIERNES

-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 2, 'V', 2, '01', 40, '16:00:00', '18:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 2, 'V', 2, '02', 40, '18:00:00', '20:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 3), -- LUNES Y MIERCOLES
('N', 242, 2, 'V', 2, '04', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 3),
('N', 242, 2, 'V', 2, '05', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 3),
('N', 242, 2, 'V', 2, '03', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 2, 'V', 2, '06', 40, NULL, NULL, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', 3),-- MIERCOLES Y VIERNES
('N', 242, 2, 'V', 2, '07', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 3); -- LUNES

-- INSERTS SEMESTRE 3 grupo 1 informatica matutino
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 3, 'M', 1, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '9:00:00', '11:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 3, 'M', 1, '01', 40, '11:00:00', '13:00:00', NULL, NULL, '7:00:00', '9:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 3, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 3),
('N', 242, 3, 'M', 1, '05', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 3),
('N', 242, 3, 'M', 1, '03', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 3, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', 3),-- Miercoles y Viernes
('N', 242, 3, 'M', 1, '07', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 3); -- LUNES Y VIERNES

-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 3, 'M', 2, '01', 40, '10:00:00', '12:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 3, 'M', 2, '02', 40, '08:00:00', '10:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 3), -- LUNES Y MIERCOLES
('N', 242, 3, 'M', 2, '04', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 3),
('N', 242, 3, 'M', 2, '05', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 3),
('N', 242, 3, 'M', 2, '03', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 3, 'M', 2, '06', 40, NULL, NULL, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', 3),-- MIERCOLES Y VIERNES
('N', 242, 3, 'M', 2, '07', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 3); -- LUNES Y VIERNES

-- SEMESTRE 3 GRUPO 1 Informatica Vespertino
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 3, 'V', 1, '01', 40, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 3, 'V', 1, '02', 40, '19:00:00', '21:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 3, 'V', 1, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 3),
('N', 242, 3, 'V', 1, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 3),
('N', 242, 3, 'V', 1, '03', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 3, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', 3),-- Miercoles y Viernes
('N', 242, 3, 'V', 1, '07', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 3); -- LUNES Y VIERNES

-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 3, 'V', 2, '01', 40, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 3, 'V', 2, '02', 40, '19:00:00', '21:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 3, 'V', 2, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 3),
('N', 242, 3, 'V', 2, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 3),
('N', 242, 3, 'V', 2, '03', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 3, 'V', 2, '06', 40, NULL, NULL, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', 3),-- Miercoles y Viernes
('N', 242, 3, 'V', 2, '07', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 3); -- LUNES Y VIERNES

-- INSERTS SEMESTRE 4 grupo 1 informatica matutino
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 4, 'M', 1, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '9:00:00', '11:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 4, 'M', 1, '01', 40, '11:00:00', '13:00:00', NULL, NULL, '7:00:00', '9:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 4, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 3),
('N', 242, 4, 'M', 1, '05', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 3),
('N', 242, 4, 'M', 1, '03', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 4, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', 3),-- Miercoles y Viernes
('N', 242, 4, 'M', 1, '07', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 3); -- LUNES Y VIERNES

-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 4, 'M', 2, '01', 40, '10:00:00', '12:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 4, 'M', 2, '02', 40, '08:00:00', '10:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 3), -- LUNES Y MIERCOLES
('N', 242, 4, 'M', 2, '04', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 3),
('N', 242, 4, 'M', 2, '05', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 3),
('N', 242, 4, 'M', 2, '03', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 4, 'M', 2, '06', 40, NULL, NULL, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', 3),-- MIERCOLES Y VIERNES
('N', 242, 4, 'M', 2, '07', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 3); -- LUNES Y VIERNES

-- SEMESTRE 4 GRUPO 1 Informatica Vespertino
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 4, 'V', 1, '01', 40, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 4, 'V', 1, '02', 40, '19:00:00', '21:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 4, 'V', 1, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 3),
('N', 242, 4, 'V', 1, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 3),
('N', 242, 4, 'V', 1, '03', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 4, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', 3),-- Miercoles y Viernes
('N', 242, 4, 'V', 1, '07', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 3); -- LUNES Y VIERNES

-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 4, 'V', 2, '01', 40, '16:00:00', '18:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 4, 'V', 2, '02', 40, '18:00:00', '20:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 3), -- LUNES Y MIERCOLES
('N', 242, 4, 'V', 2, '04', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 3),
('N', 242, 4, 'V', 2, '05', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 3),
('N', 242, 4, 'V', 2, '03', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 4, 'V', 2, '06', 40, NULL, NULL, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', 3),-- Miercoles y Viernes
('N', 242, 4, 'V', 2, '07', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 3); -- LUNES Y VIERNES

-- INSERTS SEMESTRE 5 grupo 1 informatica matutino
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 5, 'M', 1, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '9:00:00', '11:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 5, 'M', 1, '01', 40, '11:00:00', '13:00:00', NULL, NULL, '7:00:00', '9:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 5, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 3),
('N', 242, 5, 'M', 1, '05', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 3),
('N', 242, 5, 'M', 1, '03', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 5, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', 3),-- Miercoles y Viernes
('N', 242, 5, 'M', 1, '07', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 3); -- LUNES Y VIERNES

-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 5, 'M', 2, '01', 40, '10:00:00', '12:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 5, 'M', 2, '02', 40, '08:00:00', '10:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 3), -- LUNES Y MIERCOLES
('N', 242, 5, 'M', 2, '04', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 3),
('N', 242, 5, 'M', 2, '05', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 3),
('N', 242, 5, 'M', 2, '03', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 5, 'M', 2, '06', 40, NULL, NULL, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', 3),-- MIERCOLES Y VIERNES
('N', 242, 5, 'M', 2, '07', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 3); -- LUNES Y VIERNES

-- SEMESTRE 5 GRUPO 1 Informatica Vespertino
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 5, 'V', 1, '01', 40, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 5, 'V', 1, '02', 40, '19:00:00', '21:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 242, 5, 'V', 1, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 3),
('N', 242, 5, 'V', 1, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 3),
('N', 242, 5, 'V', 1, '03', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 5, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', 3),-- Miercoles y Viernes
('N', 242, 5, 'V', 1, '07', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 3); -- LUNES Y VIERNES

-- Grupo 2
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 5, 'V', 2, '01', 40, '16:00:00', '18:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, 3),
('N', 242, 5, 'V', 2, '02', 40, '18:00:00', '20:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 3), -- LUNES Y MIERCOLES
('N', 242, 5, 'V', 2, '04', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 3),
('N', 242, 5, 'V', 2, '05', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 3),
('N', 242, 5, 'V', 2, '03', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 242, 5, 'V', 2, '06', 40, NULL, NULL, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', 3),-- MIERCOLES Y VIERNES
('N', 242, 5, 'V', 2, '07', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 3); -- LUNES Y VIERNES

-- OPTATIVAS
INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 242, 5, 'M', 7, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '13:00:00', '15:00:00', 3),
('N', 242, 5, 'M', 8, '09', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '13:00:00', '15:00:00', 3),
('N', 242, 5, 'M', 9, '10', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '13:00:00', '15:00:00', 3),
('N', 242, 5, 'V', 7, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '19:00:00', '22:00:00', 3),
('N', 242, 5, 'V', 8, '09', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '19:00:00', '22:00:00', 3),
('N', 242, 5, 'V', 9, '10', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '19:00:00', '22:00:00', 3);

-- Semestre 1 - Ingeniería Industrial - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 1, 'M', 1, '01', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 7), -- LUNES Y VIERNES
('I', 242, 1, 'M', 1, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, 7), -- LUNES Y MIERCOLES
('I', 242, 1, 'M', 1, '03', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 7), -- MARTES Y JUEVES
('I', 242, 1, 'M', 1, '04', 40, NULL, NULL, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', 7), -- MIERCOLES Y VIERNES
('I', 242, 1, 'M', 1, '05', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 7), -- LUNES Y MIERCOLES
('I', 242, 1, 'M', 1, '06', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 7), -- MARTES Y JUEVES
('I', 242, 1, 'M', 1, '07', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 7); -- MARTES Y JUEVES

-- Semestre 1 - Ingeniería Industrial - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 1, 'M', 2, '01', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 7),
('I', 242, 1, 'M', 2, '02', 40, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 1, 'M', 2, '03', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 7),
('I', 242, 1, 'M', 2, '04', 40, NULL, NULL, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', 7),
('I', 242, 1, 'M', 2, '05', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 1, 'M', 2, '06', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 7),
('I', 242, 1, 'M', 2, '07', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 7);

-- Semestre 1 - Ingeniería Industrial - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 1, 'V', 1, '01', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 7),
('I', 242, 1, 'V', 1, '02', 40, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 1, 'V', 1, '03', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 7),
('I', 242, 1, 'V', 1, '04', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', 7),
('I', 242, 1, 'V', 1, '05', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 1, 'V', 1, '06', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 7),
('I', 242, 1, 'V', 1, '07', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 7);

-- Semestre 1 - Ingeniería Industrial - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 1, 'V', 2, '01', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 7),
('I', 242, 1, 'V', 2, '02', 40, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 1, 'V', 2, '03', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 7),
('I', 242, 1, 'V', 2, '04', 40, NULL, NULL, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', 7),
('I', 242, 1, 'V', 2, '05', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 1, 'V', 2, '06', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 7),
('I', 242, 1, 'V', 2, '07', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 7);

-- Semestre 2 - Ingeniería Industrial - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 2, 'M', 1, '01', 40, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 2, 'M', 1, '02', 40, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '07:00:00', '09:00:00', 7),
('I', 242, 2, 'M', 1, '03', 40, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 7),
('I', 242, 2, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 7),
('I', 242, 2, 'M', 1, '05', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 2, 'M', 1, '06', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 7),
('I', 242, 2, 'M', 1, '07', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 7),
('I', 242, 2, 'M', 1, '08', 40, NULL, NULL, NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, '11:00:00', '13:00:00', 7);

-- Semestre 2 - Ingeniería Industrial - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 2, 'M', 2, '01', 40, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 2, 'M', 2, '02', 40, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '08:00:00', '10:00:00', 7),
('I', 242, 2, 'M', 2, '03', 40, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 7),
('I', 242, 2, 'M', 2, '04', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 7),
('I', 242, 2, 'M', 2, '05', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 2, 'M', 2, '06', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 7),
('I', 242, 2, 'M', 2, '07', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 7),
('I', 242, 2, 'M', 2, '08', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '12:00:00', '14:00:00', 7);

-- Semestre 2 - Ingeniería Industrial - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 2, 'V', 1, '01', 40, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 2, 'V', 1, '02', 40, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '14:00:00', '16:00:00', 7),
('I', 242, 2, 'V', 1, '03', 40, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 7),
('I', 242, 2, 'V', 1, '04', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 7),
('I', 242, 2, 'V', 1, '05', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 2, 'V', 1, '06', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 7),
('I', 242, 2, 'V', 1, '07', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 7),
('I', 242, 2, 'V', 1, '08', 40, NULL, NULL, NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, '18:00:00', '20:00:00', 7);

-- Semestre 2 - Ingeniería Industrial - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 2, 'V', 2, '01', 40, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 2, 'V', 2, '02', 40, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', 7),
('I', 242, 2, 'V', 2, '03', 40, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 7),
('I', 242, 2, 'V', 2, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 7),
('I', 242, 2, 'V', 2, '05', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 2, 'V', 2, '06', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 7),
('I', 242, 2, 'V', 2, '07', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 7),
('I', 242, 2, 'V', 2, '08', 40, NULL, NULL, NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, '19:00:00', '21:00:00', 7);

-- Semestre 3 - Ingeniería Industrial - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 3, 'M', 1, '01', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 7),
('I', 242, 3, 'M', 1, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 3, 'M', 1, '03', 40, NULL, NULL, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', 7),
('I', 242, 3, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 7),
('I', 242, 3, 'M', 1, '05', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 3, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, '11:00:00', '13:00:00', 7),
('I', 242, 3, 'M', 1, '07', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 7),
('I', 242, 3, 'M', 1, '08', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 7),
('I', 242, 3, 'M', 1, '09', 40, '13:00:00', '15:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '13:00:00', '15:00:00', 7),
('I', 242, 3, 'M', 1, '10', 40, NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, 7);

-- Semestre 3 - Ingeniería Industrial - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 3, 'M', 2, '01', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 7),
('I', 242, 3, 'M', 2, '02', 40, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 3, 'M', 2, '03', 40, NULL, NULL, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', 7),
('I', 242, 3, 'M', 2, '04', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 7),
('I', 242, 3, 'M', 2, '05', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 3, 'M', 2, '06', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '12:00:00', '14:00:00', 7),
('I', 242, 3, 'M', 2, '07', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 7),
('I', 242, 3, 'M', 2, '08', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 7),
('I', 242, 3, 'M', 2, '09', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', 7),
('I', 242, 3, 'M', 2, '10', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 7);

-- Semestre 3 - Ingeniería Industrial - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 3, 'V', 1, '01', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 7),
('I', 242, 3, 'V', 1, '02', 40, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 3, 'V', 1, '03', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', 7),
('I', 242, 3, 'V', 1, '04', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 7),
('I', 242, 3, 'V', 1, '05', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 3, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, '18:00:00', '20:00:00', 7),
('I', 242, 3, 'V', 1, '07', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 7),
('I', 242, 3, 'V', 1, '08', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 7),
('I', 242, 3, 'V', 1, '09', 40, '20:00:00', '22:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '20:00:00', '22:00:00', 7),
('I', 242, 3, 'V', 1, '10', 40, NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, 7);

-- Semestre 3 - Ingeniería Industrial - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 3, 'V', 2, '01', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 7),
('I', 242, 3, 'V', 2, '02', 40, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 3, 'V', 2, '03', 40, NULL, NULL, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', 7),
('I', 242, 3, 'V', 2, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 7),
('I', 242, 3, 'V', 2, '05', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 3, 'V', 2, '06', 40, NULL, NULL, NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, '19:00:00', '21:00:00', 7),
('I', 242, 3, 'V', 2, '07', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 7),
('I', 242, 3, 'V', 2, '08', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 7),
('I', 242, 3, 'V', 2, '09', 40, '21:00:00', '23:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '21:00:00', '23:00:00', 7),
('I', 242, 3, 'V', 2, '10', 40, NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, 7);

-- Semestre 4 - Ingeniería Industrial - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 4, 'M', 1, '01', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 7),
('I', 242, 4, 'M', 1, '02', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 7),
('I', 242, 4, 'M', 1, '03', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 7),
('I', 242, 4, 'M', 1, '04', 40, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 4, 'M', 1, '05', 40, NULL, NULL, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', 7),
('I', 242, 4, 'M', 1, '06', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 7),
('I', 242, 4, 'M', 1, '07', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 4, 'M', 1, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, '13:00:00', '15:00:00', '11:00:00', '13:00:00', 7),
('I', 242, 4, 'M', 1, '09', 40, NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, 7);

-- Semestre 4 - Ingeniería Industrial - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 4, 'M', 2, '01', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 7),
('I', 242, 4, 'M', 2, '02', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 7),
('I', 242, 4, 'M', 2, '03', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 7),
('I', 242, 4, 'M', 2, '04', 40, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 4, 'M', 2, '05', 40, NULL, NULL, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', 7),
('I', 242, 4, 'M', 2, '06', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 7),
('I', 242, 4, 'M', 2, '07', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 4, 'M', 2, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', '12:00:00', '14:00:00', 7),
('I', 242, 4, 'M', 2, '09', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 7);

-- Semestre 4 - Ingeniería Industrial - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 4, 'V', 1, '01', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 7),
('I', 242, 4, 'V', 1, '02', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 7),
('I', 242, 4, 'V', 1, '03', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 7),
('I', 242, 4, 'V', 1, '04', 40, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 4, 'V', 1, '05', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', 7),
('I', 242, 4, 'V', 1, '06', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 7),
('I', 242, 4, 'V', 1, '07', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 4, 'V', 1, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, '20:00:00', '22:00:00', '18:00:00', '20:00:00', 7),
('I', 242, 4, 'V', 1, '09', 40, NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, 7);

-- Semestre 4 - Ingeniería Industrial - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 4, 'V', 2, '01', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 7),
('I', 242, 4, 'V', 2, '02', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 7),
('I', 242, 4, 'V', 2, '03', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 7),
-- Semestre 4 - Ingeniería Industrial - Vespertino - Grupo 2 (Continuación)
('I', 242, 4, 'V', 2, '04', 40, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 4, 'V', 2, '05', 40, NULL, NULL, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', 7),
('I', 242, 4, 'V', 2, '06', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 7),
('I', 242, 4, 'V', 2, '07', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 4, 'V', 2, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, '21:00:00', '23:00:00', '19:00:00', '21:00:00', 7),
('I', 242, 4, 'V', 2, '09', 40, NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, 7);

-- Semestre 5 - Ingeniería Industrial - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 5, 'M', 1, '01', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 7),
('I', 242, 5, 'M', 1, '02', 40, NULL, NULL, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', 7),
('I', 242, 5, 'M', 1, '03', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 7),
('I', 242, 5, 'M', 1, '04', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 7),
('I', 242, 5, 'M', 1, '05', 40, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '11:00:00', '13:00:00', 7),
('I', 242, 5, 'M', 1, '06', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 7),
('I', 242, 5, 'M', 1, '07', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 5, 'M', 1, '08', 40, NULL, NULL, NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, '13:00:00', '15:00:00', 7),
('I', 242, 5, 'M', 1, '09', 40, NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, 7),
('I', 242, 5, 'M', 1, '10', 40, '13:00:00', '15:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '15:00:00', '17:00:00', 7);

-- Semestre 5 - Ingeniería Industrial - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 5, 'M', 2, '01', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 7),
('I', 242, 5, 'M', 2, '02', 40, NULL, NULL, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', 7),
('I', 242, 5, 'M', 2, '03', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 7),
('I', 242, 5, 'M', 2, '04', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 7),
('I', 242, 5, 'M', 2, '05', 40, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '12:00:00', '14:00:00', 7),
('I', 242, 5, 'M', 2, '06', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 7),
('I', 242, 5, 'M', 2, '07', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 5, 'M', 2, '08', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', 7),
('I', 242, 5, 'M', 2, '09', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 7),
('I', 242, 5, 'M', 2, '10', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 7);

-- Semestre 5 - Ingeniería Industrial - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 5, 'V', 1, '01', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 7),
('I', 242, 5, 'V', 1, '02', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', 7),
('I', 242, 5, 'V', 1, '03', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 7),
('I', 242, 5, 'V', 1, '04', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 7),
('I', 242, 5, 'V', 1, '05', 40, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '18:00:00', '20:00:00', 7),
('I', 242, 5, 'V', 1, '06', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 7),
('I', 242, 5, 'V', 1, '07', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 5, 'V', 1, '08', 40, NULL, NULL, NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, '20:00:00', '22:00:00', 7),
('I', 242, 5, 'V', 1, '09', 40, NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, 7),
('I', 242, 5, 'V', 1, '10', 40, '20:00:00', '22:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '22:00:00', '24:00:00', 7);

-- Semestre 5 - Ingeniería Industrial - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('I', 242, 5, 'V', 2, '01', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 7),
('I', 242, 5, 'V', 2, '02', 40, NULL, NULL, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', 7),
('I', 242, 5, 'V', 2, '03', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 7),
('I', 242, 5, 'V', 2, '04', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 7),
('I', 242, 5, 'V', 2, '05', 40, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '19:00:00', '21:00:00', 7),
('I', 242, 5, 'V', 2, '06', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 7),
('I', 242, 5, 'V', 2, '07', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 7),
('I', 242, 5, 'V', 2, '08', 40, NULL, NULL, NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, '21:00:00', '23:00:00', 7),
('I', 242, 5, 'V', 2, '09', 40, NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, 7),
('I', 242, 5, 'V', 2, '10', 40, '21:00:00', '23:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '23:00:00', '24:00:00', 7);

-- Semestre 1 - Ingeniería en Transporte - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 1, 'M', 1, '01', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 5), -- LUNES Y VIERNES
('T', 242, 1, 'M', 1, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 1, 'M', 1, '03', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 1, 'M', 1, '04', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 1, 'M', 1, '05', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 1, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', 5), -- MIERCOLES Y VIERNES
('T', 242, 1, 'M', 1, '07', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 5); -- MARTES Y JUEVES

-- Semestre 1 - Ingeniería en Transporte - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 1, 'M', 2, '01', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 5),
('T', 242, 1, 'M', 2, '02', 40, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 1, 'M', 2, '03', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 5),
('T', 242, 1, 'M', 2, '04', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 1, 'M', 2, '05', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 5),
('T', 242, 1, 'M', 2, '06', 40, NULL, NULL, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', 5),
('T', 242, 1, 'M', 2, '07', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 5);

-- Semestre 1 - Ingeniería en Transporte - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 1, 'V', 1, '01', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 5),
('T', 242, 1, 'V', 1, '02', 40, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 1, 'V', 1, '03', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 5),
('T', 242, 1, 'V', 1, '04', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 1, 'V', 1, '05', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 5),
('T', 242, 1, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', 5),
('T', 242, 1, 'V', 1, '07', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 5);

-- Semestre 1 - Ingeniería en Transporte - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 1, 'V', 2, '01', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 5),
('T', 242, 1, 'V', 2, '02', 40, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 1, 'V', 2, '03', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 5),
('T', 242, 1, 'V', 2, '04', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 1, 'V', 2, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 5),
('T', 242, 1, 'V', 2, '06', 40, NULL, NULL, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', 5),
('T', 242, 1, 'V', 2, '07', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 5);

-- Semestre 2 - Ingeniería en Transporte - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 2, 'M', 1, '01', 40, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 2, 'M', 1, '02', 40, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '07:00:00', '09:00:00', 5), -- MIERCOLES Y VIERNES
('T', 242, 2, 'M', 1, '03', 40, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 5), -- LUNES Y VIERNES
('T', 242, 2, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 2, 'M', 1, '05', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 2, 'M', 1, '06', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 2, 'M', 1, '07', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 5); -- MARTES Y JUEVES

-- Semestre 2 - Ingeniería en Transporte - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 2, 'M', 2, '01', 40, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 2, 'M', 2, '02', 40, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '08:00:00', '10:00:00', 5),
('T', 242, 2, 'M', 2, '03', 40, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 5),
('T', 242, 2, 'M', 2, '04', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 5),
('T', 242, 2, 'M', 2, '05', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 2, 'M', 2, '06', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 5),
('T', 242, 2, 'M', 2, '07', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 5);

-- Semestre 2 - Ingeniería en Transporte - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 2, 'V', 1, '01', 40, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 2, 'V', 1, '02', 40, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '14:00:00', '16:00:00', 5),
('T', 242, 2, 'V', 1, '03', 40, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 5),
('T', 242, 2, 'V', 1, '04', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 5),
('T', 242, 2, 'V', 1, '05', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 2, 'V', 1, '06', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 5),
('T', 242, 2, 'V', 1, '07', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 5);

-- Semestre 2 - Ingeniería en Transporte - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 2, 'V', 2, '01', 40, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 2, 'V', 2, '02', 40, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', 5),
('T', 242, 2, 'V', 2, '03', 40, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 5),
('T', 242, 2, 'V', 2, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 5),
('T', 242, 2, 'V', 2, '05', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 2, 'V', 2, '06', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 5),
('T', 242, 2, 'V', 2, '07', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 5);

-- Semestre 3 - Ingeniería en Transporte - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 3, 'M', 1, '01', 40, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 3, 'M', 1, '02', 40, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '07:00:00', '09:00:00', 5), -- MIERCOLES Y VIERNES
('T', 242, 3, 'M', 1, '03', 40, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 5), -- LUNES Y VIERNES
('T', 242, 3, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 3, 'M', 1, '05', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 3, 'M', 1, '06', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 3, 'M', 1, '07', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 3, 'M', 1, '08', 40, NULL, NULL, NULL, NULL, '13:00:00', '15:00:00', NULL, NULL, '11:00:00', '13:00:00', 5); -- MIERCOLES Y VIERNES

-- Semestre 3 - Ingeniería en Transporte - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 3, 'M', 2, '01', 40, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 3, 'M', 2, '02', 40, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '08:00:00', '10:00:00', 5),
('T', 242, 3, 'M', 2, '03', 40, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 5),
('T', 242, 3, 'M', 2, '04', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 5),
('T', 242, 3, 'M', 2, '05', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 5),
('T', 242, 3, 'M', 2, '06', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 3, 'M', 2, '07', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 5),
('T', 242, 3, 'M', 2, '08', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '12:00:00', '14:00:00', 5);

-- Semestre 3 - Ingeniería en Transporte - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 3, 'V', 1, '01', 40, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 3, 'V', 1, '02', 40, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '14:00:00', '16:00:00', 5),
('T', 242, 3, 'V', 1, '03', 40, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 5),
('T', 242, 3, 'V', 1, '04', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 5),
('T', 242, 3, 'V', 1, '05', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 5),
('T', 242, 3, 'V', 1, '06', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 3, 'V', 1, '07', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 5),
('T', 242, 3, 'V', 1, '08', 40, NULL, NULL, NULL, NULL, '20:00:00', '22:00:00', NULL, NULL, '18:00:00', '20:00:00', 5);

-- Semestre 3 - Ingeniería en Transporte - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 3, 'V', 2, '01', 40, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 3, 'V', 2, '02', 40, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', 5),
('T', 242, 3, 'V', 2, '03', 40, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 5),
('T', 242, 3, 'V', 2, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 5),
('T', 242, 3, 'V', 2, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 5),
('T', 242, 3, 'V', 2, '06', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 3, 'V', 2, '07', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 5),
('T', 242, 3, 'V', 2, '08', 40, NULL, NULL, NULL, NULL, '21:00:00', '23:00:00', NULL, NULL, '19:00:00', '21:00:00', 5);

-- Semestre 4 - Ingeniería en Transporte - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 4, 'M', 1, '01', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 4, 'M', 1, '02', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 5), -- LUNES Y VIERNES
('T', 242, 4, 'M', 1, '03', 40, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 4, 'M', 1, '04', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 4, 'M', 1, '05', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 4, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', 5), -- MIERCOLES Y VIERNES
('T', 242, 4, 'M', 1, '07', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 5); -- MARTES Y JUEVES

-- Semestre 4 - Ingeniería en Transporte - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 4, 'M', 2, '01', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 5),
('T', 242, 4, 'M', 2, '02', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 5),
('T', 242, 4, 'M', 2, '03', 40, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 4, 'M', 2, '04', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 5),
('T', 242, 4, 'M', 2, '05', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 4, 'M', 2, '06', 40, NULL, NULL, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', 5),
('T', 242, 4, 'M', 2, '07', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 5);

-- Semestre 4 - Ingeniería en Transporte - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 4, 'V', 1, '01', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 5),
('T', 242, 4, 'V', 1, '02', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 5),
('T', 242, 4, 'V', 1, '03', 40, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 4, 'V', 1, '04', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 5),
('T', 242, 4, 'V', 1, '05', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 4, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', 5),
('T', 242, 4, 'V', 1, '07', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 5);

-- Semestre 4 - Ingeniería en Transporte - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 4, 'V', 2, '01', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 5),
('T', 242, 4, 'V', 2, '02', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 5),
('T', 242, 4, 'V', 2, '03', 40, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 4, 'V', 2, '04', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 5),
('T', 242, 4, 'V', 2, '05', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 4, 'V', 2, '06', 40, NULL, NULL, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', 5),
('T', 242, 4, 'V', 2, '07', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 5);

-- Semestre 5 - Ingeniería en Transporte - Matutino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 5, 'M', 1, '01', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 5), -- LUNES Y VIERNES
('T', 242, 5, 'M', 1, '02', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 5, 'M', 1, '03', 40, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 5, 'M', 1, '04', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 5, 'M', 1, '05', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 5), -- MARTES Y JUEVES
('T', 242, 5, 'M', 1, '06', 40, '11:00:00', '13:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, NULL, NULL, 5), -- LUNES Y MIERCOLES
('T', 242, 5, 'M', 1, '07', 40, NULL, NULL, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '07:00:00', '09:00:00', 5); -- MIERCOLES Y VIERNES

-- Semestre 5 - Ingeniería en Transporte - Matutino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 5, 'M', 2, '01', 40, '08:00:00', '10:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '10:00:00', '12:00:00', 5),
('T', 242, 5, 'M', 2, '02', 40, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, 5),
('T', 242, 5, 'M', 2, '03', 40, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 5, 'M', 2, '04', 40, NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, '10:00:00', '12:00:00', NULL, NULL, 5),
('T', 242, 5, 'M', 2, '05', 40, NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, 5),
('T', 242, 5, 'M', 2, '06', 40, '12:00:00', '14:00:00', NULL, NULL, '12:00:00', '14:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 5, 'M', 2, '07', 40, NULL, NULL, NULL, NULL, '08:00:00', '10:00:00', NULL, NULL, '08:00:00', '10:00:00', 5);

-- Semestre 5 - Ingeniería en Transporte - Vespertino - Grupo 1
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 5, 'V', 1, '01', 40, '14:00:00', '16:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '16:00:00', '18:00:00', 5),
('T', 242, 5, 'V', 1, '02', 40, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, 5),
('T', 242, 5, 'V', 1, '03', 40, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 5, 'V', 1, '04', 40, NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, '16:00:00', '18:00:00', NULL, NULL, 5),
('T', 242, 5, 'V', 1, '05', 40, NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, 5),
('T', 242, 5, 'V', 1, '06', 40, '18:00:00', '20:00:00', NULL, NULL, '18:00:00', '20:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 5, 'V', 1, '07', 40, NULL, NULL, NULL, NULL, '14:00:00', '16:00:00', NULL, NULL, '14:00:00', '16:00:00', 5);

-- Semestre 5 - Ingeniería en Transporte - Vespertino - Grupo 2
INSERT INTO Grupo_Horario (abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan) VALUES
('T', 242, 5, 'V', 2, '01', 40, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '19:00:00', 5),
('T', 242, 5, 'V', 2, '02', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 5),
('T', 242, 5, 'V', 2, '03', 40, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 5, 'V', 2, '04', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 5),
('T', 242, 5, 'V', 2, '05', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 5),
('T', 242, 5, 'V', 2, '06', 40, '19:00:00', '21:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, NULL, NULL, 5),
('T', 242, 5, 'V', 2, '07', 40, NULL, NULL, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '15:00:00', '17:00:00', 5);

INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 221, 1, 'M', 1, '01', 40, '11:00:00', '13:00:00', NULL, NULL, '7:00:00', '9:00:00', NULL, NULL, NULL, NULL, 3),
('N', 221, 1, 'M', 1, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '9:00:00', '11:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 221, 1, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 3),
('N', 221, 1, 'M', 1, '05', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 3),
('N', 221, 1, 'M', 1, '03', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 221, 1, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', 3),-- Miercoles y Viernes
('N', 221, 1, 'M', 1, '07', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 3); -- LUNES Y VIERNES

INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 222, 1, 'M', 1, '01', 40, '11:00:00', '13:00:00', NULL, NULL, '7:00:00', '9:00:00', NULL, NULL, NULL, NULL, 3),
('N', 222, 1, 'M', 1, '02', 40, '09:00:00', '11:00:00', NULL, NULL, '9:00:00', '11:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 222, 1, 'M', 1, '04', 40, NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, 3),
('N', 222, 1, 'M', 1, '05', 40, NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, '09:00:00', '11:00:00', NULL, NULL, 3),
('N', 222, 1, 'M', 1, '03', 40, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 222, 1, 'M', 1, '06', 40, NULL, NULL, NULL, NULL, '11:00:00', '13:00:00', NULL, NULL, '07:00:00', '09:00:00', 3),-- Miercoles y Viernes
('N', 222, 1, 'M', 1, '07', 40, '07:00:00', '09:00:00', NULL, NULL, NULL, NULL, NULL, NULL, '09:00:00', '11:00:00', 3); -- LUNES Y VIERNES

INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 222, 2, 'V', 1, '01', 40, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 3),
('N', 222, 2, 'V', 1, '02', 40, '19:00:00', '21:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 222, 2, 'V', 1, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 3),
('N', 222, 2, 'V', 1, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 3),
('N', 222, 2, 'V', 1, '03', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 222, 2, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', 3),-- Miercoles y Viernes
('N', 222, 2, 'V', 1, '07', 40, '14:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3), -- LUNES
('N', 222, 2, 'V', 1, '08', 40, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '17:00:00', '20:00:00', 3); -- VIERNES

INSERT INTO Grupo_Horario 
(abr_carr, id_periodo, semestre, turno, no_grupo, no_materia, cupo, lun_i, lun_f, mar_i, mar_f, mie_i, mie_f, jue_i, jue_f, vie_i, vie_f, id_plan)
VALUES
('N', 231, 3, 'V', 1, '01', 40, '17:00:00', '19:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, NULL, NULL, 3),
('N', 231, 3, 'V', 1, '02', 40, '19:00:00', '21:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, NULL, NULL, 3), -- lUNES Y MIERCOLES
('N', 231, 3, 'V', 1, '04', 40, NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, 3),
('N', 231, 3, 'V', 1, '05', 40, NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, '17:00:00', '19:00:00', NULL, NULL, 3),
('N', 231, 3, 'V', 1, '03', 40, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', NULL, NULL, 3),-- MARTES Y JUEVES
('N', 231, 3, 'V', 1, '06', 40, NULL, NULL, NULL, NULL, '19:00:00', '21:00:00', NULL, NULL, '15:00:00', '17:00:00', 3),-- Miercoles y Viernes
('N', 231, 3, 'V', 1, '07', 40, '14:00:00', '17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3); -- LUNES

-- ============================================================================
-- (9) Docente_Horario
-- ============================================================================
-- Docente_Horario para Semestre 1 Matutino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('PGAJ850101A45', 1, 'N', 'M', 1, 242, '01', 3),
('MED950303J45', 1, 'N', 'M', 1, 242, '02', 3),
('GVSM900606F90', 1, 'N', 'M', 1, 242, '04', 3),
('FRLJ890505E89', 1, 'N', 'M', 1, 242, '05', 3),
('SHCJ870303C67', 1, 'N', 'M', 1, 242, '03', 3),
('DIR980606M78', 1, 'N', 'M', 1, 242, '06', 3),
('LMMR860202B56', 1, 'N', 'M', 1, 242, '07', 3);

-- Docente_Horario para Semestre 1 Vespertino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('PGAJ850101A45', 1, 'N', 'V', 1, 242, '01', 3), 
('MED950303J45', 1, 'N', 'V', 1, 242, '02', 3),
('GVSM900606F90', 1, 'N', 'V', 1, 242, '04', 3),
('FRLJ890505E89', 1, 'N', 'V', 1, 242, '05', 3),
('SHCJ870303C67', 1, 'N', 'V', 1, 242, '03', 3),
('DIR980606M78', 1, 'N', 'V', 1, 242, '06', 3),
('LMMR860202B56', 1, 'N', 'V', 1, 242, '07', 3);

-- Docente_Horario para Semestre 2 Matutino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('RGMG911023A12', 2, 'N', 'M', 1, 242, '01', 3),
('LOMA990517I90', 2, 'N', 'M', 1, 242, '02', 3),
('GVSM900606F90', 2, 'N', 'M', 1, 242, '04', 3),
('MMOR941212D45', 2, 'N', 'M', 1, 242, '05', 3),
('LOMA990517I90', 2, 'N', 'M', 1, 242, '03', 3), 
('DIR980606M78', 2, 'N', 'M', 1, 242, '06', 3),
('LMMR860202B56', 2, 'N', 'M', 1, 242, '07', 3),
('LMMR860202B56', 2, 'N', 'M', 1, 242, '08', 3);

-- Docente_Horario para Semestre 2 Vespertino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('PGAJ850101A45', 2, 'N', 'V', 1, 242, '01', 3),
('MED950303J45', 2, 'N', 'V', 1, 242, '02', 3),
('GVSM900606F90', 2, 'N', 'V', 1, 242, '04', 3),
('FRLJ890505E89', 2, 'N', 'V', 1, 242, '05', 3),
('SHCJ870303C67', 2, 'N', 'V', 1, 242, '03', 3),
('DIR980606M78', 2, 'N', 'V', 1, 242, '06', 3),
('LMMR860202B56', 2, 'N', 'V', 1, 242, '07', 3),
('ANLM870619A78', 2, 'N', 'V', 1, 242, '08', 3);

-- Docente_Horario para Semestre 3 Matutino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('PGAJ850101A45', 3, 'N', 'M', 1, 242, '02', 3), 
('PGG960404K56', 3, 'N', 'M', 1, 242, '01', 3),
('ANLM870619A78', 3, 'N', 'M', 1, 242, '04', 3),
('MMOR941212D45', 3, 'N', 'M', 1, 242, '05', 3),
('PGG960404K56', 3, 'N', 'M', 1, 242, '03', 3),
('DIR980606M78', 3, 'N', 'M', 1, 242, '06', 3),
('LMMR860202B56', 3, 'N', 'M', 1, 242, '07', 3);

-- Docente_Horario para Semestre 3 Vespertino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('SAVK880720B89', 3, 'N', 'V', 1, 242, '01', 3),
('SHCJ870303C67', 3, 'N', 'V', 1, 242, '02', 3),
('GVSM900606F90', 3, 'N', 'V', 1, 242, '04', 3),
('FRLJ890505E89', 3, 'N', 'V', 1, 242, '05', 3),
('SHCJ870303C67', 3, 'N', 'V', 1, 242, '03', 3), 
('DIR980606M78', 3, 'N', 'V', 1, 242, '06', 3),
('LMMR860202B56', 3, 'N', 'V', 1, 242, '07', 3);

-- Docente_Horario para Semestre 4 Matutino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('SAVK880720B89', 4, 'N', 'M', 1, 242, '02', 3), 
('RUCR960214F67', 4, 'N', 'M', 1, 242, '01', 3),
('GVSM900606F90', 4, 'N', 'M', 1, 242, '04', 3),
('FRLJ890505E89', 4, 'N', 'M', 1, 242, '05', 3),
('RUCR960214F67', 4, 'N', 'M', 1, 242, '03', 3), 
('DIR980606M78', 4, 'N', 'M', 1, 242, '06', 3),
('LMMR860202B56', 4, 'N', 'M', 1, 242, '07', 3);

-- Docente_Horario para Semestre 4 Vespertino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('PGAJ850101A45', 4, 'N', 'V', 1, 242, '01', 3),
('MMOR941212D45', 4, 'N', 'V', 1, 242, '02', 3),
('GVSM900606F90', 4, 'N', 'V', 1, 242, '04', 3),
('FRLJ890505E89', 4, 'N', 'V', 1, 242, '05', 3),
('MMOR941212D45', 4, 'N', 'V', 1, 242, '03', 3), 
('RANC880404D78', 4, 'N', 'V', 1, 242, '06', 3),
('MMOR941212D45', 4, 'N', 'V', 1, 242, '07', 3);

-- Docente_Horario para Semestre 5 Matutino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('SAVK880720B89', 5, 'N', 'M', 1, 242, '02', 3), 
('RUCR960214F67', 5, 'N', 'M', 1, 242, '01', 3),
('GVSM900606F90', 5, 'N', 'M', 1, 242, '04', 3),
('FRLJ890505E89', 5, 'N', 'M', 1, 242, '05', 3),
('RUCR960214F67', 5, 'N', 'M', 1, 242, '03', 3), 
('DIR980606M78', 5, 'N', 'M', 1, 242, '06', 3),
('LMMR860202B56', 5, 'N', 'M', 1, 242, '07', 3),
('RIAF900922D01', 5, 'N', 'M', 7, 242, '08', 3),
('DIR980606M78', 5, 'N', 'M', 8, 242, '09', 3),
('ANLM870619A78', 5, 'N', 'M', 9, 242, '10', 3);

-- Docente_Horario para Semestre 5 Vespertino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES 
('PGAJ850101A45', 5, 'N', 'V', 1, 242, '01', 3),
('MMOR941212D45', 5, 'N', 'V', 1, 242, '02', 3),
('GVSM900606F90', 5, 'N', 'V', 1, 242, '04', 3),
('FRLJ890505E89', 5, 'N', 'V', 1, 242, '05', 3),
('MMOR941212D45', 5, 'N', 'V', 1, 242, '03', 3),
('RANC880404D78', 5, 'N', 'V', 1, 242, '06', 3),
('MMOR941212D45', 5, 'N', 'V', 1, 242, '07', 3),
('GGLP021010Q12', 5, 'N', 'V', 7, 242, '08', 3),
('FLDO950113E56', 5, 'N', 'V', 8, 242, '09', 3),
('FFDP050113T45', 5, 'N', 'V', 9, 242, '10', 3);

-- Docentes Ingenieria en transporte
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('VIDF850310U23', 1, 'T', 'M', 1, 242, '01', 5),
('LORC860421V34', 1, 'T', 'M', 1, 242, '02', 5),
('CHTM870502W45', 1, 'T', 'M', 1, 242, '03', 5),
('FUSE880613X56', 1, 'T', 'M', 1, 242, '04', 5),
('VIDF850310U23', 1, 'T', 'M', 1, 242, '05', 5),
('OAPE890724M67', 1, 'T', 'M', 1, 242, '06', 5), -- OCAP890724Y67 no existe, se asume un error de tipeo y se usa OAPE890724M67 (mismo prefijo)
('FUSE880613X56', 1, 'T', 'M', 1, 242, '07', 5),
('VIDF850310U23', 1, 'T', 'M', 2, 242, '01', 5),
('LORC860421V34', 1, 'T', 'M', 2, 242, '02', 5),
('CHTM870502W45', 1, 'T', 'M', 2, 242, '03', 5),
('FUSE880613X56', 1, 'T', 'M', 2, 242, '04', 5),
('VIDF850310U23', 1, 'T', 'M', 2, 242, '05', 5),
('OAPE890724M67', 1, 'T', 'M', 2, 242, '06', 5),
('FUSE880613X56', 1, 'T', 'M', 2, 242, '07', 5);

INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('VADJ900805Z78', 1, 'T', 'V', 1, 242, '01', 5),
('ROEG910916A89', 1, 'T', 'V', 1, 242, '02', 5),
('MEAR931108C01', 1, 'T', 'V', 1, 242, '04', 5),
('ROEG910916A89', 1, 'T', 'V', 1, 242, '05', 5),
('TOSA850310E23', 1, 'T', 'V', 1, 242, '06', 5),
('ROMI860421F34', 1, 'T', 'V', 1, 242, '07', 5),
('VADJ900805Z78', 1, 'T', 'V', 2, 242, '01', 5),
('ROEG910916A89', 1, 'T', 'V', 2, 242, '02', 5),
('MEAR931108C01', 1, 'T', 'V', 2, 242, '04', 5),
('ROEG910916A89', 1, 'T', 'V', 2, 242, '05', 5),
('TOSA850310E23', 1, 'T', 'V', 2, 242, '06', 5),
('ROMI860421F34', 1, 'T', 'V', 2, 242, '07', 5);

INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('MARE900805J78', 2, 'T', 'M', 1, 242, '01', 5),
('LOJF910916K89', 2, 'T', 'M', 1, 242, '02', 5),
('HECR921027L90', 2, 'T', 'M', 1, 242, '03', 5),
('GAFD931108M01', 2, 'T', 'M', 1, 242, '04', 5),
('LOJF910916K89', 2, 'T', 'M', 1, 242, '05', 5),
('RASA941219N12', 2, 'T', 'M', 1, 242, '06', 5),
('GAFD931108M01', 2, 'T', 'M', 1, 242, '07', 5),
('MARE900805J78', 2, 'T', 'M', 2, 242, '01', 5),
('LOJF910916K89', 2, 'T', 'M', 2, 242, '02', 5),
('HECR921027L90', 2, 'T', 'M', 2, 242, '03', 5),
('GAFD931108M01', 2, 'T', 'M', 2, 242, '04', 5),
('LOJF910916K89', 2, 'T', 'M', 2, 242, '05', 5),
('RASA941219N12', 2, 'T', 'M', 2, 242, '06', 5),
('GAFD931108M01', 2, 'T', 'M', 2, 242, '07', 5);

INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('MOLV850310O23', 2, 'T', 'V', 1, 242, '01', 5),
('FUDG900805T78', 2, 'T', 'V', 1, 242, '02', 5),
('CRSM860421P34', 2, 'T', 'V', 1, 242, '03', 5),
('TOVH870502Q45', 2, 'T', 'V', 1, 242, '04', 5),
('FUDG900805T78', 2, 'T', 'V', 1, 242, '05', 5),
('LOGJ890724S67', 2, 'T', 'V', 1, 242, '06', 5),
('TOVH870502Q45', 2, 'T', 'V', 1, 242, '07', 5),
('MOLV850310O23', 2, 'T', 'V', 2, 242, '01', 5),
('FUDG900805T78', 2, 'T', 'V', 2, 242, '02', 5),
('CRSM860421P34', 2, 'T', 'V', 2, 242, '03', 5),
('TOVH870502Q45', 2, 'T', 'V', 2, 242, '04', 5),
('FUDG900805T78', 2, 'T', 'V', 2, 242, '05', 5),
('LOGJ890724S67', 2, 'T', 'V', 2, 242, '06', 5),
('TOVH870502Q45', 2, 'T', 'V', 2, 242, '07', 5);

INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('SORG900805D78', 3, 'T', 'M', 1, 242, '01', 5),
('MECR910916E89', 3, 'T', 'M', 1, 242, '02', 5),
('FULT921027F90', 3, 'T', 'M', 1, 242, '03', 5),
('VAGG931108G01', 3, 'T', 'M', 1, 242, '04', 5),
('MECR910916E89', 3, 'T', 'M', 1, 242, '05', 5),
('LOHS941219H12', 3, 'T', 'M', 1, 242, '06', 5),
('VAGG931108G01', 3, 'T', 'M', 1, 242, '07', 5),
('FULT921027F90', 3, 'T', 'M', 1, 242, '08', 5),
('SORG900805D78', 3, 'T', 'M', 2, 242, '01', 5),
('MECR910916E89', 3, 'T', 'M', 2, 242, '02', 5),
('FULT921027F90', 3, 'T', 'M', 2, 242, '03', 5),
('VAGG931108G01', 3, 'T', 'M', 2, 242, '04', 5),
('MECR910916E89', 3, 'T', 'M', 2, 242, '05', 5),
('LOHS941219H12', 3, 'T', 'M', 2, 242, '06', 5),
('VAGG931108G01', 3, 'T', 'M', 2, 242, '07', 5),
('FULT921027F90', 3, 'T', 'M', 2, 242, '08', 5);

INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('RECA850310I23', 3, 'T', 'V', 1, 242, '01', 5),
('TOSB860421J34', 3, 'T', 'V', 1, 242, '02', 5),
('MEVC870502K45', 3, 'T', 'V', 1, 242, '03', 5),
('LAFD880613L56', 3, 'T', 'V', 1, 242, '04', 5),
('TOSB860421J34', 3, 'T', 'V', 1, 242, '05', 5),
('OAPE890724M67', 3, 'T', 'V', 1, 242, '06', 5),
('LAFD880613L56', 3, 'T', 'V', 1, 242, '07', 5),
('MEVC870502K45', 3, 'T', 'V', 1, 242, '08', 5),
('RECA850310I23', 3, 'T', 'V', 2, 242, '01', 5),
('TOSB860421J34', 3, 'T', 'V', 2, 242, '02', 5),
('MEVC870502K45', 3, 'T', 'V', 2, 242, '03', 5),
('LAFD880613L56', 3, 'T', 'V', 2, 242, '04', 5),
('TOSB860421J34', 3, 'T', 'V', 2, 242, '05', 5),
('OAPE890724M67', 3, 'T', 'V', 2, 242, '06', 5),
('LAFD880613L56', 3, 'T', 'V', 2, 242, '07', 5),
('MEVC870502K45', 3, 'T', 'V', 2, 242, '08', 5);

INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('ROC940202I34', 4, 'T', 'M', 1, 242, '01', 5),
('ROC940202I34', 4, 'T', 'M', 1, 242, '02', 5),
('MED950303J45', 4, 'T', 'M', 1, 242, '03', 5),
('JSH970505L67', 4, 'T', 'M', 1, 242, '04', 5),
('DIR980606M78', 4, 'T', 'M', 1, 242, '05', 5),
('JSH970505L67', 4, 'T', 'M', 1, 242, '06', 5),
('MMM990707N89', 4, 'T', 'M', 1, 242, '07', 5),
('ROC940202I34', 4, 'T', 'M', 2, 242, '01', 5),
('ROC940202I34', 4, 'T', 'M', 2, 242, '02', 5),
('MED950303J45', 4, 'T', 'M', 2, 242, '03', 5),
('JSH970505L67', 4, 'T', 'M', 2, 242, '04', 5),
('DIR980606M78', 4, 'T', 'M', 2, 242, '05', 5),
('JSH970505L67', 4, 'T', 'M', 2, 242, '06', 5),
('MMM990707N89', 4, 'T', 'M', 2, 242, '07', 5);

INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('GOFE910909A12', 4, 'T', 'V', 1, 242, '01', 5),
('GOFE910909A12', 4, 'T', 'V', 1, 242, '02', 5),
('JISR921010B23', 4, 'T', 'V', 1, 242, '03', 5),
('RUCR960214F67', 4, 'T', 'V', 1, 242, '04', 5),
('DIRF931111C34', 4, 'T', 'V', 1, 242, '05', 5),
('RUCR960214F67', 4, 'T', 'V', 1, 242, '06', 5),
('GULP970315G78', 4, 'T', 'V', 1, 242, '07', 5),
('GOFE910909A12', 4, 'T', 'V', 2, 242, '01', 5),
('GOFE910909A12', 4, 'T', 'V', 2, 242, '02', 5),
('JISR921010B23', 4, 'T', 'V', 2, 242, '03', 5),
('RUCR960214F67', 4, 'T', 'V', 2, 242, '04', 5),
('DIRF931111C34', 4, 'T', 'V', 2, 242, '05', 5),
('RUCR960214F67', 4, 'T', 'V', 2, 242, '06', 5),
('GULP970315G78', 4, 'T', 'V', 2, 242, '07', 5);

-- Ingeniería en Transporte - Semestre 5 - Matutino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('HEGA980416H89', 5, 'T', 'M', 1, 242, '01', 5),
('LOMA990517I90', 5, 'T', 'M', 1, 242, '02', 5),
('FLPE000618J01', 5, 'T', 'M', 1, 242, '03', 5),
('ANLM870619A78', 5, 'T', 'M', 1, 242, '04', 5),
('LOMA990517I90', 5, 'T', 'M', 1, 242, '05', 5),
('RIAF900922D01', 5, 'T', 'M', 1, 242, '06', 5),
('FLPE000618J01', 5, 'T', 'M', 1, 242, '07', 5),
('HEGA980416H89', 5, 'T', 'M', 2, 242, '01', 5),
('LOMA990517I90', 5, 'T', 'M', 2, 242, '02', 5),
('FLPE000618J01', 5, 'T', 'M', 2, 242, '03', 5),
('ANLM870619A78', 5, 'T', 'M', 2, 242, '04', 5),
('LOMA990517I90', 5, 'T', 'M', 2, 242, '05', 5),
('RIAF900922D01', 5, 'T', 'M', 2, 242, '06', 5),
('FLPE000618J01', 5, 'T', 'M', 2, 242, '07', 5);

-- Ingeniería en Transporte - Semestre 5 - Vespertino
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('LOHS921124B23', 5, 'T', 'V', 1, 242, '01', 5),
('SAMR931225C34', 5, 'T', 'V', 1, 242, '02', 5),
('GOVL940126D45', 5, 'T', 'V', 1, 242, '03', 5),
('TOJV950227E56', 5, 'T', 'V', 1, 242, '04', 5),
('SAMR931225C34', 5, 'T', 'V', 1, 242, '05', 5),
('RUES970429G78', 5, 'T', 'V', 1, 242, '06', 5),
('GOVL940126D45', 5, 'T', 'V', 1, 242, '07', 5),
('LOHS921124B23', 5, 'T', 'V', 2, 242, '01', 5),
('SAMR931225C34', 5, 'T', 'V', 2, 242, '02', 5),
('GOVL940126D45', 5, 'T', 'V', 2, 242, '03', 5),
('TOJV950227E56', 5, 'T', 'V', 2, 242, '04', 5),
('SAMR931225C34', 5, 'T', 'V', 2, 242, '05', 5),
('RUES970429G78', 5, 'T', 'V', 2, 242, '06', 5),
('GOVL940126D45', 5, 'T', 'V', 2, 242, '07', 5);

-- Semestre 1 - Ingeniería Industrial - Matutino - Grupo 1
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('VIDF850310U23', 1, 'I', 'M', 1, 242, '01', 7), -- Calculo diferencial
('LORC860421V34', 1, 'I', 'M', 1, 242, '02', 7), -- Cálculo vectorial
('CHTM870502W45', 1, 'I', 'M', 1, 242, '03', 7), -- Dibujo industrial asistido por computadora
('OICE950310K23', 1, 'I', 'M', 1, 242, '04', 7), -- Tecnologia informática
('FRLJ890505E89', 1, 'I', 'M', 1, 242, '05', 7), -- Fundamentos de administración
('ROC940202I34', 1, 'I', 'M', 1, 242, '06', 7), -- Metodología de la investigación
('DIR980606M78', 1, 'I', 'M', 1, 242, '07', 7); -- Responsabilidad social y ética

-- Semestre 1 - Ingeniería Industrial - Matutino - Grupo 2
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('VIDF850310U23', 1, 'I', 'M', 2, 242, '01', 7),
('LORC860421V34', 1, 'I', 'M', 2, 242, '02', 7),
('CHTM870502W45', 1, 'I', 'M', 2, 242, '03', 7),
('OICE950310K23', 1, 'I', 'M', 2, 242, '04', 7),
('FRLJ890505E89', 1, 'I', 'M', 2, 242, '05', 7),
('ROC940202I34', 1, 'I', 'M', 2, 242, '06', 7),
('DIR980606M78', 1, 'I', 'M', 2, 242, '07', 7);

-- Semestre 1 - Ingeniería Industrial - Vespertino - Grupo 1
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('FUSE880613X56', 1, 'I', 'V', 1, 242, '01', 7),
('OAPE890724M67', 1, 'I', 'V', 1, 242, '02', 7), --  Se asume un error de tipeo y se usa OAPE890724M67 (mismo prefijo)
('VADJ900805Z78', 1, 'I', 'V', 1, 242, '03', 7),
('PENV960421L34', 1, 'I', 'V', 1, 242, '04', 7),
('TOJV950227E56', 1, 'I', 'V', 1, 242, '05', 7),
('FTK000808O90', 1, 'I', 'V', 1, 242, '06', 7),
('GVSM900606F90', 1, 'I', 'V', 1, 242, '07', 7);

-- Semestre 1 - Ingeniería Industrial - Vespertino - Grupo 2
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('FUSE880613X56', 1, 'I', 'V', 2, 242, '01', 7),
('OAPE890724M67', 1, 'I', 'V', 2, 242, '02', 7), --  Se asume un error de tipeo y se usa OAPE890724M67 (mismo prefijo)
('VADJ900805Z78', 1, 'I', 'V', 2, 242, '03', 7),
('PENV960421L34', 1, 'I', 'V', 2, 242, '04', 7),
('TOJV950227E56', 1, 'I', 'V', 2, 242, '05', 7),
('FTK000808O90', 1, 'I', 'V', 2, 242, '06', 7),
('GVSM900606F90', 1, 'I', 'V', 2, 242, '07', 7);

-- Semestre 2 - Ingeniería Industrial - Matutino - Grupo 1
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('ROEG910916A89', 2, 'I', 'M', 1, 242, '01', 7), -- Mecánica clasica
('MEAR931108C01', 2, 'I', 'M', 1, 242, '03', 7), -- Cálculo integral
('GASS970502M45', 2, 'I', 'M', 1, 242, '04', 7),
('CORX941219J12', 2, 'I', 'M', 1, 242, '05', 7), -- Legislación industrial
('HEML980613N56', 2, 'I', 'M', 1, 242, '06', 7), -- Comunicación profesional
('LOMA990517I90', 2, 'I', 'M', 1, 242, '07', 7), -- Psicología en el trabajo
('SOHM941219D12', 2, 'I', 'M', 1, 242, '08', 7); -- Probabilidad

-- Semestre 2 - Ingeniería Industrial - Matutino - Grupo 2
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('ROEG910916A89', 2, 'I', 'M', 2, 242, '01', 7),
('MEAR931108C01', 2, 'I', 'M', 2, 242, '03', 7),
('GASS970502M45', 2, 'I', 'M', 2, 242, '04', 7),
('CORX941219J12', 2, 'I', 'M', 2, 242, '05', 7),
('HEML980613N56', 2, 'I', 'M', 2, 242, '06', 7),
('LOMA990517I90', 2, 'I', 'M', 2, 242, '07', 7),
('SOHM941219D12', 2, 'I', 'M', 2, 242, '08', 7);

-- Semestre 2 - Ingeniería Industrial - Vespertino - Grupo 1
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('TOSA850310E23', 2, 'I', 'V', 1, 242, '01', 7),
('ROMI860421F34', 2, 'I', 'V', 1, 242, '02', 7),
('HEML980613N56', 2, 'I', 'V', 1, 242, '04', 7),
('MARE900805J78', 2, 'I', 'V', 1, 242, '05', 7),
('CRSM860421P34', 2, 'I', 'V', 1, 242, '06', 7),
('LOMA990517I90', 2, 'I', 'V', 1, 242, '07', 7),
('VIDF850310U23', 2, 'I', 'V', 1, 242, '08', 7);

-- Semestre 2 - Ingeniería Industrial - Vespertino - Grupo 2
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('TOSA850310E23', 2, 'I', 'V', 2, 242, '01', 7),
('ROMI860421F34', 2, 'I', 'V', 2, 242, '02', 7),
('HEML980613N56', 2, 'I', 'V', 2, 242, '04', 7),
('MARE900805J78', 2, 'I', 'V', 2, 242, '05', 7),
('CRSM860421P34', 2, 'I', 'V', 2, 242, '06', 7),
('LOMA990517I90', 2, 'I', 'V', 2, 242, '07', 7),
('VIDF850310U23', 2, 'I', 'V', 2, 242, '08', 7);

-- Semestre 3 - Ingeniería Industrial - Matutino - Grupo 1
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('ROC940202I34', 3, 'I', 'M', 1, 242, '01', 7), -- Estadística
('MED950303J45', 3, 'I', 'M', 1, 242, '02', 7), -- Electromagnetismo
('FTK000808O90', 3, 'I', 'M', 1, 242, '03', 7), -- Laboratorio de electromagnetismo
('JSH970505L67', 3, 'I', 'M', 1, 242, '04', 7), -- Métodos matemáticos
('DIR980606M78', 3, 'I', 'M', 1, 242, '05', 7), -- Quimica aplicada
('MMM990707N89', 3, 'I', 'M', 1, 242, '06', 7), -- Laboratorio de química aplicada
('GOFE910909A12', 3, 'I', 'M', 1, 242, '07', 7), -- Economia
('JISR921010B23', 3, 'I', 'M', 1, 242, '08', 7), -- Mecánica de materiales
('RUCR960214F67', 3, 'I', 'M', 1, 242, '09', 7), -- Diseño y evaluación de estándares de trabajo
('DIRF931111C34', 3, 'I', 'M', 1, 242, '10', 7); -- Productividad y diseño del trabajo

-- Semestre 3 - Ingeniería Industrial - Matutino - Grupo 2
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('ROC940202I34', 3, 'I', 'M', 2, 242, '01', 7),
('MED950303J45', 3, 'I', 'M', 2, 242, '02', 7),
('FTK000808O90', 3, 'I', 'M', 2, 242, '03', 7),
('JSH970505L67', 3, 'I', 'M', 2, 242, '04', 7),
('DIR980606M78', 3, 'I', 'M', 2, 242, '05', 7),
('MMM990707N89', 3, 'I', 'M', 2, 242, '06', 7),
('GOFE910909A12', 3, 'I', 'M', 2, 242, '07', 7),
('JISR921010B23', 3, 'I', 'M', 2, 242, '08', 7),
('RUCR960214F67', 3, 'I', 'M', 2, 242, '09', 7),
('DIRF931111C34', 3, 'I', 'M', 2, 242, '10', 7);

-- Semestre 3 - Ingeniería Industrial - Vespertino - Grupo 1
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('GULP970315G78', 3, 'I', 'V', 1, 242, '01', 7),
('HEGA980416H89', 3, 'I', 'V', 1, 242, '02', 7),
('LOMA990517I90', 3, 'I', 'V', 1, 242, '03', 7),
('FLPE000618J01', 3, 'I', 'V', 1, 242, '04', 7),
('ANLM870619A78', 3, 'I', 'V', 1, 242, '05', 7),
('RIAF900922D01', 3, 'I', 'V', 1, 242, '06', 7),
('RGMG911023A12', 3, 'I', 'V', 1, 242, '07', 7),
('LOHS921124B23', 3, 'I', 'V', 1, 242, '08', 7),
('SAMR931225C34', 3, 'I', 'V', 1, 242, '09', 7),
('GOVL940126D45', 3, 'I', 'V', 1, 242, '10', 7);

-- Semestre 3 - Ingeniería Industrial - Vespertino - Grupo 2
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('GULP970315G78', 3, 'I', 'V', 2, 242, '01', 7),
('HEGA980416H89', 3, 'I', 'V', 2, 242, '02', 7),
('LOMA990517I90', 3, 'I', 'V', 2, 242, '03', 7),
('FLPE000618J01', 3, 'I', 'V', 2, 242, '04', 7),
('ANLM870619A78', 3, 'I', 'V', 2, 242, '05', 7),
('RIAF900922D01', 3, 'I', 'V', 2, 242, '06', 7),
('RGMG911023A12', 3, 'I', 'V', 2, 242, '07', 7),
('LOHS921124B23', 3, 'I', 'V', 2, 242, '08', 7),
('SAMR931225C34', 3, 'I', 'V', 2, 242, '09', 7),
('GOVL940126D45', 3, 'I', 'V', 2, 242, '10', 7);

-- Semestre 4 - Ingeniería Industrial - Matutino - Grupo 1
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('TOJV950227E56', 4, 'I', 'M', 1, 242, '01', 7), -- Normalización y metrología dimensional
('RGMG911023A12', 4, 'I', 'M', 1, 242, '02', 7), -- Álgebra lineal
('FLPE000618J01', 4, 'I', 'M', 1, 242, '03', 7), -- Dinámica de mecanismos
('ANLM870619A78', 4, 'I', 'M', 1, 242, '04', 7), -- Química industrial
('RIAF900922D01', 4, 'I', 'M', 1, 242, '05', 7), -- Laboratorio de química industrial
('LOHS921124B23', 4, 'I', 'M', 1, 242, '06', 7), -- Electricidad y electrónica
('GOVL940126D45', 4, 'I', 'M', 1, 242, '07', 7), -- Tecnología de materiales
('RUES970429G78', 4, 'I', 'M', 1, 242, '08', 7), -- Sistemas neumáticos hidráulicos
('DIAN980530H89', 4, 'I', 'M', 1, 242, '09', 7); -- Contabilidad y costos

-- Semestre 4 - Ingeniería Industrial - Matutino - Grupo 2
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('TOJV950227E56', 4, 'I', 'M', 2, 242, '01', 7),
('RGMG911023A12', 4, 'I', 'M', 2, 242, '02', 7),
('FLPE000618J01', 4, 'I', 'M', 2, 242, '03', 7),
('ANLM870619A78', 4, 'I', 'M', 2, 242, '04', 7),
('RIAF900922D01', 4, 'I', 'M', 2, 242, '05', 7),
('LOHS921124B23', 4, 'I', 'M', 2, 242, '06', 7),
('GOVL940126D45', 4, 'I', 'M', 2, 242, '07', 7),
('RUES970429G78', 4, 'I', 'M', 2, 242, '08', 7),
('DIAN980530H89', 4, 'I', 'M', 2, 242, '09', 7);

-- Semestre 4 - Ingeniería Industrial - Vespertino - Grupo 1
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('MELU990631I90', 4, 'I', 'V', 1, 242, '01', 7),
('LOJF910916K89', 4, 'I', 'V', 1, 242, '02', 7),
('HECR921027L90', 4, 'I', 'V', 1, 242, '03', 7),
('GAFD931108M01', 4, 'I', 'V', 1, 242, '04', 7),
('RASA941219N12', 4, 'I', 'V', 1, 242, '05', 7),
('VAGG931108G01', 4, 'I', 'V', 1, 242, '06', 7),
('FULT921027F90', 4, 'I', 'V', 1, 242, '07', 7),
('MECR910916E89', 4, 'I', 'V', 1, 242, '08', 7),
('DIR980606M78', 4, 'I', 'V', 1, 242, '09', 7);

-- Semestre 4 - Ingeniería Industrial - Vespertino - Grupo 2
INSERT INTO Docente_Horario (rfc, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan) VALUES
('MELU990631I90', 4, 'I', 'V', 2, 242, '01', 7),
('LOJF910916K89', 4, 'I', 'V', 2, 242, '02', 7),
('HECR921027L90', 4, 'I', 'V', 2, 242, '03', 7),
('GAFD931108M01', 4, 'I', 'V', 2, 242, '04', 7),
('RASA941219N12', 4, 'I', 'V', 2, 242, '05', 7),
('VAGG931108G01', 4, 'I', 'V', 2, 242, '06', 7),
('FULT921027F90', 4, 'I', 'V', 2, 242, '07', 7),
('MECR910916E89', 4, 'I', 'V', 2, 242, '08', 7),
('DIR980606M78', 4, 'I', 'V', 2, 242, '09', 7);

-- ============================================================================
-- (10) Inscripcion & Inscripcion_Detalle
-- ============================================================================
INSERT INTO Inscripcion (no_boleta, id_periodo, fecha_inscripcion, id_plan) VALUES 
('2020600407', 242, '2024-08-20', 3);

INSERT INTO Inscripcion (no_boleta, id_periodo, fecha_inscripcion, id_plan) VALUES
('2022600001', 242, '2024-08-01', 3),
('2022600002', 242, '2024-08-02', 3),
('2022600003', 242, '2024-08-03', 3),
('2022600004', 242, '2024-08-04', 3),
('2022600005', 242, '2024-08-05', 3),
('2022600006', 242, '2024-08-06', 3),
('2022600007', 242, '2024-08-07', 3),
('2022600008', 242, '2024-08-08', 3),
('2022600009', 242, '2024-08-09', 3),
('2022600010', 242, '2024-08-10', 3),
('2022600011', 242, '2024-08-11', 3),
('2022600012', 242, '2024-08-12', 3),
('2022600014', 242, '2024-08-13', 3),
('2022600015', 242, '2024-08-14', 3),
('2022600016', 242, '2024-08-15', 3),
('2022600017', 242, '2024-08-16', 3),
('2022600018', 242, '2024-08-17', 3),
('2022600019', 242, '2024-08-18', 3),
('2022600020', 242, '2024-08-19', 3),
('2022600021', 242, '2024-08-20', 3),
('2022600022', 242, '2024-08-21', 3),
('2022600023', 242, '2024-08-22', 3),
('2022600024', 242, '2024-08-23', 3),
('2022600025', 242, '2024-08-24', 3),
('2022600026', 242, '2024-08-25', 3),
('2022600027', 242, '2024-08-26', 3),
('2022600028', 242, '2024-08-27', 3),
('2022600029', 242, '2024-08-28', 3),
('2022600030', 242, '2024-08-29', 3),
('2022600031', 242, '2024-08-30', 3),
('2022600032', 242, '2024-08-31', 3),
('2022600033', 242, '2024-08-01', 3),
('2022600034', 242, '2024-08-02', 3),
('2022600035', 242, '2024-08-03', 3),
('2022600036', 242, '2024-08-04', 3),
('2022600037', 242, '2024-08-05', 3),
('2022600038', 242, '2024-08-06', 3),
('2022600039', 242, '2024-08-07', 3),
('2022600040', 242, '2024-08-08', 3),
('2022600041', 242, '2024-08-09', 3),
('2022600042', 242, '2024-08-10', 3),
('2022600043', 242, '2024-08-11', 3),
('2022600044', 242, '2024-08-12', 7),
('2022600045', 242, '2024-08-13', 7),
('2022600046', 242, '2024-08-14', 7),
('2022600047', 242, '2024-08-15', 7),
('2022600048', 242, '2024-08-16', 7),
('2022600049', 242, '2024-08-17', 7),
('2022600050', 242, '2024-08-18', 7),
('2022600051', 242, '2024-08-19', 7);

INSERT INTO Inscripcion (no_boleta, id_periodo, fecha_inscripcion, id_plan) VALUES
('2022600080', 242, '2024-08-20', 5),
('2022600081', 242, '2024-08-21', 5),
('2022600082', 242, '2024-08-22', 5),
('2022600083', 242, '2024-08-23', 5),
('2022600085', 242, '2024-08-25', 3),
('2022600086', 242, '2024-08-26', 3),
('2022600084', 242, '2024-08-24', 3),
('2022600087', 242, '2024-08-27', 3),
('2022600088', 242, '2024-08-28', 3),
('2022600089', 242, '2024-08-29', 3),
('2022600090', 242, '2024-08-30', 3),
('2022600091', 242, '2024-08-31', 3),
('2022600092', 242, '2024-08-01', 3),
('2022600093', 242, '2024-08-02', 3),
('2022600094', 242, '2024-08-03', 3),
('2022600095', 242, '2024-08-04', 3),
('2022600096', 242, '2024-08-05', 3),
('2022600097', 242, '2024-08-06', 3),
('2022600098', 242, '2024-08-07', 3),
('2022600099', 242, '2024-08-08', 3),
('2022600100', 242, '2024-08-09', 3),
('2022600101', 242, '2024-08-10', 3),
('2022600102', 242, '2024-08-11', 3),
('2022600103', 242, '2024-08-12', 3),
('2022600104', 242, '2024-08-13', 3),
('2022600105', 242, '2024-08-14', 3),
('2022600106', 242, '2024-08-15', 7),
('2022600107', 242, '2024-08-16', 7),
('2022600108', 242, '2024-08-17', 7),
('2022600109', 242, '2024-08-18', 7),
('2022600110', 242, '2024-08-19', 7),
('2022600111', 242, '2024-08-20', 7),
('2022600112', 242, '2024-08-21', 7),
('2022600113', 242, '2024-08-22', 7),
('2022600114', 242, '2024-08-23', 7),
('2022600115', 242, '2024-08-24', 7),
('2022600116', 242, '2024-08-25', 7),
('2022600117', 242, '2024-08-26', 7),
('2022600118', 242, '2024-08-27', 7),
('2022600119', 242, '2024-08-28', 7),
('2022600120', 242, '2024-08-29', 7),
('2022600121', 242, '2024-08-30', 7),
('2022600122', 242, '2024-08-31', 7),
('2022600123', 242, '2024-08-01', 7),
('2022600124', 242, '2024-08-02', 7),
('2022600125', 242, '2024-08-03', 7),
('2022600126', 242, '2024-08-04', 7),
('2022600127', 242, '2024-08-05', 7),
('2022600128', 242, '2024-08-06', 5),
('2022600129', 242, '2024-08-07', 5),
('2022600130', 242, '2024-08-08', 5),
('2022600131', 242, '2024-08-09', 5),
('2022600132', 242, '2024-08-10', 5),
('2022600133', 242, '2024-08-11', 5),
('2022600134', 242, '2024-08-12', 5),
('2022600135', 242, '2024-08-13', 5),
('2022600136', 242, '2024-08-14', 5),
('2022600137', 242, '2024-08-15', 5),
('2022600138', 242, '2024-08-16', 5),
('2022600139', 242, '2024-08-17', 5),
('2022600140', 242, '2024-08-18', 5);

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan)
VALUES 
('2020600407', 4, 'N', 'M', 1, 242, '01', 3),
('2020600407', 4, 'N', 'M', 1, 242, '02', 3),
('2020600407', 4, 'N', 'M', 1, 242, '03', 3),
('2020600407', 4, 'N', 'M', 1, 242, '04', 3),
('2020600407', 5, 'N', 'M', 1, 242, '05', 3),
('2020600407', 5, 'N', 'M', 1, 242, '06', 3),
('2020600407', 5, 'N', 'V', 7, 242, '08', 3);

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan)
VALUES 
('2022600090', 4, 'N', 'M', 1, 242, '01', 3),
('2022600090', 4, 'N', 'M', 1, 242, '02', 3),
('2022600090', 4, 'N', 'M', 1, 242, '03', 3),
('2022600090', 4, 'N', 'M', 1, 242, '04', 3),
('2022600090', 5, 'N', 'M', 1, 242, '05', 3),
('2022600090', 5, 'N', 'M', 1, 242, '06', 3),
('2022600090', 5, 'N', 'V', 7, 242, '08', 3);

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan)
VALUES 
('2022600091', 4, 'N', 'M', 1, 242, '01', 3),
('2022600091', 4, 'N', 'M', 1, 242, '02', 3),
('2022600091', 4, 'N', 'M', 1, 242, '03', 3),
('2022600091', 4, 'N', 'M', 1, 242, '04', 3),
('2022600091', 5, 'N', 'M', 1, 242, '05', 3),
('2022600091', 5, 'N', 'M', 1, 242, '06', 3),
('2022600091', 5, 'N', 'V', 7, 242, '08', 3);

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan)
VALUES 
('2022600092', 3, 'N', 'M', 1, 242, '01', 3),
('2022600092', 3, 'N', 'M', 1, 242, '02', 3),
('2022600092', 3, 'N', 'M', 1, 242, '03', 3),
('2022600092', 3, 'N', 'M', 1, 242, '04', 3),
('2022600092', 3, 'N', 'M', 1, 242, '05', 3),
('2022600092', 3, 'N', 'M', 1, 242, '06', 3),
('2022600092', 3, 'N', 'V', 1, 242, '07', 3);

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan)
VALUES 
('2022600093', 4, 'N', 'M', 1, 242, '01', 3),
('2022600093', 4, 'N', 'M', 1, 242, '02', 3),
('2022600093', 4, 'N', 'M', 1, 242, '03', 3),
('2022600093', 4, 'N', 'M', 1, 242, '04', 3),
('2022600093', 4, 'N', 'M', 1, 242, '05', 3),
('2022600093', 4, 'N', 'M', 1, 242, '06', 3),
('2022600093', 4, 'N', 'V', 1, 242, '07', 3);

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan)
VALUES 
('2022600080', 3, 'T', 'M', 1, 242, '01', 5),
('2022600080', 3, 'T', 'M', 1, 242, '02', 5),
('2022600080', 3, 'T', 'M', 1, 242, '03', 5),
('2022600080', 3, 'T', 'M', 1, 242, '04', 5),
('2022600080', 4, 'T', 'M', 1, 242, '05', 5),
('2022600080', 4, 'T', 'M', 1, 242, '06', 5),
('2022600080', 4, 'T', 'V', 1, 242, '01', 5);

INSERT INTO Inscripcion (no_boleta, id_plan, id_periodo, fecha_inscripcion)
VALUES
(2020600407, 3, 221, '2023-08-20');

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan, cal_final)
VALUES
(2020600407, 1, 'N', 'M', 1, 221, '01', 3, 10),
(2020600407, 1, 'N', 'M', 1, 221, '02', 3, 7),
(2020600407, 1, 'N', 'M', 1, 221, '03', 3, 7),
(2020600407, 1, 'N', 'M', 1, 221, '04', 3, 9),
(2020600407, 1, 'N', 'M', 1, 221, '05', 3, 8),
(2020600407, 1, 'N', 'M', 1, 221, '06', 3, 7),
(2020600407, 1, 'N', 'M', 1, 221, '07', 3, 7);

INSERT INTO Inscripcion (no_boleta, id_plan, id_periodo, fecha_inscripcion)
VALUES
(2022600093, 3, 221, '2023-08-20');

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan, cal_final)
VALUES
(2022600093, 1, 'N', 'M', 1, 221, '01', 3, 5),
(2022600093, 1, 'N', 'M', 1, 221, '02', 3, 7),
(2022600093, 1, 'N', 'M', 1, 221, '03', 3, 7),
(2022600093, 1, 'N', 'M', 1, 221, '04', 3, 9),
(2022600093, 1, 'N', 'M', 1, 221, '05', 3, 8),
(2022600093, 1, 'N', 'M', 1, 221, '06', 3, 7),
(2022600093, 1, 'N', 'M', 1, 221, '07', 3, 7);

INSERT INTO Inscripcion (no_boleta, id_plan, id_periodo, fecha_inscripcion)
VALUES
(2020600407, 3, 222, '2023-08-20');

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan, cal_final)
VALUES
(2020600407, 2, 'N', 'V', 1, 222, '01', 3, 8),
(2020600407, 2, 'N', 'V', 1, 222, '02', 3, 8),
(2020600407, 2, 'N', 'V', 1, 222, '03', 3, 9),
(2020600407, 2, 'N', 'V', 1, 222, '04', 3, 10),
(2020600407, 2, 'N', 'V', 1, 222, '05', 3, 6),
(2020600407, 2, 'N', 'V', 1, 222, '06', 3, 6),
(2020600407, 2, 'N', 'V', 1, 222, '07', 3, 10),
(2020600407, 2, 'N', 'V', 1, 222, '08', 3, 10);

INSERT INTO Inscripcion (no_boleta, id_plan, id_periodo, fecha_inscripcion)
VALUES
(2022600093, 3, 222, '2023-08-20');

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan, cal_final)
VALUES
(2022600093, 1, 'N', 'M', 1, 222, '01', 3, 9),
(2022600093, 2, 'N', 'V', 1, 222, '01', 3, 8),
(2022600093, 2, 'N', 'V', 1, 222, '02', 3, 8),
(2022600093, 2, 'N', 'V', 1, 222, '03', 3, 9),
(2022600093, 2, 'N', 'V', 1, 222, '04', 3, 10),
(2022600093, 2, 'N', 'V', 1, 222, '05', 3, 6),
(2022600093, 2, 'N', 'V', 1, 222, '06', 3, 6),
(2022600093, 2, 'N', 'V', 1, 222, '07', 3, 10);

INSERT INTO Inscripcion (no_boleta, id_plan, id_periodo, fecha_inscripcion)
VALUES
(2020600407, 3, 231, '2023-08-20');

INSERT INTO Inscripcion (no_boleta, id_plan, id_periodo, fecha_inscripcion)
VALUES
(2022600093, 3, 231, '2023-08-20');

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan, cal_final)
VALUES
(2020600407, 3, 'N', 'V', 1, 231, '01', 3, 8),
(2020600407, 3, 'N', 'V', 1, 231, '02', 3, 9),
(2020600407, 3, 'N', 'V', 1, 231, '03', 3, 8),
(2020600407, 3, 'N', 'V', 1, 231, '04', 3, 10),
(2020600407, 3, 'N', 'V', 1, 231, '05', 3, 9),
(2020600407, 3, 'N', 'V', 1, 231, '06', 3, 7),
(2020600407, 3, 'N', 'V', 1, 231, '07', 3, 9);

INSERT INTO Inscripcion_Detalle (no_boleta, semestre, abr_carr, turno, no_grupo, id_periodo, no_materia, id_plan, cal_final)
VALUES
(2022600093, 3, 'N', 'V', 1, 231, '01', 3, 5),
(2022600093, 3, 'N', 'V', 1, 231, '02', 3, 2),
(2022600093, 3, 'N', 'V', 1, 231, '03', 3, 3),
(2022600093, 3, 'N', 'V', 1, 231, '04', 3, 9),
(2022600093, 3, 'N', 'V', 1, 231, '05', 3, 7),
(2022600093, 3, 'N', 'V', 1, 231, '06', 3, 6),
(2022600093, 3, 'N', 'V', 1, 231, '07', 3, 8);

-- ============================================================================
-- (11) Gestion
-- ============================================================================
INSERT INTO Gestion (usuario, id_inst) VALUES
('infoupiicsa', 13);
