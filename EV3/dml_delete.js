db = db.getSiblingDB("gestion_academica");

// =====================================================
// DELETE 1: Eliminar carrera de validación
// Objetivo: eliminar una carrera agregada solo para completar datos de prueba.
// Colección afectada: carreras
// =====================================================

print("\n================ DELETE 1: CARRERA DE VALIDACION ================");

print("\nANTES:");
printjson(
  db.carreras.findOne(
    { id_carrera: 10 },
    { _id: 0 }
  )
);

db.carreras.deleteOne({ id_carrera: 10 });

print("\nDESPUES:");
printjson(
  db.carreras.findOne(
    { id_carrera: 10 },
    { _id: 0 }
  )
);


// =====================================================
// DELETE 2: Eliminar asignatura de validación
// Objetivo: eliminar una asignatura agregada solo para completar los 10 documentos.
// Colección afectada: asignaturas
// =====================================================

print("\n================ DELETE 2: ASIGNATURA DE VALIDACION ================");

print("\nANTES:");
printjson(
  db.asignaturas.findOne(
    { id_asignatura: 999 },
    { _id: 0 }
  )
);

db.asignaturas.deleteOne({ id_asignatura: 999 });

print("\nDESPUES:");
printjson(
  db.asignaturas.findOne(
    { id_asignatura: 999 },
    { _id: 0 }
  )
);


// =====================================================
// DELETE 3: Eliminar catálogo académico específico
// Objetivo: eliminar un registro de catálogo utilizado para demostrar eliminación.
// Colección afectada: catalogos_academicos
// =====================================================

print("\n================ DELETE 3: CATALOGO ACADEMICO ================");

print("\nANTES:");
printjson(
  db.catalogos_academicos.findOne(
    { tipo_catalogo: "PERIODO_ACADEMICO", id_catalogo: "4" },
    { _id: 0 }
  )
);

db.catalogos_academicos.deleteOne({
  tipo_catalogo: "PERIODO_ACADEMICO",
  id_catalogo: "4"
});

print("\nDESPUES:");
printjson(
  db.catalogos_academicos.findOne(
    { tipo_catalogo: "PERIODO_ACADEMICO", id_catalogo: "4" },
    { _id: 0 }
  )
);