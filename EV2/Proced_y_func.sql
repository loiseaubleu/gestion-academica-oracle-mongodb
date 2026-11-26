SET SERVEROUTPUT ON

/* =========================================================
   PROCEDIMIENTO: sp_registrar_nota

   Descripcion:
   Registra o actualiza la nota de un estudiante en una
   evaluacion determinada.

   Validaciones:
   - La nota debe estar entre 1 y 7.
   - La evaluacion y la inscripcion deben pertenecer
     a la misma seccion.
   - La inscripcion debe encontrarse en estado INSCRITO.
   - Si la nota no existe, se inserta.
   - Si la nota ya existe, se actualiza.

   Parametros:
   p_id_evaluacion  -> Evaluacion a calificar.
   p_id_inscripcion -> Inscripcion del estudiante.
   p_nota           -> Nota a registrar.

   
   ========================================================= */

CREATE OR REPLACE PROCEDURE sp_registrar_nota (
    p_id_evaluacion   IN NUMBER,
    p_id_inscripcion  IN NUMBER,
    p_nota            IN NUMBER
)
IS
    /* Seccion asociada a la evaluacion */
    v_sec_eval      NUMBER;

    /* Seccion asociada a la inscripcion */
    v_sec_ins       NUMBER;

    /* Estado actual de la inscripcion */
    v_estado        VARCHAR2(20);

    /* Verifica si la nota ya existe */
    v_existe_det    NUMBER;

    /* Nuevo ID para DET_EVALUACION */
    v_id_detalle    NUMBER;

BEGIN

    /* Validar rango de nota */
    IF p_nota < 1 OR p_nota > 7 THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'La nota debe estar entre 1 y 7.'
        );
    END IF;

    /* Obtener seccion de la evaluacion */
    SELECT id_seccion
    INTO v_sec_eval
    FROM EVALUACION
    WHERE id_evaluacion = p_id_evaluacion;

    /* Obtener seccion y estado de la inscripcion */
    SELECT i.id_seccion,
           es.nombre_estado
    INTO v_sec_ins,
         v_estado
    FROM INSCRIPCION i
    JOIN ESTADO es
        ON i.id_estado = es.id_estado
    WHERE i.id_inscripcion = p_id_inscripcion;

    /* Validar que pertenezcan a la misma seccion */
    IF v_sec_eval <> v_sec_ins THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'La evaluacion no pertenece a la seccion de la inscripcion.'
        );
    END IF;

    /* Validar estado de la inscripcion */
    IF v_estado <> 'INSCRITO' THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Solo se puede registrar nota a una inscripcion en estado INSCRITO.'
        );
    END IF;

    /* Verificar existencia previa de la nota */
    SELECT COUNT(*)
    INTO v_existe_det
    FROM DET_EVALUACION
    WHERE id_evaluacion = p_id_evaluacion
      AND id_inscripcion = p_id_inscripcion;

    /* Registrar nueva nota */
    IF v_existe_det = 0 THEN

        SELECT NVL(MAX(id_detalle), 0) + 1
        INTO v_id_detalle
        FROM DET_EVALUACION;

        INSERT INTO DET_EVALUACION (
            id_detalle,
            id_evaluacion,
            id_inscripcion,
            nota
        ) VALUES (
            v_id_detalle,
            p_id_evaluacion,
            p_id_inscripcion,
            p_nota
        );

        DBMS_OUTPUT.PUT_LINE(
            'Nota registrada correctamente.'
        );

    /* Actualizar nota existente */
    ELSE

        UPDATE DET_EVALUACION
        SET nota = p_nota
        WHERE id_evaluacion = p_id_evaluacion
          AND id_inscripcion = p_id_inscripcion;

        DBMS_OUTPUT.PUT_LINE(
            'Nota actualizada correctamente.'
        );

    END IF;

    COMMIT;

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'Evaluacion o inscripcion no encontrada.'
        );

END;
/

