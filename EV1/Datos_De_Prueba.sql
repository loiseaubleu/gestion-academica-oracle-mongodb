/* =========================================================
   DATOS DE PRUEBA - SISTEMA DE GESTION ACADEMICA
   Modelo normalizado con PERSONA y grupos de evaluacion
   ========================================================= */

/* =========================
   FACULTAD
   ========================= */

INSERT ALL
    INTO FACULTAD VALUES (1, 'Ingenieria')
    INTO FACULTAD VALUES (2, 'Negocios')
    INTO FACULTAD VALUES (3, 'Salud')
    INTO FACULTAD VALUES (4, 'Ciencias Sociales')
SELECT * FROM dual;

/* =========================
   CARRERA
   ========================= */

INSERT ALL
    INTO CARRERA VALUES (1, 1, 'Ingenieria en Informatica')
    INTO CARRERA VALUES (2, 1, 'Ingenieria Industrial')
    INTO CARRERA VALUES (3, 2, 'Administracion de Empresas')
    INTO CARRERA VALUES (4, 2, 'Contador Auditor')
    INTO CARRERA VALUES (5, 3, 'Enfermeria')
    INTO CARRERA VALUES (6, 4, 'Psicologia')
SELECT * FROM dual;

/* =========================
   PERIODO ACADEMICO
   2022-1 hasta 2026-1
   ========================= */

INSERT ALL
    INTO PERIODO_ACAD VALUES (1, 2022, 1)
    INTO PERIODO_ACAD VALUES (2, 2022, 2)
    INTO PERIODO_ACAD VALUES (3, 2023, 1)
    INTO PERIODO_ACAD VALUES (4, 2023, 2)
    INTO PERIODO_ACAD VALUES (5, 2024, 1)
    INTO PERIODO_ACAD VALUES (6, 2024, 2)
    INTO PERIODO_ACAD VALUES (7, 2025, 1)
    INTO PERIODO_ACAD VALUES (8, 2025, 2)
    INTO PERIODO_ACAD VALUES (9, 2026, 1)
SELECT * FROM dual;

/* =========================
   GRUPO DE EVALUACION
   ========================= */

INSERT ALL
    INTO GRUPO_EVALUACION VALUES (1, 'PARCIALES', 60)
    INTO GRUPO_EVALUACION VALUES (2, 'EXAMEN_FINAL', 40)
SELECT * FROM dual;

/* =========================
   TIPO DE EVALUACION
   ========================= */

INSERT ALL
    INTO TIP_EVALUACION VALUES (1, 1, 'EV1', 'Evaluacion parcial 1')
    INTO TIP_EVALUACION VALUES (2, 1, 'EV2', 'Evaluacion parcial 2')
    INTO TIP_EVALUACION VALUES (3, 1, 'EV3', 'Evaluacion parcial 3')
    INTO TIP_EVALUACION VALUES (4, 2, 'ET',  'Evaluacion transversal final')
SELECT * FROM dual;

/* =========================
   ESTADO
   ========================= */

INSERT ALL
    INTO ESTADO VALUES (1, 'INSCRITO')
    INTO ESTADO VALUES (2, 'RETIRADO')
    INTO ESTADO VALUES (3, 'NO INSCRITO')
SELECT * FROM dual;

/* =========================
   SALA
   ========================= */

INSERT ALL
    INTO SALA VALUES (1,  'LAB-1', 30)
    INTO SALA VALUES (2,  'LAB-2', 30)
    INTO SALA VALUES (3,  'A-201', 28)
    INTO SALA VALUES (4,  'A-202', 28)
    INTO SALA VALUES (5,  'B-105', 25)
    INTO SALA VALUES (6,  'B-106', 25)
    INTO SALA VALUES (7,  'C-301', 30)
    INTO SALA VALUES (8,  'C-302', 30)
    INTO SALA VALUES (9,  'D-204', 24)
    INTO SALA VALUES (10, 'D-205', 24)
SELECT * FROM dual;

COMMIT;

/* =========================
   DOCENTE - 35 registros
   Primero PERSONA, luego DOCENTE
   ========================= */

DECLARE
    TYPE arr IS VARRAY(20) OF VARCHAR2(40);

    v_pnombres arr := arr(
        'Juan','Camila','Diego','Valentina','Nicolas',
        'Fernanda','Javiera','Benjamin','Martin','Constanza',
        'Ignacio','Daniela','Tomas','Paula','Sebastian',
        'Antonia','Matias','Catalina','Vicente','Josefa'
    );

    v_snombres arr := arr(
        'Andres','Paz','Ignacio','Belen','Jose',
        'Sofia','Alejandro','Fernanda','Tomas','Isidora',
        'Antonio','Maria','Felipe','Javiera','Vicente',
        'Camila','Daniel','Constanza','Emilia','Cristobal'
    );

    v_apellidos arr := arr(
        'Gonzalez','Munoz','Rojas','Diaz','Perez',
        'Soto','Contreras','Silva','Morales','Sepulveda',
        'Martinez','Araya','Reyes','Torres','Fuentes',
        'Castro','Vargas','Molina','Herrera','Navarro'
    );

    v_rut_num NUMBER;
    v_dv VARCHAR2(1);
