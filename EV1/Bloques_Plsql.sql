SET SERVEROUTPUT ON;

/* =========================================================
   BLOQUE 1
   REGISTRO + CURSORES + CONSULTAS SQL
   Adaptado al modelo normalizado actual
   ========================================================= */

DECLARE
    /* =============================================
       1. REGISTRO DE ESTUDIANTE
       ============================================= */

    TYPE t_reg_estudiante IS RECORD (
        id_estudiante ESTUDIANTE.id_estudiante%TYPE,
        nombre_completo VARCHAR2(200)
    );

    reg_est t_reg_estudiante;

    /* Variables para cursor simple */
    v_id_docente DOCENTE.id_docente%TYPE;
    v_nombre_docente VARCHAR2(200);

    /* =============================================
       2. CURSOR SIMPLE
       Muestra tres docentes
       ============================================= */

    CURSOR cur_docente IS
        SELECT d.id_docente,
               p.pnombre || ' ' ||
               NVL(p.snombre || ' ', '') ||
               p.ap_paterno || ' ' ||
               p.ap_materno AS nombre_docente
        FROM DOCENTE d
        JOIN PERSONA p
            ON p.id_persona = d.id_docente
        ORDER BY d.id_docente
        FETCH FIRST 3 ROWS ONLY;

    /* =============================================
       3. CURSOR CON PARAMETRO
       Muestra estudiantes de una carrera
       ============================================= */

    CURSOR cur_est_carrera (
        p_id_carrera CARRERA.id_carrera%TYPE
    ) IS
        SELECT e.id_estudiante,
               p.pnombre || ' ' ||
               NVL(p.snombre || ' ', '') ||
               p.ap_paterno || ' ' ||
               p.ap_materno AS nombre_estudiante
        FROM ESTUDIANTE e
        JOIN PERSONA p
            ON p.id_persona = e.id_estudiante
        WHERE e.id_carrera = p_id_carrera
        ORDER BY e.id_estudiante
        FETCH FIRST 3 ROWS ONLY;

    /* =============================================
       4. CURSORES ANIDADOS
       Recorre secciones y sus evaluaciones
       ============================================= */

    CURSOR cur_seccion IS
        SELECT s.id_seccion,
               a.nombre_asig
        FROM SECCION s
        JOIN ASIGNATURA a
            ON a.id_asignatura = s.id_asignatura
        ORDER BY s.id_seccion
        FETCH FIRST 2 ROWS ONLY;

    CURSOR cur_evaluacion (
        p_id_seccion SECCION.id_seccion%TYPE
    ) IS
        SELECT te.nombre_tipo_ev,
               e.ponderacion
        FROM EVALUACION e
        JOIN TIP_EVALUACION te
            ON te.id_tipo = e.id_tipo
        WHERE e.id_seccion = p_id_seccion
        ORDER BY te.id_tipo;