/* =========================================================
   PRUEBA MASIVA:
   Registrar notas EV3 pendientes del periodo 2026-1

   Descripcion:
   Este bloque utiliza el procedimiento sp_registrar_nota
   para completar las notas faltantes de EV3 en las
   inscripciones activas del periodo 2026-1.

   Objetivo:
   Simular el cierre de la tercera evaluacion parcial,
   permitiendo posteriormente calcular la nota de
   presentacion y habilitar la creacion del ET.

   Importante:
   El procedimiento sp_registrar_nota registra una nota
   individual. Este bloque solo lo reutiliza de forma masiva
   para generar datos de prueba.
   ========================================================= */
//Para verificar al principio y al final del testeo
SELECT
    pa.anio,
    pa.semestre,
    te.nombre_tipo_ev,
    COUNT(*) AS cantidad_notas
FROM DET_EVALUACION d
JOIN EVALUACION e
    ON d.id_evaluacion = e.id_evaluacion
JOIN TIP_EVALUACION te
    ON e.id_tipo = te.id_tipo
JOIN SECCION s
    ON e.id_seccion = s.id_seccion
JOIN PERIODO_ACAD pa
    ON s.id_periodo = pa.id_periodo
WHERE pa.anio = 2026
  AND pa.semestre = 1
GROUP BY
    pa.anio,
    pa.semestre,
    te.nombre_tipo_ev
ORDER BY
    te.nombre_tipo_ev;

/*===================*/

DECLARE
    v_nota NUMBER(3,2);
BEGIN
    FOR r IN (
        SELECT
            i.id_inscripcion,
            e.id_evaluacion
        FROM INSCRIPCION i
        JOIN SECCION s
            ON i.id_seccion = s.id_seccion
        JOIN EVALUACION e
            ON s.id_seccion = e.id_seccion
        JOIN TIP_EVALUACION te
            ON e.id_tipo = te.id_tipo
        WHERE s.id_periodo = 9
          AND i.id_estado = 1
          AND te.nombre_tipo_ev = 'EV3'
          AND NOT EXISTS (
              SELECT 1
              FROM DET_EVALUACION d
              WHERE d.id_evaluacion = e.id_evaluacion
                AND d.id_inscripcion = i.id_inscripcion
          )
        ORDER BY i.id_inscripcion
    ) LOOP

        v_nota :=
            CASE
                WHEN DBMS_RANDOM.VALUE(0,1) < 0.20
                    THEN ROUND(DBMS_RANDOM.VALUE(2.00, 3.90), 2)
                WHEN DBMS_RANDOM.VALUE(0,1) < 0.85
                    THEN ROUND(DBMS_RANDOM.VALUE(4.00, 5.90), 2)
                ELSE
                    ROUND(DBMS_RANDOM.VALUE(6.00, 7.00), 2)
            END;

        sp_registrar_nota(
            p_id_evaluacion  => r.id_evaluacion,
            p_id_inscripcion => r.id_inscripcion,
            p_nota           => v_nota
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        'Proceso masivo finalizado: notas EV3 registradas para 2026-1.'
    );
END;
/

/*VISTA DE DETALLES*/

SELECT
    i.id_inscripcion,
    est.id_estudiante,
    p.pnombre || ' ' || p.ap_paterno || ' ' || p.ap_materno AS estudiante,
    a.nombre_asig,

    MAX(CASE
        WHEN te.nombre_tipo_ev = 'EV1'
        THEN d.nota
    END) AS ev1,

    MAX(CASE
        WHEN te.nombre_tipo_ev = 'EV2'
        THEN d.nota
    END) AS ev2,

    MAX(CASE
        WHEN te.nombre_tipo_ev = 'EV3'
        THEN d.nota
    END) AS ev3,

    ROUND(
        MAX(CASE WHEN te.nombre_tipo_ev = 'EV1' THEN d.nota END) * 0.25 +
        MAX(CASE WHEN te.nombre_tipo_ev = 'EV2' THEN d.nota END) * 0.40 +
        MAX(CASE WHEN te.nombre_tipo_ev = 'EV3' THEN d.nota END) * 0.35,
        2
    ) AS promedio_presentacion