BEGIN
    FOR i IN 1..35 LOOP
        v_rut_num := 10000000 + i;

        v_dv := CASE MOD(i,11)
                    WHEN 0 THEN 'K'
                    ELSE TO_CHAR(MOD(i,9)+1)
                END;

        INSERT INTO PERSONA (
            id_persona,
            pnombre,
            snombre,
            ap_paterno,
            ap_materno,
            rut,
            email,
            telefono
        ) VALUES (
            i,
            v_pnombres(MOD(i-1,20)+1),
            v_snombres(MOD(i+2,20)+1),
            v_apellidos(MOD(i+4,20)+1),
            v_apellidos(MOD(i+9,20)+1),
            TO_CHAR(v_rut_num) || '-' || v_dv,
            'docente' || i || '@uni.example.test',
            '+569' || TO_CHAR(70000000 + i)
        );

        INSERT INTO DOCENTE (
            id_docente
        ) VALUES (
            i
        );
    END LOOP;
END;
/

COMMIT;

/* =========================
   ASIGNATURA - 96 registros
   6 carreras x 8 semestres x 2 asignaturas
   ========================= */

DECLARE
    v_id_asig NUMBER := 1;
    v_nombre_carrera VARCHAR2(30);
    v_creditos NUMBER(2);
    v_sem_dictado NUMBER(1);
BEGIN
    FOR c IN 1..6 LOOP

        v_nombre_carrera :=
            CASE c
                WHEN 1 THEN 'Informatica'
                WHEN 2 THEN 'Industrial'
                WHEN 3 THEN 'Administracion'
                WHEN 4 THEN 'Contador'
                WHEN 5 THEN 'Enfermeria'
                WHEN 6 THEN 'Psicologia'
            END;

        FOR sem IN 1..8 LOOP

            v_sem_dictado :=
                CASE
                    WHEN MOD(sem,2) = 1 THEN 1
                    ELSE 2
                END;

            FOR ramo IN 1..2 LOOP

                v_creditos :=
                    CASE
                        WHEN ramo = 1 THEN 5
                        ELSE 4
                    END;

                INSERT INTO ASIGNATURA (
                    id_asignatura,
                    id_carrera,
                    nombre_asig,
                    creditos,
                    semestre_malla,
                    semestre_dictado
                ) VALUES (
                    v_id_asig,
                    c,
                    v_nombre_carrera || ' S' || sem || ' Ramo ' || ramo,
                    v_creditos,
                    sem,
                    v_sem_dictado
                );

                v_id_asig := v_id_asig + 1;

            END LOOP;
        END LOOP;
    END LOOP;
END;
/

COMMIT;

/* =========================
   ESTUDIANTE - 500 registros
   Primero PERSONA, luego ESTUDIANTE
   id_estudiante = id_persona desde 1001 hasta 1500
   ========================= */

DECLARE
    TYPE arr IS VARRAY(20) OF VARCHAR2(40);

    v_pnombres arr := arr(
        'Juan','Camila','Diego','Valentina','Nicolas',
        'Fernanda','Javiera','Benjamin','Martin','Constanza',
        'Ignacio','Daniela','Tomas','Paula','Sebastian',
        'Antonia','Matias','Catalina','Vicente','Josefa'
    );

    v_snombres arr := arr(
        'Andres','Paz','Ignacio','Belen','Jose',
        'Sofia','Alejandro','Fernanda','Tomas','Isidora',
        'Antonio','Maria','Felipe','Javiera','Vicente',
        'Camila','Daniel','Constanza','Emilia','Cristobal'
    );

    v_apellidos arr := arr(
        'Gonzalez','Munoz','Rojas','Diaz','Perez',
        'Soto','Contreras','Silva','Morales','Sepulveda',
        'Martinez','Araya','Reyes','Torres','Fuentes',
        'Castro','Vargas','Molina','Herrera','Navarro'
    );

    v_id_est NUMBER;
    v_rut_num NUMBER;
    v_dv VARCHAR2(1);
    v_anio_ingreso NUMBER(4);
