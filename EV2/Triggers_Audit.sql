/*Triggers*/

/* =========================================================
   TABLA LOG_EVALUACION

   Objetivo:
   Registrar operaciones generales realizadas sobre
   la tabla EVALUACION.

   Utilizada por:
   trg_log_evaluacion_stmt
   ========================================================= */

CREATE TABLE LOG_EVALUACION (
    id_log          NUMBER(10),
    usuario_accion  VARCHAR2(50) NOT NULL,
    fecha_accion    DATE NOT NULL,
    operacion       VARCHAR2(10) NOT NULL,
    descripcion     VARCHAR2(200),

    CONSTRAINT pk_log_evaluacion
        PRIMARY KEY (id_log)
);

/* =========================================================
   TRIGGER 1: NIVEL DE SENTENCIA

   Nombre:
   trg_log_evaluacion_stmt

   Objetivo:
   Registrar una accion general cada vez que ocurra un
   INSERT, UPDATE o DELETE sobre la tabla EVALUACION.

   Justificacion:
   La tabla EVALUACION contiene la estructura de
   evaluaciones de cada seccion, por lo que cualquier
   cambio debe quedar registrado para fines de trazabilidad.

   Tipo:
   Trigger a nivel de sentencia.

   Caracteristica:
   No utiliza :OLD ni :NEW porque no trabaja fila por fila.
   ========================================================= */

CREATE OR REPLACE TRIGGER trg_log_evaluacion_stmt
AFTER INSERT OR UPDATE OR DELETE
ON EVALUACION
DECLARE
    v_operacion VARCHAR2(10);
    v_id_log    NUMBER(10);
BEGIN

    IF INSERTING THEN
        v_operacion := 'INSERT';

    ELSIF UPDATING THEN
        v_operacion := 'UPDATE';

    ELSIF DELETING THEN
        v_operacion := 'DELETE';

    END IF;

    SELECT NVL(MAX(id_log), 0) + 1
    INTO v_id_log
    FROM LOG_EVALUACION;

    INSERT INTO LOG_EVALUACION (
        id_log,
        usuario_accion,
        fecha_accion,
        operacion,
        descripcion
    )
    VALUES (
        v_id_log,
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSDATE,
        v_operacion,
        'Operacion ejecutada sobre la tabla EVALUACION'
    );

END;
/

/* =========================================================
   PRUEBA TRIGGER NIVEL DE SENTENCIA

   Objetivo:
   Generar un UPDATE sobre EVALUACION para activar
   trg_log_evaluacion_stmt.

   Resultado esperado:
   Se debe registrar una nueva fila en LOG_EVALUACION.
   ========================================================= */

UPDATE EVALUACION
SET ponderacion = ponderacion
WHERE id_evaluacion = (
    SELECT MIN(id_evaluacion)
    FROM EVALUACION
);

COMMIT;

/* =========================================================
   VERIFICACION

   Objetivo:
   Comprobar que el trigger registró la operación
   realizada sobre EVALUACION.
   ========================================================= */

SELECT *
FROM LOG_EVALUACION
ORDER BY id_log DESC;

/* =========================================================
   TABLA AUD_INSCRIPCION

   Objetivo:
   Guardar auditoria de cambios realizados sobre
   la tabla INSCRIPCION.

   Registra:
   - Usuario
   - Fecha y hora
   - Operacion ejecutada
   - Datos anteriores (:OLD)
   - Datos nuevos (:NEW)
   ========================================================= */

CREATE TABLE AUD_INSCRIPCION (
    id_auditoria        NUMBER(10),
    usuario_accion      VARCHAR2(50) NOT NULL,
    fecha_accion        DATE NOT NULL,
    operacion           VARCHAR2(10) NOT NULL,

    id_inscripcion      NUMBER(10),

    id_estudiante_old   NUMBER(10),
    id_estudiante_new   NUMBER(10),

    id_seccion_old      NUMBER(10),
    id_seccion_new      NUMBER(10),

    id_estado_old       NUMBER(10),
    id_estado_new       NUMBER(10),

    fecha_inscrip_old   DATE,
    fecha_inscrip_new   DATE,

    CONSTRAINT pk_aud_inscripcion
        PRIMARY KEY (id_auditoria)
);

/* =========================================================
   TRIGGER 2: NIVEL DE FILA CON :OLD Y :NEW

   Nombre:
   trg_aud_inscripcion_row

   Objetivo:
   Auditar INSERT, UPDATE y DELETE sobre INSCRIPCION.

   Justificacion:
   INSCRIPCION relaciona estudiante, seccion y estado
   administrativo. Por eso se registran los cambios en una
   tabla independiente para trazabilidad.

   Tipo:
   Trigger a nivel de fila.

   Uso de :OLD y :NEW:
   - INSERT: usa :NEW
   - UPDATE: usa :OLD y :NEW
   - DELETE: usa :OLD
   ========================================================= */