FROM INSCRIPCION i

JOIN ESTUDIANTE est
    ON i.id_estudiante = est.id_estudiante

JOIN PERSONA p
    ON est.id_estudiante = p.id_persona

JOIN SECCION s
    ON i.id_seccion = s.id_seccion

JOIN ASIGNATURA a
    ON s.id_asignatura = a.id_asignatura

JOIN PERIODO_ACAD pa
    ON s.id_periodo = pa.id_periodo

JOIN DET_EVALUACION d
    ON i.id_inscripcion = d.id_inscripcion

JOIN EVALUACION e
    ON d.id_evaluacion = e.id_evaluacion

JOIN TIP_EVALUACION te
    ON e.id_tipo = te.id_tipo

WHERE pa.anio = 2026
  AND pa.semestre = 1

GROUP BY
    i.id_inscripcion,
    est.id_estudiante,
    p.pnombre,
    p.ap_paterno,
    p.ap_materno,
    a.nombre_asig

HAVING COUNT(DISTINCT te.nombre_tipo_ev) = 3

ORDER BY
    estudiante;

/* =========================================================
   PROCEDIMIENTO: sp_crear_et_seccion

   Descripcion:
   Registra la evaluacion ET para una seccion especifica.

   Regla de negocio:
   - La seccion debe existir.
   - La seccion debe tener EV1, EV2 y EV3 creadas.
   - Las evaluaciones EV1, EV2 y EV3 deben sumar 100
     dentro del grupo PARCIALES.
   - Todos los estudiantes inscritos en la seccion deben
     tener notas registradas en EV1, EV2 y EV3.
   - La seccion no debe tener ET registrado previamente.

   Importante:
   El ET se registra con ponderacion 100 porque representa
   el 100% del grupo EXAMEN_FINAL. El grupo EXAMEN_FINAL
   equivale al 40% de la nota final del semestre.

   Parametros:
   p_id_seccion -> Seccion donde se creara el ET.
   ========================================================= */

CREATE OR REPLACE PROCEDURE sp_crear_et_seccion (
    p_id_seccion IN NUMBER
)
IS
    v_existe_seccion      NUMBER;
    v_id_tipo_et          NUMBER;
    v_existe_et           NUMBER;
    v_cant_parciales      NUMBER;
    v_suma_parciales      NUMBER;
    v_total_inscritos     NUMBER;
    v_total_con_ev        NUMBER;
    v_id_evaluacion       NUMBER;
