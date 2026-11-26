/* =========================================================
   MODELO NORMALIZADO - SISTEMA DE GESTION ACADEMICA
   Oracle SQL
   ========================================================= */

DROP TABLE DET_EVALUACION CASCADE CONSTRAINTS;
DROP TABLE EVALUACION CASCADE CONSTRAINTS;
DROP TABLE INSCRIPCION CASCADE CONSTRAINTS;
DROP TABLE ESTADO CASCADE CONSTRAINTS;
DROP TABLE SECCION CASCADE CONSTRAINTS;
DROP TABLE SALA CASCADE CONSTRAINTS;
DROP TABLE ASIGNATURA CASCADE CONSTRAINTS;
DROP TABLE ESTUDIANTE CASCADE CONSTRAINTS;
DROP TABLE DOCENTE CASCADE CONSTRAINTS;
DROP TABLE PERSONA CASCADE CONSTRAINTS;
DROP TABLE CARRERA CASCADE CONSTRAINTS;
DROP TABLE FACULTAD CASCADE CONSTRAINTS;
DROP TABLE PERIODO_ACAD CASCADE CONSTRAINTS;
DROP TABLE TIP_EVALUACION CASCADE CONSTRAINTS;
DROP TABLE GRUPO_EVALUACION CASCADE CONSTRAINTS;

/* =========================
   FACULTAD
   ========================= */

CREATE TABLE FACULTAD (
    id_facultad      NUMBER(10),
    nombre_facultad  VARCHAR2(100) NOT NULL,

    CONSTRAINT pk_facultad PRIMARY KEY (id_facultad),
    CONSTRAINT uq_facultad_nombre UNIQUE (nombre_facultad)
);

/* =========================
   CARRERA
   ========================= */

CREATE TABLE CARRERA (
    id_carrera   NUMBER(10),
    id_facultad  NUMBER(10) NOT NULL,
    nombre_carr  VARCHAR2(100) NOT NULL,

    CONSTRAINT pk_carrera PRIMARY KEY (id_carrera),

    CONSTRAINT uq_carrera_fac_nombre UNIQUE (
        id_facultad,
        nombre_carr
    ),

    CONSTRAINT fk_carrera_facultad FOREIGN KEY (id_facultad)
        REFERENCES FACULTAD(id_facultad)
);

/* =========================
   PERSONA - SUPERTIPO
   ========================= */

CREATE TABLE PERSONA (
    id_persona  NUMBER(10),
    pnombre     VARCHAR2(40)  NOT NULL,
    snombre     VARCHAR2(40),
    ap_paterno  VARCHAR2(40)  NOT NULL,
    ap_materno  VARCHAR2(40)  NOT NULL,
    rut         VARCHAR2(12)  NOT NULL,
    email       VARCHAR2(100) NOT NULL,
    telefono    VARCHAR2(20),

    CONSTRAINT pk_persona PRIMARY KEY (id_persona),
    CONSTRAINT uq_persona_rut UNIQUE (rut),
    CONSTRAINT uq_persona_email UNIQUE (email)
);

/* =========================
   DOCENTE - SUBTIPO
   ========================= */

CREATE TABLE DOCENTE (
    id_docente NUMBER(10),

    CONSTRAINT pk_docente PRIMARY KEY (id_docente),

    CONSTRAINT fk_docente_persona FOREIGN KEY (id_docente)
        REFERENCES PERSONA(id_persona)
);

/* =========================
   ESTUDIANTE - SUBTIPO
   ========================= */

CREATE TABLE ESTUDIANTE (
    id_estudiante NUMBER(10),
    id_carrera    NUMBER(10) NOT NULL,
    anio_ingreso  NUMBER(4)  NOT NULL,

    CONSTRAINT pk_estudiante PRIMARY KEY (id_estudiante),

    CONSTRAINT fk_estudiante_persona FOREIGN KEY (id_estudiante)
        REFERENCES PERSONA(id_persona),

    CONSTRAINT fk_est_carrera FOREIGN KEY (id_carrera)
        REFERENCES CARRERA(id_carrera),

    CONSTRAINT ck_est_anio_ingreso CHECK (
        anio_ingreso >= 2020
    )
);

