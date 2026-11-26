/* =========================================================
   PACKAGE SPEC: pkg_gestion_academica

   Descripcion:
   Centraliza procesos academicos relacionados con el cierre
   de evaluaciones, calculo de notas y resumen de resultados.

   Objetivo:
   Reemplazar ejecuciones individuales mediante una capa de
   negocio que reutiliza procedimientos y funciones ya creadas.

   Reutiliza:
   - sp_crear_et_seccion
   - sp_registrar_nota
   - fn_promedio_presentacion
   - fn_promedio_final

   Contiene:
   - Procedimiento para cerrar un periodo academico.
   - Funcion para obtener nota final.
   - Procedimiento para mostrar resumen de una inscripcion.
   ========================================================= */

CREATE OR REPLACE PACKAGE pkg_gestion_academica
IS

    /* Cierra academicamente un periodo:
       crea ET para secciones validas y registra notas ET
       aleatorias para estudiantes inscritos que aun no tengan ET. */
    PROCEDURE pr_cerrar_periodo (
        p_id_periodo IN NUMBER
    );

    /* Retorna la nota final de una inscripcion usando
       la funcion fn_promedio_final. */
    FUNCTION fn_obtener_nota_final (
        p_id_inscripcion IN NUMBER
    )
    RETURN NUMBER;

    /* Muestra por DBMS_OUTPUT el resumen de notas:
       EV1, EV2, EV3, nota de presentacion, ET y nota final. */
    PROCEDURE pr_resumen_inscripcion (
        p_id_inscripcion IN NUMBER
    );

END pkg_gestion_academica;
/

/* =========================================================
   PACKAGE BODY: pkg_gestion_academica

   Descripcion:
   Implementacion del package de gestion academica.

   Reutiliza:
   - fn_promedio_presentacion
   - fn_promedio_final
   - sp_crear_et_seccion
   - sp_registrar_nota
   ========================================================= */