BEGIN
    /* Validar existencia de la seccion */
    SELECT COUNT(*)
    INTO v_existe_seccion
    FROM SECCION
    WHERE id_seccion = p_id_seccion;

    IF v_existe_seccion = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20100,
            'La seccion indicada no existe.'
        );
    END IF;

    /* Obtener ID del tipo ET desde el catalogo */
    SELECT id_tipo
    INTO v_id_tipo_et
    FROM TIP_EVALUACION
    WHERE nombre_tipo_ev = 'ET';

    /* Validar que la seccion no tenga ET previamente */
    SELECT COUNT(*)
    INTO v_existe_et
    FROM EVALUACION
    WHERE id_seccion = p_id_seccion
      AND id_tipo = v_id_tipo_et;

    IF v_existe_et > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20101,
            'La seccion ya tiene ET registrado.'
        );
    END IF;

    /* Validar existencia y ponderacion de EV1, EV2 y EV3 */
    SELECT COUNT(DISTINCT te.nombre_tipo_ev),
           NVL(SUM(e.ponderacion), 0)
    INTO v_cant_parciales,
         v_suma_parciales
    FROM EVALUACION e
    JOIN TIP_EVALUACION te
        ON e.id_tipo = te.id_tipo
    WHERE e.id_seccion = p_id_seccion
      AND te.nombre_tipo_ev IN ('EV1', 'EV2', 'EV3');

    IF v_cant_parciales <> 3 THEN
        RAISE_APPLICATION_ERROR(
            -20102,
            'La seccion debe tener EV1, EV2 y EV3 antes de crear el ET.'
        );
    END IF;

    IF v_suma_parciales <> 100 THEN
        RAISE_APPLICATION_ERROR(
            -20103,
            'Las ponderaciones de EV1, EV2 y EV3 deben sumar 100.'
        );
    END IF;

    /* Contar estudiantes inscritos activos en la seccion */
    SELECT COUNT(*)
    INTO v_total_inscritos
    FROM INSCRIPCION i
    JOIN ESTADO es
        ON i.id_estado = es.id_estado
    WHERE i.id_seccion = p_id_seccion
      AND es.nombre_estado = 'INSCRITO';

    IF v_total_inscritos = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20104,
            'La seccion no tiene estudiantes inscritos activos.'
        );
    END IF;

    /*
       Validar que cada estudiante inscrito tenga EV1, EV2 y EV3.
       Si un estudiante tiene las tres notas, suma como 1.
    */
    SELECT COUNT(*)
    INTO v_total_con_ev
    FROM (
        SELECT i.id_inscripcion
        FROM INSCRIPCION i
        JOIN ESTADO es
            ON i.id_estado = es.id_estado
        JOIN DET_EVALUACION d
            ON i.id_inscripcion = d.id_inscripcion
        JOIN EVALUACION e
            ON d.id_evaluacion = e.id_evaluacion
        JOIN TIP_EVALUACION te
            ON e.id_tipo = te.id_tipo
        WHERE i.id_seccion = p_id_seccion
          AND es.nombre_estado = 'INSCRITO'
          AND te.nombre_tipo_ev IN ('EV1', 'EV2', 'EV3')
        GROUP BY i.id_inscripcion
        HAVING COUNT(DISTINCT te.nombre_tipo_ev) = 3
    );

    IF v_total_con_ev <> v_total_inscritos THEN
        RAISE_APPLICATION_ERROR(
            -20105,
            'No todos los estudiantes inscritos tienen notas EV1, EV2 y EV3.'
        );
    END IF;

    /* Crear nuevo ID de evaluacion */
    SELECT NVL(MAX(id_evaluacion), 0) + 1
    INTO v_id_evaluacion
    FROM EVALUACION;

    /*
       Insertar ET:
       id_tipo corresponde al catalogo TIP_EVALUACION.
       ponderacion 100 corresponde al 100% del grupo EXAMEN_FINAL.
    */
    INSERT INTO EVALUACION (
        id_evaluacion,
        id_seccion,
        id_tipo,
        ponderacion
    ) VALUES (
        v_id_evaluacion,
        p_id_seccion,
        v_id_tipo_et,
        100
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        'ET creado correctamente para la seccion ' || p_id_seccion ||
        '. ID_EVALUACION: ' || v_id_evaluacion
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20106,
            'No existe el tipo de evaluacion ET en TIP_EVALUACION.'
        );
END;
/

/*verificación*/

SELECT s.id_seccion
FROM SECCION s
WHERE s.id_periodo = 9
  AND NOT EXISTS (
      SELECT 1
      FROM EVALUACION e
      JOIN TIP_EVALUACION te
          ON e.id_tipo = te.id_tipo
      WHERE e.id_seccion = s.id_seccion
        AND te.nombre_tipo_ev = 'ET'
  )
FETCH FIRST 1 ROW ONLY;

/* =========================================================
   EJECUCION MASIVA:
   Crear ET para todas las secciones del periodo 2026-1

   Este bloque reutiliza el procedimiento sp_crear_et_seccion.
   Solo crea ET en secciones que aun no lo tienen.
   ========================================================= */