BEGIN
    FOR i IN 1..500 LOOP
        v_id_est := 1000 + i;
        v_rut_num := 20000000 + i;

        v_dv := CASE MOD(i,11)
                    WHEN 0 THEN 'K'
                    ELSE TO_CHAR(MOD(i,9)+1)
                END;

        v_anio_ingreso :=
            CASE
                WHEN i <= 100 THEN 2022
                WHEN i <= 220 THEN 2023
                WHEN i <= 350 THEN 2024
                WHEN i <= 450 THEN 2025
                ELSE 2026
            END;

        INSERT INTO PERSONA (
            id_persona,
            pnombre,
            snombre,
            ap_paterno,
            ap_materno,
            rut,
            email,
            telefono
        ) VALUES (
            v_id_est,
            v_pnombres(MOD(i-1,20)+1),
            v_snombres(MOD(i+3,20)+1),
            v_apellidos(MOD(i+5,20)+1),
            v_apellidos(MOD(i+10,20)+1),
            TO_CHAR(v_rut_num) || '-' || v_dv,
            'estudiante' || i || '@alumnos.example.test',
            '+569' || TO_CHAR(80000000 + i)
        );

        INSERT INTO ESTUDIANTE (
            id_estudiante,
            id_carrera,
            anio_ingreso
        ) VALUES (
            v_id_est,
            MOD(i-1,6) + 1,
            v_anio_ingreso
        );
    END LOOP;
END;
/

COMMIT;

/* =========================
   SECCION
   Se crean secciones solo cuando el semestre dictado
   coincide con el semestre del periodo academico.
   ========================= */

DECLARE
    v_id_seccion NUMBER := 1;
BEGIN
    FOR p IN (
        SELECT id_periodo, semestre
        FROM PERIODO_ACAD
        ORDER BY anio, semestre
    ) LOOP

        FOR a IN (
            SELECT id_asignatura
            FROM ASIGNATURA
            WHERE semestre_dictado = p.semestre
            ORDER BY id_asignatura
        ) LOOP

            INSERT INTO SECCION (
                id_seccion,
                id_asignatura,
                id_docente,
                id_periodo,
                id_sala,
                num_seccion
            ) VALUES (
                v_id_seccion,
                a.id_asignatura,
                MOD(v_id_seccion-1,35) + 1,
                p.id_periodo,
                MOD(v_id_seccion-1,10) + 1,
                '001'
            );

            v_id_seccion := v_id_seccion + 1;

            IF MOD(a.id_asignatura,4) = 0 THEN
                INSERT INTO SECCION (
                    id_seccion,
                    id_asignatura,
                    id_docente,
                    id_periodo,
                    id_sala,
                    num_seccion
                ) VALUES (
                    v_id_seccion,
                    a.id_asignatura,
                    MOD(v_id_seccion-1,35) + 1,
                    p.id_periodo,
                    MOD(v_id_seccion-1,10) + 1,
                    '002'
                );

                v_id_seccion := v_id_seccion + 1;
            END IF;

        END LOOP;
    END LOOP;
END;
/

COMMIT;

/* =========================
   INSCRIPCION
   Alumnos historicos se inscriben desde su ano de ingreso.
   2026-1 queda como periodo en curso.
   ========================= */

DECLARE
    v_id_ins NUMBER := 1;
    v_fecha_base DATE;
    v_id_estado NUMBER;
    v_nivel_malla NUMBER;
BEGIN
    FOR est IN (
        SELECT id_estudiante, id_carrera, anio_ingreso
        FROM ESTUDIANTE
        ORDER BY id_estudiante
    ) LOOP

        FOR p IN (
            SELECT id_periodo, anio, semestre
            FROM PERIODO_ACAD
            WHERE anio >= est.anio_ingreso
            ORDER BY anio, semestre
        ) LOOP

            v_nivel_malla := ((p.anio - est.anio_ingreso) * 2) + p.semestre;

            IF v_nivel_malla BETWEEN 1 AND 8 THEN

                v_fecha_base :=
                    CASE p.semestre
                        WHEN 1 THEN TO_DATE(p.anio || '-03-01', 'YYYY-MM-DD')
                        ELSE TO_DATE(p.anio || '-08-01', 'YYYY-MM-DD')
                    END;

                FOR sec IN (
                    SELECT s.id_seccion
                    FROM SECCION s
                    JOIN ASIGNATURA a
                        ON s.id_asignatura = a.id_asignatura
                    WHERE a.id_carrera = est.id_carrera
                      AND a.semestre_malla = v_nivel_malla
                      AND s.id_periodo = p.id_periodo
                      AND s.num_seccion = '001'
                    ORDER BY s.id_seccion
                ) LOOP

                    IF p.id_periodo = 9 THEN
                        v_id_estado :=
                            CASE
                                WHEN MOD(v_id_ins,20) = 0 THEN 2
                                ELSE 1
                            END;
                    ELSE
                        v_id_estado :=
                            CASE
                                WHEN MOD(v_id_ins,12) = 0 THEN 2
                                ELSE 1
                            END;
                    END IF;

                    INSERT INTO INSCRIPCION (
                        id_inscripcion,
                        id_estudiante,
                        id_seccion,
                        id_estado,
                        fecha_inscrip
                    ) VALUES (
                        v_id_ins,
                        est.id_estudiante,
                        sec.id_seccion,
                        v_id_estado,
                        v_fecha_base + MOD(v_id_ins,15)
                    );

                    v_id_ins := v_id_ins + 1;

                END LOOP;
            END IF;
        END LOOP;
    END LOOP;