/* =========================
   PERIODO ACADEMICO
   ========================= */

CREATE TABLE PERIODO_ACAD (
    id_periodo  NUMBER(10),
    anio        NUMBER(4) NOT NULL,
    semestre    NUMBER(1) NOT NULL,

    CONSTRAINT pk_periodo PRIMARY KEY (id_periodo),

    CONSTRAINT uq_periodo_anio_sem UNIQUE (
        anio,
        semestre
    ),

    CONSTRAINT ck_periodo_sem CHECK (
        semestre IN (1,2)
    )
);

/* =========================
   ASIGNATURA
   ========================= */

CREATE TABLE ASIGNATURA (
    id_asignatura     NUMBER(10),
    id_carrera        NUMBER(10) NOT NULL,
    nombre_asig       VARCHAR2(100) NOT NULL,
    creditos          NUMBER(2) NOT NULL,
    semestre_malla    NUMBER(2) NOT NULL,
    semestre_dictado  NUMBER(1) NOT NULL,

    CONSTRAINT pk_asignatura PRIMARY KEY (id_asignatura),

    CONSTRAINT uq_asig_carrera_nombre UNIQUE (
        id_carrera,
        nombre_asig
    ),

    CONSTRAINT fk_asig_carrera FOREIGN KEY (id_carrera)
        REFERENCES CARRERA(id_carrera),

    CONSTRAINT ck_asig_creditos CHECK (
        creditos > 0
    ),

    CONSTRAINT ck_asig_sem_malla CHECK (
        semestre_malla BETWEEN 1 AND 8
    ),

    CONSTRAINT ck_asig_sem_dictado CHECK (
        semestre_dictado IN (1,2)
    )
);

/* =========================
   SALA
   ========================= */

CREATE TABLE SALA (
    id_sala      NUMBER(10),
    nombre_sala  VARCHAR2(20) NOT NULL,
    capacidad    NUMBER(2) NOT NULL,

    CONSTRAINT pk_sala PRIMARY KEY (id_sala),
    CONSTRAINT uq_sala_nombre UNIQUE (nombre_sala),

    CONSTRAINT ck_sala_capacidad CHECK (
        capacidad > 0
    )
);

/* =========================
   SECCION
   ========================= */

CREATE TABLE SECCION (
    id_seccion     NUMBER(10),
    id_asignatura  NUMBER(10) NOT NULL,
    id_docente     NUMBER(10) NOT NULL,
    id_periodo     NUMBER(10) NOT NULL,
    id_sala        NUMBER(10) NOT NULL,
    num_seccion    VARCHAR2(3) NOT NULL,

    CONSTRAINT pk_seccion PRIMARY KEY (id_seccion),

    CONSTRAINT uq_seccion_asig_per_num UNIQUE (
        id_asignatura,
        id_periodo,
        num_seccion
    ),

    CONSTRAINT fk_sec_asignatura FOREIGN KEY (id_asignatura)
        REFERENCES ASIGNATURA(id_asignatura),

    CONSTRAINT fk_sec_docente FOREIGN KEY (id_docente)
        REFERENCES DOCENTE(id_docente),

    CONSTRAINT fk_sec_periodo FOREIGN KEY (id_periodo)
        REFERENCES PERIODO_ACAD(id_periodo),

    CONSTRAINT fk_sec_sala FOREIGN KEY (id_sala)
        REFERENCES SALA(id_sala)
);

/* =========================
   ESTADO
   ========================= */

CREATE TABLE ESTADO (
    id_estado      NUMBER(10),
    nombre_estado  VARCHAR2(20) NOT NULL,

    CONSTRAINT pk_estado PRIMARY KEY (id_estado),
    CONSTRAINT uq_estado_nombre UNIQUE (nombre_estado)
);

/* =========================
   INSCRIPCION
   ========================= */