BEGIN
    /* =============================================
       EJECUCION DEL CURSOR SIMPLE
       ============================================= */

    DBMS_OUTPUT.PUT_LINE('===== CURSOR SIMPLE =====');

    OPEN cur_docente;

    LOOP
        FETCH cur_docente
        INTO v_id_docente, v_nombre_docente;

        EXIT WHEN cur_docente%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || v_id_docente ||
            ' | Docente: ' || v_nombre_docente
        );
    END LOOP;

    CLOSE cur_docente;

    /* =============================================
       EJECUCION DEL CURSOR CON PARAMETRO
       Carrera 1: Ingenieria en Informatica
       ============================================= */

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(
        '===== CURSOR CON PARAMETRO: CARRERA 1 ====='
    );

    OPEN cur_est_carrera(1);

    LOOP
        FETCH cur_est_carrera
        INTO reg_est.id_estudiante,
             reg_est.nombre_completo;

        EXIT WHEN cur_est_carrera%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || reg_est.id_estudiante ||
            ' | Estudiante: ' || reg_est.nombre_completo
        );
    END LOOP;

    CLOSE cur_est_carrera;

    /* =============================================
       EJECUCION DE CURSORES ANIDADOS
       ============================================= */

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE('===== CURSORES ANIDADOS =====');

    FOR reg_sec IN cur_seccion LOOP

        DBMS_OUTPUT.PUT_LINE(
            'Seccion ID: ' || reg_sec.id_seccion ||
            ' | Asignatura: ' || reg_sec.nombre_asig
        );

        FOR reg_ev IN cur_evaluacion(reg_sec.id_seccion) LOOP

            DBMS_OUTPUT.PUT_LINE(
                '   -> Evaluacion: ' ||
                reg_ev.nombre_tipo_ev ||
                ' | Ponderacion: ' ||
                reg_ev.ponderacion || '%'
            );

        END LOOP;
    END LOOP;

    /* =====================================================
       CONSULTA 1
       ESTUDIANTES CON ASIGNATURAS

       Se limita la salida para que DBMS_OUTPUT no imprima
       miles de registros.
       ===================================================== */

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(
        '===== CONSULTA 1: ESTUDIANTES CON ASIGNATURAS ====='
    );

    FOR r IN (
        SELECT *
        FROM (
            SELECT e.id_estudiante,
                   p.pnombre || ' ' ||
                   p.ap_paterno AS estudiante,
                   a.nombre_asig AS asignatura,
                   pa.anio,
                   pa.semestre
            FROM ESTUDIANTE e
            JOIN PERSONA p
                ON p.id_persona = e.id_estudiante
            JOIN INSCRIPCION i
                ON i.id_estudiante = e.id_estudiante
            JOIN SECCION s
                ON s.id_seccion = i.id_seccion
            JOIN ASIGNATURA a
                ON a.id_asignatura = s.id_asignatura
            JOIN PERIODO_ACAD pa
                ON pa.id_periodo = s.id_periodo
            ORDER BY e.id_estudiante,
                     pa.anio,
                     pa.semestre,
                     a.nombre_asig
        )
        WHERE ROWNUM <= 10
    ) LOOP

        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || r.id_estudiante ||
            ' | Estudiante: ' || r.estudiante ||
            ' | Asignatura: ' || r.asignatura ||
            ' | Periodo: ' || r.anio || '-' || r.semestre
        );

    END LOOP;

    /* =====================================================
       CONSULTA 2
       PROMEDIOS DE ESTUDIANTES

       Se consideran solamente inscripciones en estado
       INSCRITO y evaluaciones que ya poseen nota.
       ===================================================== */

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(
        '===== CONSULTA 2: PROMEDIOS ====='
    );

    FOR r IN (
        SELECT *
        FROM (
            SELECT e.id_estudiante,
                   p.pnombre || ' ' ||
                   p.ap_paterno AS estudiante,
                   ROUND(AVG(de.nota), 2) AS promedio
            FROM ESTUDIANTE e
            JOIN PERSONA p
                ON p.id_persona = e.id_estudiante
            JOIN INSCRIPCION i
                ON i.id_estudiante = e.id_estudiante
            JOIN ESTADO es
                ON es.id_estado = i.id_estado
            JOIN DET_EVALUACION de
                ON de.id_inscripcion = i.id_inscripcion
            WHERE es.nombre_estado = 'INSCRITO'
            GROUP BY e.id_estudiante,
                     p.pnombre,
                     p.ap_paterno
            ORDER BY promedio DESC,
                     e.id_estudiante
        )
        WHERE ROWNUM <= 10
    ) LOOP

        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || r.id_estudiante ||
            ' | Estudiante: ' || r.estudiante ||
            ' | Promedio: ' || TO_CHAR(r.promedio, '0D00')
        );

    END LOOP;

    /* =====================================================
       CONSULTA 3
       RANKING DE ESTUDIANTES

       Usa una subconsulta y la funcion RANK.
       Si dos estudiantes tienen el mismo promedio,
       reciben la misma posicion.
       ===================================================== */

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(
        '===== CONSULTA 3: RANKING ====='
    );

    FOR r IN (
        SELECT *
        FROM (
            SELECT RANK() OVER (
                       ORDER BY promedio DESC
                   ) AS posicion,
                   id_estudiante,
                   estudiante,
                   promedio
            FROM (
                SELECT e.id_estudiante,
                       p.pnombre || ' ' ||
                       p.ap_paterno AS estudiante,
                       ROUND(AVG(de.nota), 2) AS promedio
                FROM ESTUDIANTE e
                JOIN PERSONA p
                    ON p.id_persona = e.id_estudiante
                JOIN INSCRIPCION i
                    ON i.id_estudiante = e.id_estudiante
                JOIN ESTADO es
                    ON es.id_estado = i.id_estado
                JOIN DET_EVALUACION de
                    ON de.id_inscripcion = i.id_inscripcion
                WHERE es.nombre_estado = 'INSCRITO'
                GROUP BY e.id_estudiante,
                         p.pnombre,
                         p.ap_paterno
            )
        )
        WHERE posicion <= 10
        ORDER BY posicion,
                 id_estudiante
    ) LOOP

        DBMS_OUTPUT.PUT_LINE(
            'Posicion: ' || r.posicion ||
            ' | ID: ' || r.id_estudiante ||
            ' | Estudiante: ' || r.estudiante ||
            ' | Promedio: ' || TO_CHAR(r.promedio, '0D00')
        );

    END LOOP;

    /* =====================================================
       CONSULTA 4
       DOCENTES CON MAYOR CARGA ACADEMICA

       La carga se mide por cantidad de secciones asignadas.
       La subconsulta obtiene la carga maxima.
       ===================================================== */

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(
        '===== CONSULTA 4: DOCENTES CON MAS CARGA ====='
    );

    FOR r IN (
        SELECT d.id_docente,
               p.pnombre || ' ' ||
               p.ap_paterno AS docente,
               COUNT(s.id_seccion) AS carga
        FROM DOCENTE d
        JOIN PERSONA p
            ON p.id_persona = d.id_docente
        JOIN SECCION s
            ON s.id_docente = d.id_docente
        GROUP BY d.id_docente,
                 p.pnombre,
                 p.ap_paterno
        HAVING COUNT(s.id_seccion) = (
            SELECT MAX(cantidad_secciones)
            FROM (
                SELECT COUNT(*) AS cantidad_secciones
                FROM SECCION
                GROUP BY id_docente
            )
        )
        ORDER BY d.id_docente
    ) LOOP

        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || r.id_docente ||
            ' | Docente: ' || r.docente ||
            ' | Cantidad de secciones: ' || r.carga
        );

    END LOOP;

    /* =====================================================
       CONSULTA 5
       ASIGNATURAS SIN INSCRIPCIONES

       NOT EXISTS evita problemas relacionados con valores
       NULL que pueden afectar a NOT IN.
       ===================================================== */

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(
        '===== CONSULTA 5: ASIGNATURAS SIN INSCRIPCIONES ====='
    );

    FOR r IN (
        SELECT a.id_asignatura,
               a.nombre_asig
        FROM ASIGNATURA a
        WHERE NOT EXISTS (
            SELECT 1
            FROM SECCION s
            JOIN INSCRIPCION i
                ON i.id_seccion = s.id_seccion
            WHERE s.id_asignatura = a.id_asignatura
        )
        ORDER BY a.id_asignatura
    ) LOOP

        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || r.id_asignatura ||
            ' | Asignatura sin inscripciones: ' ||
            r.nombre_asig
        );

    END LOOP;