END;
/

COMMIT;

/* =========================
   EVALUACION
   Anos cerrados:
   EV1 25%, EV2 40%, EV3 35%, ET 100%
   
   Periodo 2026-1:
   Solo EV1, EV2 y EV3.
   ET se agregara despues mediante subprograma.
   ========================= */

DECLARE
    v_id_eval NUMBER := 1;
BEGIN
    FOR sec IN (
        SELECT s.id_seccion, s.id_periodo
        FROM SECCION s
        ORDER BY s.id_seccion
    ) LOOP

        INSERT INTO EVALUACION (
            id_evaluacion,
            id_seccion,
            id_tipo,
            ponderacion
        ) VALUES (
            v_id_eval,
            sec.id_seccion,
            1,
            25.00
        );

        v_id_eval := v_id_eval + 1;

        INSERT INTO EVALUACION (
            id_evaluacion,
            id_seccion,
            id_tipo,
            ponderacion
        ) VALUES (
            v_id_eval,
            sec.id_seccion,
            2,
            40.00
        );

        v_id_eval := v_id_eval + 1;

        INSERT INTO EVALUACION (
            id_evaluacion,
            id_seccion,
            id_tipo,
            ponderacion
        ) VALUES (
            v_id_eval,
            sec.id_seccion,
            3,
            35.00
        );

        v_id_eval := v_id_eval + 1;

        IF sec.id_periodo <> 9 THEN
            INSERT INTO EVALUACION (
                id_evaluacion,
                id_seccion,
                id_tipo,
                ponderacion
            ) VALUES (
                v_id_eval,
                sec.id_seccion,
                4,
                100.00
            );

            v_id_eval := v_id_eval + 1;
        END IF;

    END LOOP;
END;
/

COMMIT;

/* =========================
   DETALLE DE EVALUACION
   Anos anteriores:
   EV1, EV2, EV3 y ET con notas.
   
   2026-1:
   Solo EV1 y EV2 con notas.
   EV3 sin notas.
   ET no existe todavia.
   ========================= */

DECLARE
    v_id_det NUMBER := 1;
    v_nota NUMBER(3,2);
BEGIN
    FOR ins IN (
        SELECT i.id_inscripcion,
               i.id_seccion,
               i.id_estado,
               s.id_periodo
        FROM INSCRIPCION i
        JOIN SECCION s
            ON i.id_seccion = s.id_seccion
        WHERE i.id_estado = 1
        ORDER BY i.id_inscripcion
    ) LOOP

        FOR ev IN (
            SELECT e.id_evaluacion,
                   e.id_tipo
            FROM EVALUACION e
            WHERE e.id_seccion = ins.id_seccion
            ORDER BY e.id_tipo
        ) LOOP

            IF ins.id_periodo = 9 AND ev.id_tipo = 3 THEN
                CONTINUE;
            END IF;

            v_nota :=
                CASE
                    WHEN DBMS_RANDOM.VALUE(0,1) < 0.25 THEN ROUND(DBMS_RANDOM.VALUE(1.00, 3.94), 2)
                    WHEN DBMS_RANDOM.VALUE(0,1) < 0.85 THEN ROUND(DBMS_RANDOM.VALUE(4.00, 5.99), 2)
                    ELSE ROUND(DBMS_RANDOM.VALUE(6.00, 7.00), 2)
                END;

            INSERT INTO DET_EVALUACION (
                id_detalle,
                id_evaluacion,
                id_inscripcion,
                nota
            ) VALUES (
                v_id_det,
                ev.id_evaluacion,
                ins.id_inscripcion,
                v_nota
            );

            v_id_det := v_id_det + 1;

        END LOOP;
    END LOOP;
END;
/

COMMIT;

INSERT INTO ASIGNATURA
VALUES
(
97,
1,
'Laboratorio de IA',
5,
8,
2
);

COMMIT;