BEGIN
    FOR r IN (
        SELECT s.id_seccion
        FROM SECCION s
        WHERE s.id_periodo = 9
          AND EXISTS (
              SELECT 1
              FROM INSCRIPCION i
              JOIN ESTADO es
                  ON i.id_estado = es.id_estado
              WHERE i.id_seccion = s.id_seccion
                AND es.nombre_estado = 'INSCRITO'
          )
          AND NOT EXISTS (
              SELECT 1
              FROM EVALUACION e
              JOIN TIP_EVALUACION te
                  ON e.id_tipo = te.id_tipo
              WHERE e.id_seccion = s.id_seccion
                AND te.nombre_tipo_ev = 'ET'
          )
        ORDER BY s.id_seccion
    ) LOOP

        sp_crear_et_seccion(
            p_id_seccion => r.id_seccion
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        'Proceso masivo finalizado: ET creado para secciones 2026-1 con inscritos activos.'
    );
END;
/
/*Verificar nuevamente detalles post ejecución*/
SELECT
    s.id_periodo,
    te.nombre_tipo_ev,
    COUNT(*) AS cantidad_et
FROM EVALUACION e
JOIN TIP_EVALUACION te
    ON e.id_tipo = te.id_tipo
JOIN SECCION s
    ON e.id_seccion = s.id_seccion
WHERE s.id_periodo = 9
  AND te.nombre_tipo_ev = 'ET'
GROUP BY
    s.id_periodo,
    te.nombre_tipo_ev;

/* =========================================================
   PROCEDIMIENTO 3:
   Actualizar estado de inscripcion

   Descripcion:
   Actualiza el estado administrativo de una inscripcion.

   Estados validos:
   - INSCRITO
   - RETIRADO
   - NO INSCRITO

   Validaciones:
   - La inscripcion debe existir.
   - El estado nuevo debe existir.
   - Una inscripcion RETIRADA no puede volver a INSCRITO
     mediante este procedimiento.
   - Una inscripcion NO INSCRITO no puede pasar directamente
     a INSCRITO.

   Parametros:
   p_id_inscripcion  -> Inscripcion a modificar.
   p_id_estado_nuevo -> Nuevo estado administrativo.
   ========================================================= */

CREATE OR REPLACE PROCEDURE sp_actualizar_estado_inscripcion (
    p_id_inscripcion  IN NUMBER,
    p_id_estado_nuevo IN NUMBER
)
IS
    v_nombre_actual VARCHAR2(20);
    v_nombre_nuevo  VARCHAR2(20);
BEGIN
    /* Obtener estado actual de la inscripcion */
    SELECT e.nombre_estado
    INTO v_nombre_actual
    FROM INSCRIPCION i
    JOIN ESTADO e
        ON i.id_estado = e.id_estado
    WHERE i.id_inscripcion = p_id_inscripcion;

    /* Validar que el nuevo estado exista */
    SELECT nombre_estado
    INTO v_nombre_nuevo
    FROM ESTADO
    WHERE id_estado = p_id_estado_nuevo;

    /* Validacion de regla administrativa */
    IF v_nombre_actual = 'RETIRADO'
       AND v_nombre_nuevo = 'INSCRITO' THEN

        RAISE_APPLICATION_ERROR(
            -20020,
            'Una inscripcion retirada no puede volver directamente a INSCRITO.'
        );

    END IF;

    IF v_nombre_actual = 'NO INSCRITO'
       AND v_nombre_nuevo = 'INSCRITO' THEN

        RAISE_APPLICATION_ERROR(
            -20021,
            'Una inscripcion NO INSCRITO no puede pasar directamente a INSCRITO.'
        );

    END IF;

    /* Actualizar estado */
    UPDATE INSCRIPCION
    SET id_estado = p_id_estado_nuevo
    WHERE id_inscripcion = p_id_inscripcion;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        'Estado de inscripcion actualizado correctamente.'
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20022,
            'Inscripcion o estado no encontrado.'
        );
END;
/

/*Testing para ejecucion*/

/* =========================================================
   PRUEBA DE ACTUALIZACION

   Objetivo:
   Cambiar una inscripcion desde estado INSCRITO
   a estado RETIRADO.

   Resultado esperado:
   Actualizacion exitosa del estado.

   Esta prueba demuestra que el procedimiento
   puede modificar correctamente el estado
   administrativo de una inscripcion.
   ========================================================= */