CREATE TABLE INSCRIPCION (
    id_inscripcion  NUMBER(10),
    id_estudiante   NUMBER(10) NOT NULL,
    id_seccion      NUMBER(10) NOT NULL,
    id_estado       NUMBER(10) NOT NULL,
    fecha_inscrip   DATE NOT NULL,

    CONSTRAINT pk_inscripcion PRIMARY KEY (id_inscripcion),

    CONSTRAINT uq_ins_est_sec UNIQUE (
        id_estudiante,
        id_seccion
    ),

    CONSTRAINT fk_ins_estudiante FOREIGN KEY (id_estudiante)
        REFERENCES ESTUDIANTE(id_estudiante),

    CONSTRAINT fk_ins_seccion FOREIGN KEY (id_seccion)
        REFERENCES SECCION(id_seccion),

    CONSTRAINT fk_ins_estado FOREIGN KEY (id_estado)
        REFERENCES ESTADO(id_estado)
);

/* =========================
   GRUPO DE EVALUACION
   ========================= */

CREATE TABLE GRUPO_EVALUACION (
    id_grupo          NUMBER(10),
    nombre_grupo      VARCHAR2(30) NOT NULL,
    ponderacion_final NUMBER(5,2)  NOT NULL,

    CONSTRAINT pk_grupo_eval PRIMARY KEY (id_grupo),
    CONSTRAINT uq_grupo_eval_nombre UNIQUE (nombre_grupo),

    CONSTRAINT ck_grupo_eval_pond CHECK (
        ponderacion_final > 0
        AND ponderacion_final <= 100
    )
);

/* =========================
   TIPO DE EVALUACION
   ========================= */

CREATE TABLE TIP_EVALUACION (
    id_tipo          NUMBER(10),
    id_grupo         NUMBER(10) NOT NULL,
    nombre_tipo_ev   VARCHAR2(30) NOT NULL,
    descripcion_ev   VARCHAR2(200),

    CONSTRAINT pk_tipo_eval PRIMARY KEY (id_tipo),
    CONSTRAINT uq_tipo_eval_nombre UNIQUE (nombre_tipo_ev),

    CONSTRAINT fk_tipo_eval_grupo FOREIGN KEY (id_grupo)
        REFERENCES GRUPO_EVALUACION(id_grupo)
);

/* =========================
   EVALUACION
   ========================= */

CREATE TABLE EVALUACION (
    id_evaluacion  NUMBER(10),
    id_seccion     NUMBER(10) NOT NULL,
    id_tipo        NUMBER(10) NOT NULL,
    ponderacion    NUMBER(5,2) NOT NULL,

    CONSTRAINT pk_evaluacion PRIMARY KEY (id_evaluacion),

    CONSTRAINT uq_eval_sec_tipo UNIQUE (
        id_seccion,
        id_tipo
    ),

    CONSTRAINT fk_eval_seccion FOREIGN KEY (id_seccion)
        REFERENCES SECCION(id_seccion),

    CONSTRAINT fk_eval_tipo FOREIGN KEY (id_tipo)
        REFERENCES TIP_EVALUACION(id_tipo),

    CONSTRAINT ck_eval_ponderacion CHECK (
        ponderacion > 0
        AND ponderacion <= 100
    )
);

/* =========================
   DETALLE DE EVALUACION
   ========================= */

CREATE TABLE DET_EVALUACION (
    id_detalle      NUMBER(10),
    id_evaluacion   NUMBER(10) NOT NULL,
    id_inscripcion  NUMBER(10) NOT NULL,
    nota            NUMBER(3,2) NOT NULL,

    CONSTRAINT pk_det_evaluacion PRIMARY KEY (id_detalle),

    CONSTRAINT uq_det_eval_ins UNIQUE (
        id_evaluacion,
        id_inscripcion
    ),

    CONSTRAINT fk_det_evaluacion FOREIGN KEY (id_evaluacion)
        REFERENCES EVALUACION(id_evaluacion),

    CONSTRAINT fk_det_inscripcion FOREIGN KEY (id_inscripcion)
        REFERENCES INSCRIPCION(id_inscripcion),

    CONSTRAINT ck_det_nota CHECK (
        nota BETWEEN 1 AND 7
    )
);