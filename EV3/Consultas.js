db = db.getSiblingDB("gestion_academica");

// =====================================================
// CONSULTA 1: Listar todos los estudiantes registrados
// Objetivo: verificar los estudiantes cargados en MongoDB.
// =====================================================
print("CONSULTA 1: Todos los estudiantes");
printjson(
  db.estudiantes.find({}, { _id: 0 }).toArray()
);

// =====================================================
// CONSULTA 2: Estudiantes por carrera
// Objetivo: consultar estudiantes asociados a una carrera específica.
// Usa proyección para mostrar solo campos relevantes.
// =====================================================
print("CONSULTA 2: Estudiantes de Psicologia");
printjson(
  db.estudiantes.find(
    { nombre_carrera: "Psicologia" },
    {
      _id: 0,
      id_estudiante: 1,
      pnombre: 1,
      ap_paterno: 1,
      email: 1,
      nombre_carrera: 1
    }
  ).toArray()
);

// =====================================================
// CONSULTA 3: Secciones de un período académico
// Objetivo: buscar secciones dictadas durante un año y semestre.
// =====================================================
print("CONSULTA 3: Secciones del periodo 2026-1");
printjson(
  db.secciones.find(
    { anio: 2026, semestre: 1 },
    { _id: 0 }
  ).toArray()
);

// =====================================================
// CONSULTA 4: Secciones asociadas a un docente
// Objetivo: identificar las secciones impartidas por un docente.
// Usa proyección.
// =====================================================
print("CONSULTA 4: Secciones del docente 15");
printjson(
  db.secciones.find(
    { id_docente: 15 },
    {
      _id: 0,
      id_seccion: 1,
      nombre_asignatura: 1,
      nombre_docente: 1,
      anio: 1,
      semestre: 1
    }
  ).toArray()
);

// =====================================================
// CONSULTA 5: Notas de un estudiante
// Objetivo: consultar las evaluaciones y notas asociadas a un estudiante.
// =====================================================
print("CONSULTA 5: Notas del estudiante 1175");
printjson(
  db.detalle_evaluaciones.find(
    { id_estudiante: 1175 },
    {
      _id: 0,
      nombre_estudiante: 1,
      nombre_asignatura: 1,
      nombre_tipo_ev: 1,
      nota: 1
    }
  ).toArray()
);