CREATE OR REPLACE TRIGGER trg_aud_inscripcion_row
AFTER INSERT OR UPDATE OR DELETE
ON INSCRIPCION
FOR EACH ROW
DECLARE
    v_operacion    VARCHAR2(10);
    v_id_auditoria NUMBER(10);
BEGIN

    SELECT NVL(MAX(id_auditoria), 0) + 1
    INTO v_id_auditoria
    FROM AUD_INSCRIPCION;

    IF INSERTING THEN
        v_operacion := 'INSERT';

        INSERT INTO AUD_INSCRIPCION (
            id_auditoria,
            usuario_accion,
            fecha_accion,
            operacion,
            id_inscripcion,
            id_estudiante_old,
            id_estudiante_new,
            id_seccion_old,
            id_seccion_new,
            id_estado_old,
            id_estado_new,
            fecha_inscrip_old,
            fecha_inscrip_new
        ) VALUES (
            v_id_auditoria,
            SYS_CONTEXT('USERENV', 'SESSION_USER'),
            SYSDATE,
            v_operacion,
            :NEW.id_inscripcion,
            NULL,
            :NEW.id_estudiante,
            NULL,
            :NEW.id_seccion,
            NULL,
            :NEW.id_estado,
            NULL,
            :NEW.fecha_inscrip
        );

    ELSIF UPDATING THEN
        v_operacion := 'UPDATE';

        INSERT INTO AUD_INSCRIPCION (
            id_auditoria,
            usuario_accion,
            fecha_accion,
            operacion,
            id_inscripcion,
            id_estudiante_old,
            id_estudiante_new,
            id_seccion_old,
            id_seccion_new,
            id_estado_old,
            id_estado_new,
            fecha_inscrip_old,
            fecha_inscrip_new
        ) VALUES (
            v_id_auditoria,
            SYS_CONTEXT('USERENV', 'SESSION_USER'),
            SYSDATE,
            v_operacion,
            :OLD.id_inscripcion,
            :OLD.id_estudiante,
            :NEW.id_estudiante,
            :OLD.id_seccion,
            :NEW.id_seccion,
            :OLD.id_estado,
            :NEW.id_estado,
            :OLD.fecha_inscrip,
            :NEW.fecha_inscrip
        );

    ELSIF DELETING THEN
        v_operacion := 'DELETE';

        INSERT INTO AUD_INSCRIPCION (
            id_auditoria,
            usuario_accion,
            fecha_accion,
            operacion,
            id_inscripcion,
            id_estudiante_old,
            id_estudiante_new,
            id_seccion_old,
            id_seccion_new,
            id_estado_old,
            id_estado_new,
            fecha_inscrip_old,
            fecha_inscrip_new
        ) VALUES (
            v_id_auditoria,
            SYS_CONTEXT('USERENV', 'SESSION_USER'),
            SYSDATE,
            v_operacion,
            :OLD.id_inscripcion,
            :OLD.id_estudiante,
            NULL,
            :OLD.id_seccion,
            NULL,
            :OLD.id_estado,
            NULL,
            :OLD.fecha_inscrip,
            NULL
        );
    END IF;

END;
/

/* =========================================================
   BUSQUEDA DE CASO DE PRUEBA

   Objetivo:
   Obtener una inscripcion en estado INSCRITO para cambiarla
   a RETIRADO y activar el trigger de auditoria.
   ========================================================= */

SELECT
    i.id_inscripcion,
    e.nombre_estado
FROM INSCRIPCION i
JOIN ESTADO e
    ON i.id_estado = e.id_estado
WHERE e.nombre_estado = 'INSCRITO'
FETCH FIRST 1 ROW ONLY;

/* =========================================================
   PRUEBA TRIGGER NIVEL DE FILA

   Objetivo:
   Ejecutar un UPDATE sobre INSCRIPCION mediante el
   procedimiento sp_actualizar_estado_inscripcion.

   Resultado esperado:
   Se debe registrar una fila en AUD_INSCRIPCION con:
   - operacion UPDATE
   - id_estado_old = 1
   - id_estado_new = 2
   - usuario
   - fecha
   ========================================================= */

BEGIN
    sp_actualizar_estado_inscripcion(
        p_id_inscripcion  => 1,
        p_id_estado_nuevo => 2
    );
END;
/

/* =========================================================
   VERIFICACION AUDITORIA

   Objetivo:
   Revisar el ultimo registro generado por el trigger
   trg_aud_inscripcion_row.
   ========================================================= */

SELECT *
FROM AUD_INSCRIPCION
ORDER BY id_auditoria DESC;