SELECT
    i.id_inscripcion,
    e.nombre_estado
FROM INSCRIPCION i
JOIN ESTADO e
    ON i.id_estado = e.id_estado
WHERE i.id_estado = 1
FETCH FIRST 10 ROWS ONLY;

BEGIN
    sp_actualizar_estado_inscripcion(
        p_id_inscripcion  => 10,
        p_id_estado_nuevo => 2
    );
END;
/

SELECT
    i.id_inscripcion,
    e.nombre_estado
FROM INSCRIPCION i
JOIN ESTADO e
    ON i.id_estado = e.id_estado
WHERE i.id_inscripcion = 10;

/* =========================================================
   PRUEBA DE VALIDACION

   Objetivo:
   Verificar que una inscripcion en estado RETIRADO
   no pueda volver directamente a estado INSCRITO.

   Resultado esperado:
   ORA-20020

   Mensaje esperado:
   'Una inscripcion retirada no puede volver
    directamente a INSCRITO.'

   Esta prueba demuestra que la regla de negocio
   implementada en el procedimiento funciona
   correctamente.
   ========================================================= */

BEGIN
    sp_actualizar_estado_inscripcion(
        p_id_inscripcion  => 10,
        p_id_estado_nuevo => 1
    );
END;
/

/*FUNCIONES*/

/* =========================================================
   FUNCION: fn_promedio_presentacion

   Descripcion:
   Calcula la nota de presentacion de una inscripcion,
   considerando solo las evaluaciones parciales EV1, EV2
   y EV3.

   Regla de negocio:
   - EV1 pondera 25% dentro del grupo PARCIALES.
   - EV2 pondera 40% dentro del grupo PARCIALES.
   - EV3 pondera 35% dentro del grupo PARCIALES.
   - La nota de presentacion representa posteriormente
     el 60% de la nota final del semestre.

   Validaciones:
   - La inscripcion debe existir.
   - La inscripcion debe tener notas registradas para
     EV1, EV2 y EV3.

   Parametros:
   p_id_inscripcion -> Inscripcion del estudiante.

   Retorno:
   Nota de presentacion calculada.
   ========================================================= */

CREATE OR REPLACE FUNCTION fn_promedio_presentacion (
    p_id_inscripcion IN NUMBER
)
RETURN NUMBER
IS
    v_existe       NUMBER;
    v_cant_notas   NUMBER;
    v_promedio     NUMBER(4,2);
BEGIN
    /* Validar que la inscripcion exista */
    SELECT COUNT(*)
    INTO v_existe
    FROM INSCRIPCION
    WHERE id_inscripcion = p_id_inscripcion;

    IF v_existe = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20200,
            'La inscripcion indicada no existe.'
        );
    END IF;

    /* Validar que existan EV1, EV2 y EV3 con nota */
    SELECT COUNT(DISTINCT te.nombre_tipo_ev)
    INTO v_cant_notas
    FROM DET_EVALUACION d
    JOIN EVALUACION e
        ON d.id_evaluacion = e.id_evaluacion
    JOIN TIP_EVALUACION te
        ON e.id_tipo = te.id_tipo
    WHERE d.id_inscripcion = p_id_inscripcion
      AND te.nombre_tipo_ev IN ('EV1', 'EV2', 'EV3');

    IF v_cant_notas <> 3 THEN
        RAISE_APPLICATION_ERROR(
            -20201,
            'La inscripcion debe tener notas EV1, EV2 y EV3 para calcular presentacion.'
        );
    END IF;

    /* Calcular promedio de presentacion */
    SELECT ROUND(
        SUM(
            CASE te.nombre_tipo_ev
                WHEN 'EV1' THEN d.nota * 0.25
                WHEN 'EV2' THEN d.nota * 0.40
                WHEN 'EV3' THEN d.nota * 0.35
            END
        ),
        2
    )
    INTO v_promedio
    FROM DET_EVALUACION d
    JOIN EVALUACION e
        ON d.id_evaluacion = e.id_evaluacion
    JOIN TIP_EVALUACION te
        ON e.id_tipo = te.id_tipo
    WHERE d.id_inscripcion = p_id_inscripcion
      AND te.nombre_tipo_ev IN ('EV1', 'EV2', 'EV3');

    RETURN v_promedio;
