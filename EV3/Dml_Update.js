db = db.getSiblingDB("gestion_academica");

// =====================================================
// UPDATE 1: Actualizar correo de un estudiante
// Objetivo: simular la corrección de un correo institucional.
// Colección afectada: estudiantes
// =====================================================

print("\n================ UPDATE 1: CORREO DE ESTUDIANTE ================");

print("\nANTES:");
printjson(
  db.estudiantes.findOne(
    { id_estudiante: 1045 },
    { _id: 0 }
  )
);

db.estudiantes.updateOne(
  { id_estudiante: 1045 },
  {
    $set: {
      email: "nicolas.martinez.actualizado@alumnos.example.test"
    }
  }
);

print("\nDESPUES:");
printjson(
  db.estudiantes.findOne(
    { id_estudiante: 1045 },
    { _id: 0 }
  )
);


// =====================================================
// UPDATE 2: Cambiar estado de una inscripción
// Objetivo: simular el retiro académico de una inscripción.
// Colección afectada: inscripciones
// =====================================================

print("\n================ UPDATE 2: ESTADO DE INSCRIPCION ================");

print("\nANTES:");
printjson(
  db.inscripciones.findOne(
    { id_inscripcion: 3759 },
    { _id: 0 }
  )
);

db.inscripciones.updateOne(
  { id_inscripcion: 3759 },
  {
    $set: {
      id_estado: 2,
      nombre_estado: "RETIRADO"
    }
  }
);

print("\nDESPUES:");
printjson(
  db.inscripciones.findOne(
    { id_inscripcion: 3759 },
    { _id: 0 }
  )
);


// =====================================================
// UPDATE 3: Modificar nota de una evaluación
// Objetivo: simular la corrección de una nota registrada.
// Colección afectada: detalle_evaluaciones
// =====================================================

print("\n================ UPDATE 3: NOTA DE EVALUACION ================");

print("\nANTES:");
printjson(
  db.detalle_evaluaciones.findOne(
    { id_detalle: 16291 },
    { _id: 0 }
  )
);

db.detalle_evaluaciones.updateOne(
  { id_detalle: 16291 },
  {
    $set: {
      nota: 4.10
    }
  }
);

print("\nDESPUES:");
printjson(
  db.detalle_evaluaciones.findOne(
    { id_detalle: 16291 },
    { _id: 0 }
  )
);