END;
/

/* =========================================================
   BLOQUE 2
   VARRAY + EXCEPCIONES
   ========================================================= */

DECLARE
    /* =============================================
       1. VARRAY DE NOTAS
       ============================================= */

    TYPE t_arreglo_notas IS VARRAY(5) OF NUMBER(3,2);

    v_notas t_arreglo_notas :=
        t_arreglo_notas(6.50, 5.00, 4.50);

    v_suma_notas NUMBER(6,2) := 0;
    v_promedio_notas NUMBER(4,2);

    /* =============================================
       2. EXCEPCION PERSONALIZADA
       ============================================= */

    e_sin_inscripcion EXCEPTION;

    v_total_inscripciones NUMBER;
    v_nombre PERSONA.pnombre%TYPE;

    /* ID inexistente utilizado para demostrar
       la excepcion NO_DATA_FOUND */
    v_id_estudiante_buscar
        ESTUDIANTE.id_estudiante%TYPE := 999999;

    /* ID utilizado para demostrar la excepcion
       personalizada */
    v_id_seccion_buscar
        SECCION.id_seccion%TYPE := 999999;

BEGIN
    /* =============================================
       VARRAY
       ============================================= */

    DBMS_OUTPUT.PUT_LINE('===== VARRAY DE NOTAS =====');

    FOR i IN 1 .. v_notas.COUNT LOOP

        DBMS_OUTPUT.PUT_LINE(
            'Nota ' || i || ': ' ||
            TO_CHAR(v_notas(i), '0D00')
        );

        v_suma_notas := v_suma_notas + v_notas(i);

    END LOOP;

    v_promedio_notas :=
        ROUND(v_suma_notas / v_notas.COUNT, 2);

    DBMS_OUTPUT.PUT_LINE(
        'Promedio del VARRAY: ' ||
        TO_CHAR(v_promedio_notas, '0D00')
    );

    /* =============================================
       EXCEPCION PREDEFINIDA DE ORACLE
       NO_DATA_FOUND
       ============================================= */

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(
        '===== EXCEPCION ORACLE: NO_DATA_FOUND ====='
    );

    BEGIN
        SELECT p.pnombre
        INTO v_nombre
        FROM ESTUDIANTE e
        JOIN PERSONA p
            ON p.id_persona = e.id_estudiante
        WHERE e.id_estudiante = v_id_estudiante_buscar;

        DBMS_OUTPUT.PUT_LINE(
            'Nombre encontrado: ' || v_nombre
        );

    EXCEPTION
        WHEN NO_DATA_FOUND THEN

            DBMS_OUTPUT.PUT_LINE(
                'ERROR ORACLE: No existe un estudiante ' ||
                'con el ID ' || v_id_estudiante_buscar || '.'
            );

        WHEN TOO_MANY_ROWS THEN

            DBMS_OUTPUT.PUT_LINE(
                'ERROR ORACLE: La consulta devolvio mas ' ||
                'de un estudiante.'
            );

        WHEN OTHERS THEN

            DBMS_OUTPUT.PUT_LINE(
                'ERROR INESPERADO: ' || SQLERRM
            );
    END;

    /* =============================================
       EXCEPCION PERSONALIZADA
       SECCION SIN INSCRIPCIONES
       ============================================= */

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(
        '===== EXCEPCION DE USUARIO ====='
    );

    BEGIN
        SELECT COUNT(*)
        INTO v_total_inscripciones
        FROM INSCRIPCION
        WHERE id_seccion = v_id_seccion_buscar;

        IF v_total_inscripciones = 0 THEN
            RAISE e_sin_inscripcion;
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'La seccion posee ' ||
            v_total_inscripciones ||
            ' inscripcion(es).'
        );

    EXCEPTION
        WHEN e_sin_inscripcion THEN

            DBMS_OUTPUT.PUT_LINE(
                'ERROR CONTROLADO: La seccion ' ||
                v_id_seccion_buscar ||
                ' no tiene inscripciones.'
            );

        WHEN OTHERS THEN

            DBMS_OUTPUT.PUT_LINE(
                'ERROR INESPERADO: ' || SQLERRM
            );
    END;

END;
/