END;
/

/* =========================================================
   BUSQUEDA DE CASO DE PRUEBA

   Objetivo:
   Obtener una inscripcion del periodo 2026-1 que ya tenga
   registradas las notas EV1, EV2 y EV3.

   Esta inscripcion se usara para probar la funcion
   fn_promedio_presentacion.
   ========================================================= */

SELECT
    i.id_inscripcion,
    p.pnombre || ' ' || p.ap_paterno || ' ' || p.ap_materno AS estudiante,
    a.nombre_asig
FROM INSCRIPCION i
JOIN ESTUDIANTE est
    ON i.id_estudiante = est.id_estudiante
JOIN PERSONA p
    ON est.id_estudiante = p.id_persona
JOIN SECCION s
    ON i.id_seccion = s.id_seccion
JOIN ASIGNATURA a
    ON s.id_asignatura = a.id_asignatura
JOIN DET_EVALUACION d
    ON i.id_inscripcion = d.id_inscripcion
JOIN EVALUACION e
    ON d.id_evaluacion = e.id_evaluacion
JOIN TIP_EVALUACION te
    ON e.id_tipo = te.id_tipo
WHERE s.id_periodo = 9
  AND i.id_estado = 1
  AND te.nombre_tipo_ev IN ('EV1', 'EV2', 'EV3')
GROUP BY
    i.id_inscripcion,
    p.pnombre,
    p.ap_paterno,
    p.ap_materno,
    a.nombre_asig
HAVING COUNT(DISTINCT te.nombre_tipo_ev) = 3
FETCH FIRST 1 ROW ONLY;

/* =========================================================
   PRUEBA FUNCION: fn_promedio_presentacion

   Objetivo:
   Ejecutar la funcion sobre una inscripcion con EV1, EV2
   y EV3 registradas.

   Resultado esperado:
   Retorna la nota de presentacion del estudiante.
   ========================================================= */

SELECT
    fn_promedio_presentacion(4825) AS promedio_presentacion
FROM dual;

/* =========================================================
   VERIFICACION DETALLADA

   Objetivo:
   Mostrar EV1, EV2, EV3 y el promedio de presentacion
   calculado para validar que la funcion retorne un valor
   coherente.
   ========================================================= */

SELECT
    i.id_inscripcion,

    MAX(CASE WHEN te.nombre_tipo_ev = 'EV1' THEN d.nota END) AS ev1,
    MAX(CASE WHEN te.nombre_tipo_ev = 'EV2' THEN d.nota END) AS ev2,
    MAX(CASE WHEN te.nombre_tipo_ev = 'EV3' THEN d.nota END) AS ev3,

    ROUND(
        MAX(CASE WHEN te.nombre_tipo_ev = 'EV1' THEN d.nota END) * 0.25 +
        MAX(CASE WHEN te.nombre_tipo_ev = 'EV2' THEN d.nota END) * 0.40 +
        MAX(CASE WHEN te.nombre_tipo_ev = 'EV3' THEN d.nota END) * 0.35,
        2
    ) AS promedio_calculado,

    fn_promedio_presentacion(i.id_inscripcion) AS promedio_funcion

FROM INSCRIPCION i
JOIN DET_EVALUACION d
    ON i.id_inscripcion = d.id_inscripcion
JOIN EVALUACION e
    ON d.id_evaluacion = e.id_evaluacion
JOIN TIP_EVALUACION te
    ON e.id_tipo = te.id_tipo
WHERE i.id_inscripcion = 4825
  AND te.nombre_tipo_ev IN ('EV1', 'EV2', 'EV3')
GROUP BY
    i.id_inscripcion;