CREATE OR REPLACE PACKAGE BODY pkg_gestion_academica
IS

    /* =====================================================
       PROCEDIMIENTO:
       pr_cerrar_periodo

       Descripcion:
       Cierra academicamente un periodo.

       Acciones:
       - Recorre las secciones del periodo indicado.
       - Valida que tengan estudiantes inscritos.
       - Crea ET si la seccion aun no lo tiene.
       - Busca la evaluacion ET de la seccion.
       - Registra notas ET aleatorias para estudiantes
         inscritos que aun no tengan nota ET.

       Reutiliza:
       - sp_crear_et_seccion
       - sp_registrar_nota
       ===================================================== */

    PROCEDURE pr_cerrar_periodo (
        p_id_periodo IN NUMBER
    )
    IS
        v_existe_periodo NUMBER;
        v_existe_et      NUMBER;
        v_id_eval_et     NUMBER;
        v_nota_et        NUMBER(3,2);
    BEGIN
        /* Validar existencia del periodo */
        SELECT COUNT(*)
        INTO v_existe_periodo
        FROM PERIODO_ACAD
        WHERE id_periodo = p_id_periodo;

        IF v_existe_periodo = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20300,
                'El periodo indicado no existe.'
            );
        END IF;

        /* Recorrer secciones del periodo con inscritos activos */
        FOR sec IN (
            SELECT s.id_seccion
            FROM SECCION s
            WHERE s.id_periodo = p_id_periodo
              AND EXISTS (
                  SELECT 1
                  FROM INSCRIPCION i
                  JOIN ESTADO es
                      ON i.id_estado = es.id_estado
                  WHERE i.id_seccion = s.id_seccion
                    AND es.nombre_estado = 'INSCRITO'
              )
            ORDER BY s.id_seccion
        ) LOOP

            /* Verificar si la seccion ya tiene ET */
            SELECT COUNT(*)
            INTO v_existe_et
            FROM EVALUACION e
            JOIN TIP_EVALUACION te
                ON e.id_tipo = te.id_tipo
            WHERE e.id_seccion = sec.id_seccion
              AND te.nombre_tipo_ev = 'ET';

            /* Crear ET solo si no existe */
            IF v_existe_et = 0 THEN
                sp_crear_et_seccion(
                    p_id_seccion => sec.id_seccion
                );
            END IF;

            /* Obtener ID de la evaluacion ET */
            SELECT e.id_evaluacion
            INTO v_id_eval_et
            FROM EVALUACION e
            JOIN TIP_EVALUACION te
                ON e.id_tipo = te.id_tipo
            WHERE e.id_seccion = sec.id_seccion
              AND te.nombre_tipo_ev = 'ET';

            /* Registrar nota ET a inscritos que aun no tengan */
            FOR ins IN (
                SELECT i.id_inscripcion
                FROM INSCRIPCION i
                JOIN ESTADO es
                    ON i.id_estado = es.id_estado
                WHERE i.id_seccion = sec.id_seccion
                  AND es.nombre_estado = 'INSCRITO'
                  AND NOT EXISTS (
                      SELECT 1
                      FROM DET_EVALUACION d
                      WHERE d.id_evaluacion = v_id_eval_et
                        AND d.id_inscripcion = i.id_inscripcion
                  )
                ORDER BY i.id_inscripcion
            ) LOOP

                v_nota_et :=
                    ROUND(DBMS_RANDOM.VALUE(1.00, 7.00), 2);

                sp_registrar_nota(
                    p_id_evaluacion  => v_id_eval_et,
                    p_id_inscripcion => ins.id_inscripcion,
                    p_nota           => v_nota_et
                );

            END LOOP;

        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            'Cierre de periodo finalizado. ID_PERIODO: '
            || p_id_periodo
        );

    END pr_cerrar_periodo;


    /* =====================================================
       FUNCION:
       fn_obtener_nota_final

       Descripcion:
       Retorna la nota final de una inscripcion.

       Reutiliza:
       - fn_promedio_final
       ===================================================== */

    FUNCTION fn_obtener_nota_final (
        p_id_inscripcion IN NUMBER
    )
    RETURN NUMBER
    IS
    BEGIN
        RETURN fn_promedio_final(
            p_id_inscripcion
        );
    END fn_obtener_nota_final;


    /* =====================================================
       PROCEDIMIENTO:
       pr_resumen_inscripcion

       Descripcion:
       Muestra el resumen academico de una inscripcion:
       EV1, EV2, EV3, nota de presentacion, ET y nota final.

       Reutiliza:
       - fn_promedio_presentacion
       - fn_promedio_final
       ===================================================== */

    PROCEDURE pr_resumen_inscripcion (
        p_id_inscripcion IN NUMBER
    )
    IS
        v_ev1 NUMBER(4,2);
        v_ev2 NUMBER(4,2);
        v_ev3 NUMBER(4,2);
        v_et  NUMBER(4,2);

        v_presentacion NUMBER(4,2);
        v_final        NUMBER(4,2);
    BEGIN

        SELECT
            MAX(CASE WHEN te.nombre_tipo_ev = 'EV1' THEN d.nota END),
            MAX(CASE WHEN te.nombre_tipo_ev = 'EV2' THEN d.nota END),
            MAX(CASE WHEN te.nombre_tipo_ev = 'EV3' THEN d.nota END),
            MAX(CASE WHEN te.nombre_tipo_ev = 'ET'  THEN d.nota END)
        INTO
            v_ev1,
            v_ev2,
            v_ev3,
            v_et
        FROM DET_EVALUACION d
        JOIN EVALUACION e
            ON d.id_evaluacion = e.id_evaluacion
        JOIN TIP_EVALUACION te
            ON e.id_tipo = te.id_tipo
        WHERE d.id_inscripcion = p_id_inscripcion;

        v_presentacion :=
            fn_promedio_presentacion(
                p_id_inscripcion
            );

        v_final :=
            fn_promedio_final(
                p_id_inscripcion
            );

        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('RESUMEN INSCRIPCION: ' || p_id_inscripcion);
        DBMS_OUTPUT.PUT_LINE('========================================');
        DBMS_OUTPUT.PUT_LINE('EV1: ' || v_ev1);
        DBMS_OUTPUT.PUT_LINE('EV2: ' || v_ev2);
        DBMS_OUTPUT.PUT_LINE('EV3: ' || v_ev3);
        DBMS_OUTPUT.PUT_LINE('PRESENTACION: ' || v_presentacion);
        DBMS_OUTPUT.PUT_LINE('ET: ' || v_et);
        DBMS_OUTPUT.PUT_LINE('NOTA FINAL: ' || v_final);

    END pr_resumen_inscripcion;

END pkg_gestion_academica;
/

BEGIN
    pkg_gestion_academica.pr_cerrar_periodo(9);
END;
/

SELECT
    te.nombre_tipo_ev,
    COUNT(*) AS cantidad_notas
FROM DET_EVALUACION d
JOIN EVALUACION e
    ON d.id_evaluacion = e.id_evaluacion
JOIN TIP_EVALUACION te
    ON e.id_tipo = te.id_tipo
JOIN SECCION s
    ON e.id_seccion = s.id_seccion
WHERE s.id_periodo = 9
GROUP BY te.nombre_tipo_ev
ORDER BY te.nombre_tipo_ev;