/* =========================================================
   FUNCION: fn_promedio_final

   Descripcion:
   Calcula la nota final de una inscripcion considerando:

   - Nota de presentacion (60%)
   - Examen Transversal ET (40%)

   Regla de negocio:
   Nota Final =
   (Promedio Presentacion * 0.60)
   +
   (Nota ET * 0.40)

   La nota de presentacion se obtiene mediante la funcion
   fn_promedio_presentacion.

   Validaciones:
   - Debe existir una nota ET para la inscripcion.

   Parametros:
   p_id_inscripcion -> Inscripcion del estudiante.

   Retorno:
   Nota final del estudiante.
   ========================================================= */

CREATE OR REPLACE FUNCTION fn_promedio_final (
    p_id_inscripcion IN NUMBER
)
RETURN NUMBER
IS
    v_prom_presentacion NUMBER(4,2);
    v_nota_et           NUMBER(4,2);
    v_prom_final        NUMBER(4,2);
BEGIN

    /* Obtener promedio de presentacion */
    v_prom_presentacion :=
        fn_promedio_presentacion(
            p_id_inscripcion
        );

    /* Obtener nota ET */
    SELECT d.nota
    INTO v_nota_et
    FROM DET_EVALUACION d
    JOIN EVALUACION e
        ON d.id_evaluacion = e.id_evaluacion
    JOIN TIP_EVALUACION te
        ON e.id_tipo = te.id_tipo
    WHERE d.id_inscripcion = p_id_inscripcion
      AND te.nombre_tipo_ev = 'ET';

    /* Calcular nota final */
    v_prom_final :=
        ROUND(
            (v_prom_presentacion * 0.60) +
            (v_nota_et * 0.40),
            2
        );

    RETURN v_prom_final;

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20210,
            'La inscripcion no posee nota ET registrada.'
        );

END;
/

/* =========================================================
   BUSQUEDA DE CASO DE PRUEBA

   Objetivo:
   Obtener una inscripcion que posea nota ET para
   probar la funcion fn_promedio_final.
   ========================================================= */

SELECT
    DISTINCT i.id_inscripcion
FROM INSCRIPCION i
JOIN DET_EVALUACION d
    ON i.id_inscripcion = d.id_inscripcion
JOIN EVALUACION e
    ON d.id_evaluacion = e.id_evaluacion
JOIN TIP_EVALUACION te
    ON e.id_tipo = te.id_tipo
WHERE te.nombre_tipo_ev = 'ET'
FETCH FIRST 1 ROW ONLY;

/* =========================================================
   PRUEBA FUNCION: fn_promedio_final

   Objetivo:
   Calcular la nota final de una inscripcion.

   Resultado esperado:
   Retorno de una nota final calculada a partir de
   Presentacion (60%) y ET (40%).
   ========================================================= */

SELECT
    fn_promedio_final(290)
    AS promedio_final
FROM dual;

/* =========================================================
   VERIFICACION DETALLADA

   Objetivo:
   Comparar el calculo manual de la nota final con
   el resultado retornado por la funcion.
   ========================================================= */

SELECT
    fn_promedio_presentacion(i.id_inscripcion)
        AS promedio_presentacion,

    MAX(
        CASE
            WHEN te.nombre_tipo_ev = 'ET'
            THEN d.nota
        END
    ) AS nota_et,

    ROUND(
        (
            fn_promedio_presentacion(i.id_inscripcion)
            * 0.60
        )
        +
        (
            MAX(
                CASE
                    WHEN te.nombre_tipo_ev = 'ET'
                    THEN d.nota
                END
            )
            * 0.40
        ),
        2
    ) AS calculo_manual,

    fn_promedio_final(i.id_inscripcion)
        AS calculo_funcion

FROM INSCRIPCION i
JOIN DET_EVALUACION d
    ON i.id_inscripcion = d.id_inscripcion
JOIN EVALUACION e
    ON d.id_evaluacion = e.id_evaluacion
JOIN TIP_EVALUACION te
    ON e.id_tipo = te.id_tipo
WHERE i.id_inscripcion = 290
GROUP BY i.id_inscripcion;


