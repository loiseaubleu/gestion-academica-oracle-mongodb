// # Colección: Inscripciones

// ## Justificación

// La colección **inscripciones** se construyó primero porque representa el núcleo del sistema académico. Cada inscripción relaciona a un estudiante con una sección específica en un período académico determinado.

// A partir de esta colección se pueden identificar:

// * Los estudiantes que participan en el sistema.
// * Las secciones utilizadas.
// * Las asignaturas asociadas a dichas secciones.
// * Los períodos académicos involucrados.
// * Las futuras evaluaciones y notas de cada estudiante.

// Por este motivo, se utilizó como punto de partida para asegurar la consistencia de los datos desnormalizados en MongoDB.

// ## Tablas Oracle utilizadas

// * INSCRIPCION
// * ESTADO
// * ESTUDIANTE
// * PERSONA
// * SECCION
// * ASIGNATURA
// * PERIODO_ACAD

// ## Campos incluidos

// * id_inscripcion
// * fecha_inscrip
// * id_estado
// * nombre_estado
// * id_estudiante
// * nombre_estudiante
// * rut_estudiante
// * email_estudiante
// * id_seccion
// * num_seccion
// * id_asignatura
// * nombre_asignatura
// * id_periodo
// * anio
// * semestre


db = db.getSiblingDB("gestion_academica");

db.inscripciones.deleteMany({});

db.inscripciones.insertMany([
  { id_inscripcion: 3759, fecha_inscrip: "10/03/26", id_estado: 1, nombre_estado: "INSCRITO", id_estudiante: 1268, nombre_estudiante: "Benjamin Maria Torres Herrera", rut_estudiante: "20000268-8", email_estudiante: "estudiante268@alumnos.example.test", id_seccion: 509, num_seccion: "001", id_asignatura: 57, nombre_asignatura: "Contador S5 Ramo 1", id_periodo: 9, anio: 2026, semestre: 1 },
  { id_inscripcion: 4743, fecha_inscrip: "04/03/25", id_estado: 1, nombre_estado: "INSCRITO", id_estudiante: 1378, nombre_estudiante: "Catalina Paz Diaz Morales", rut_estudiante: "20000378-1", email_estudiante: "estudiante378@alumnos.example.test", id_seccion: 401, num_seccion: "001", id_asignatura: 81, nombre_asignatura: "Psicologia S1 Ramo 1", id_periodo: 7, anio: 2025, semestre: 1 },
  { id_inscripcion: 4994, fecha_inscrip: "15/03/26", id_estado: 1, nombre_estado: "INSCRITO", id_estudiante: 1419, nombre_estudiante: "Vicente Ignacio Perez Sepulveda", rut_estudiante: "20000419-6", email_estudiante: "estudiante419@alumnos.example.test", id_seccion: 516, num_seccion: "001", id_asignatura: 70, nombre_asignatura: "Enfermeria S3 Ramo 2", id_periodo: 9, anio: 2026, semestre: 1 },
  { id_inscripcion: 2475, fecha_inscrip: "01/08/24", id_estado: 1, nombre_estado: "INSCRITO", id_estudiante: 1163, nombre_estudiante: "Diego Alejandro Morales Torres", rut_estudiante: "20000163-2", email_estudiante: "estudiante163@alumnos.example.test", id_seccion: 292, num_seccion: "001", id_asignatura: 7, nombre_asignatura: "Informatica S4 Ramo 1", id_periodo: 6, anio: 2024, semestre: 2 },
  { id_inscripcion: 3591, fecha_inscrip: "07/03/24", id_estado: 1, nombre_estado: "INSCRITO", id_estudiante: 1252, nombre_estudiante: "Daniela Camila Molina Rojas", rut_estudiante: "20000252-1", email_estudiante: "estudiante252@alumnos.example.test", id_seccion: 281, num_seccion: "001", id_asignatura: 81, nombre_asignatura: "Psicologia S1 Ramo 1", id_periodo: 5, anio: 2024, semestre: 1 },
  { id_inscripcion: 860, fecha_inscrip: "06/08/24", id_estado: 1, nombre_estado: "INSCRITO", id_estudiante: 1054, nombre_estudiante: "Paula Constanza Navarro Perez", rut_estudiante: "20000054-1", email_estudiante: "estudiante54@alumnos.example.test", id_seccion: 356, num_seccion: "001", id_asignatura: 92, nombre_asignatura: "Psicologia S6 Ramo 2", id_periodo: 6, anio: 2024, semestre: 2 },
  { id_inscripcion: 712, fecha_inscrip: "08/08/23", id_estado: 1, nombre_estado: "INSCRITO", id_estudiante: 1045, nombre_estudiante: "Nicolas Tomas Martinez Castro", rut_estudiante: "20000045-1", email_estudiante: "estudiante45@alumnos.example.test", id_seccion: 197, num_seccion: "001", id_asignatura: 40, nombre_asignatura: "Administracion S4 Ramo 2", id_periodo: 4, anio: 2023, semestre: 2 },
  { id_inscripcion: 5259, fecha_inscrip: "10/03/26", id_estado: 1, nombre_estado: "INSCRITO", id_estudiante: 1490, nombre_estudiante: "Constanza Javiera Castro Gonzalez", rut_estudiante: "20000490-5", email_estudiante: "estudiante490@alumnos.example.test", id_seccion: 505, num_seccion: "001", id_asignatura: 49, nombre_asignatura: "Contador S1 Ramo 1", id_periodo: 9, anio: 2026, semestre: 1 },
  { id_inscripcion: 1479, fecha_inscrip: "10/08/23", id_estado: 1, nombre_estado: "INSCRITO", id_estudiante: 1093, nombre_estudiante: "Tomas Daniel Herrera Diaz", rut_estudiante: "20000093-4", email_estudiante: "estudiante93@alumnos.example.test", id_seccion: 196, num_seccion: "001", id_asignatura: 39, nombre_asignatura: "Administracion S4 Ramo 1", id_periodo: 4, anio: 2023, semestre: 2 }
]);

db.inscripciones.insertOne({
  id_inscripcion: 2645,
  fecha_inscrip: "06/03/25",
  id_estado: 1,
  nombre_estado: "INSCRITO",
  id_estudiante: 1175,
  nombre_estudiante: "Sebastian Emilia Gonzalez Soto",
  rut_estudiante: "20000175-5",
  email_estudiante: "estudiante175@alumnos.example.test",
  id_seccion: 365,
  num_seccion: "001",
  id_asignatura: 9,
  nombre_asignatura: "Informatica S5 Ramo 1",
  id_periodo: 7,
  anio: 2025,
  semestre: 1
});

print("Inscripciones insertadas:");
printjson(db.inscripciones.find({}, { _id: 0 }).toArray());

// # Colección: Estudiantes

// ## Justificación

// La colección estudiantes se generó a partir de los estudiantes identificados en la colección de inscripciones.

// De esta manera se asegura que todos los estudiantes almacenados poseen al menos una inscripción válida dentro del sistema académico, manteniendo la consistencia de los datos desnormalizados.

// ## Tablas Oracle utilizadas

// * ESTUDIANTE
// * PERSONA
// * CARRERA
// * FACULTAD

// ## Campos incluidos

// * id_estudiante
// * id_persona
// * pnombre
// * snombre
// * ap_paterno
// * ap_materno
// * rut
// * email
// * telefono
// * anio_ingreso
// * id_carrera
// * nombre_carrera
// * id_facultad
// * nombre_facultad

db = db.getSiblingDB("gestion_academica");

db.estudiantes.deleteMany({});

db.estudiantes.insertMany([
  { id_estudiante: 1045, id_persona: 1045, pnombre: "Nicolas", snombre: "Tomas", ap_paterno: "Martinez", ap_materno: "Castro", rut: "20000045-1", email: "estudiante45@alumnos.example.test", telefono: "+56980000045", anio_ingreso: 2022, id_carrera: 3, nombre_carrera: "Administracion de Empresas", id_facultad: 2, nombre_facultad: "Negocios" },
  { id_estudiante: 1054, id_persona: 1054, pnombre: "Paula", snombre: "Constanza", ap_paterno: "Navarro", ap_materno: "Perez", rut: "20000054-1", email: "estudiante54@alumnos.example.test", telefono: "+56980000054", anio_ingreso: 2022, id_carrera: 6, nombre_carrera: "Psicologia", id_facultad: 4, nombre_facultad: "Ciencias Sociales" },
  { id_estudiante: 1093, id_persona: 1093, pnombre: "Tomas", snombre: "Daniel", ap_paterno: "Herrera", ap_materno: "Diaz", rut: "20000093-4", email: "estudiante93@alumnos.example.test", telefono: "+56980000093", anio_ingreso: 2022, id_carrera: 3, nombre_carrera: "Administracion de Empresas", id_facultad: 2, nombre_facultad: "Negocios" },
  { id_estudiante: 1163, id_persona: 1163, pnombre: "Diego", snombre: "Alejandro", ap_paterno: "Morales", ap_materno: "Torres", rut: "20000163-2", email: "estudiante163@alumnos.example.test", telefono: "+56980000163", anio_ingreso: 2023, id_carrera: 1, nombre_carrera: "Ingenieria en Informatica", id_facultad: 1, nombre_facultad: "Ingenieria" },
  { id_estudiante: 1175, id_persona: 1175, pnombre: "Sebastian", snombre: "Emilia", ap_paterno: "Gonzalez", ap_materno: "Soto", rut: "20000175-5", email: "estudiante175@alumnos.example.test", telefono: "+56980000175", anio_ingreso: 2023, id_carrera: 1, nombre_carrera: "Ingenieria en Informatica", id_facultad: 1, nombre_facultad: "Ingenieria" },
  { id_estudiante: 1252, id_persona: 1252, pnombre: "Daniela", snombre: "Camila", ap_paterno: "Molina", ap_materno: "Rojas", rut: "20000252-1", email: "estudiante252@alumnos.example.test", telefono: "+56980000252", anio_ingreso: 2024, id_carrera: 6, nombre_carrera: "Psicologia", id_facultad: 4, nombre_facultad: "Ciencias Sociales" },
  { id_estudiante: 1268, id_persona: 1268, pnombre: "Benjamin", snombre: "Maria", ap_paterno: "Torres", ap_materno: "Herrera", rut: "20000268-8", email: "estudiante268@alumnos.example.test", telefono: "+56980000268", anio_ingreso: 2024, id_carrera: 4, nombre_carrera: "Contador Auditor", id_facultad: 2, nombre_facultad: "Negocios" },
  { id_estudiante: 1378, id_persona: 1378, pnombre: "Catalina", snombre: "Paz", ap_paterno: "Diaz", ap_materno: "Morales", rut: "20000378-1", email: "estudiante378@alumnos.example.test", telefono: "+56980000378", anio_ingreso: 2025, id_carrera: 6, nombre_carrera: "Psicologia", id_facultad: 4, nombre_facultad: "Ciencias Sociales" },
  { id_estudiante: 1419, id_persona: 1419, pnombre: "Vicente", snombre: "Ignacio", ap_paterno: "Perez", ap_materno: "Sepulveda", rut: "20000419-6", email: "estudiante419@alumnos.example.test", telefono: "+56980000419", anio_ingreso: 2025, id_carrera: 5, nombre_carrera: "Enfermeria", id_facultad: 3, nombre_facultad: "Salud" }
]);

db.estudiantes.insertOne({
  id_estudiante: 1490,
  id_persona: 1490,
  pnombre: "Constanza",
  snombre: "Javiera",
  ap_paterno: "Castro",
  ap_materno: "Gonzalez",
  rut: "20000490-5",
  email: "estudiante490@alumnos.example.test",
  telefono: "+56980000490",
  anio_ingreso: 2026,
  id_carrera: 4,
  nombre_carrera: "Contador Auditor",
  id_facultad: 2,
  nombre_facultad: "Negocios"
});

print("Estudiantes insertados:");
printjson(db.estudiantes.find({}, { _id: 0 }).toArray());

// # Colección: Secciones

// ## Justificación

// La colección **secciones** se construyó a partir de las secciones identificadas en la colección de inscripciones.

// Cada inscripción registra la participación de un estudiante en una sección específica. Por este motivo, una vez obtenidas las inscripciones, se identificaron las secciones asociadas para mantener la consistencia entre los datos almacenados en MongoDB.

// Esta colección concentra información académica relevante para cada sección, incorporando datos de asignaturas, docentes, períodos académicos y salas, reduciendo la necesidad de realizar consultas complejas entre múltiples colecciones.

// ## Tablas Oracle utilizadas

// * SECCION
// * ASIGNATURA
// * DOCENTE
// * PERSONA
// * PERIODO_ACAD
// * SALA

// ## Campos incluidos

// * id_seccion
// * num_seccion
// * id_asignatura
// * nombre_asignatura
// * creditos
// * semestre_malla
// * semestre_dictado
// * id_docente
// * nombre_docente
// * email_docente
// * id_periodo
// * anio
// * semestre
// * id_sala
// * nombre_sala
// * capacidad

// ## Relación con otras colecciones

// La colección secciones se relaciona directamente con:

// * inscripciones
// * asignaturas
// * docentes
// * catalogos_academicos

// Su información permite identificar qué asignatura se dicta, quién la imparte, en qué período se ofrece y dónde se realiza.

db = db.getSiblingDB("gestion_academica");

db.secciones.deleteMany({});

db.secciones.insertMany([
  { id_seccion: 196, num_seccion: "001", id_asignatura: 39, nombre_asignatura: "Administracion S4 Ramo 1", creditos: 5, semestre_malla: 4, semestre_dictado: 2, id_docente: 21, nombre_docente: "Juan Belen Soto Martinez", email_docente: "docente21@uni.example.test", id_periodo: 4, anio: 2023, semestre: 2, id_sala: 6, nombre_sala: "B-106", capacidad: 25 },
  { id_seccion: 197, num_seccion: "001", id_asignatura: 40, nombre_asignatura: "Administracion S4 Ramo 2", creditos: 4, semestre_malla: 4, semestre_dictado: 2, id_docente: 22, nombre_docente: "Camila Jose Contreras Araya", email_docente: "docente22@uni.example.test", id_periodo: 4, anio: 2023, semestre: 2, id_sala: 7, nombre_sala: "C-301", capacidad: 30 },
  { id_seccion: 281, num_seccion: "001", id_asignatura: 81, nombre_asignatura: "Psicologia S1 Ramo 1", creditos: 5, semestre_malla: 1, semestre_dictado: 1, id_docente: 1, nombre_docente: "Juan Belen Soto Martinez", email_docente: "docente1@uni.example.test", id_periodo: 5, anio: 2024, semestre: 1, id_sala: 1, nombre_sala: "LAB-1", capacidad: 30 },
  { id_seccion: 292, num_seccion: "001", id_asignatura: 7, nombre_asignatura: "Informatica S4 Ramo 1", creditos: 5, semestre_malla: 4, semestre_dictado: 2, id_docente: 12, nombre_docente: "Daniela Vicente Vargas Munoz", email_docente: "docente12@uni.example.test", id_periodo: 6, anio: 2024, semestre: 2, id_sala: 2, nombre_sala: "LAB-2", capacidad: 30 },
  { id_seccion: 356, num_seccion: "001", id_asignatura: 92, nombre_asignatura: "Psicologia S6 Ramo 2", creditos: 4, semestre_malla: 6, semestre_dictado: 2, id_docente: 6, nombre_docente: "Fernanda Tomas Martinez Castro", email_docente: "docente6@uni.example.test", id_periodo: 6, anio: 2024, semestre: 2, id_sala: 6, nombre_sala: "B-106", capacidad: 25 },
  { id_seccion: 365, num_seccion: "001", id_asignatura: 9, nombre_asignatura: "Informatica S5 Ramo 1", creditos: 5, semestre_malla: 5, semestre_dictado: 1, id_docente: 15, nombre_docente: "Sebastian Constanza Navarro Perez", email_docente: "docente15@uni.example.test", id_periodo: 7, anio: 2025, semestre: 1, id_sala: 5, nombre_sala: "B-105", capacidad: 25 },
  { id_seccion: 401, num_seccion: "001", id_asignatura: 81, nombre_asignatura: "Psicologia S1 Ramo 1", creditos: 5, semestre_malla: 1, semestre_dictado: 1, id_docente: 16, nombre_docente: "Antonia Emilia Gonzalez Soto", email_docente: "docente16@uni.example.test", id_periodo: 7, anio: 2025, semestre: 1, id_sala: 1, nombre_sala: "LAB-1", capacidad: 30 },
  { id_seccion: 505, num_seccion: "001", id_asignatura: 49, nombre_asignatura: "Contador S1 Ramo 1", creditos: 5, semestre_malla: 1, semestre_dictado: 1, id_docente: 15, nombre_docente: "Sebastian Constanza Navarro Perez", email_docente: "docente15@uni.example.test", id_periodo: 9, anio: 2026, semestre: 1, id_sala: 5, nombre_sala: "B-105", capacidad: 25 },
  { id_seccion: 509, num_seccion: "001", id_asignatura: 57, nombre_asignatura: "Contador S5 Ramo 1", creditos: 5, semestre_malla: 5, semestre_dictado: 1, id_docente: 19, nombre_docente: "Vicente Paz Diaz Morales", email_docente: "docente19@uni.example.test", id_periodo: 9, anio: 2026, semestre: 1, id_sala: 9, nombre_sala: "D-204", capacidad: 24 }
]);

db.secciones.insertOne({
  id_seccion: 516,
  num_seccion: "001",
  id_asignatura: 70,
  nombre_asignatura: "Enfermeria S3 Ramo 2",
  creditos: 4,
  semestre_malla: 3,
  semestre_dictado: 1,
  id_docente: 26,
  nombre_docente: "Fernanda Tomas Martinez Castro",
  email_docente: "docente26@uni.example.test",
  id_periodo: 9,
  anio: 2026,
  semestre: 1,
  id_sala: 6,
  nombre_sala: "B-106",
  capacidad: 25
});

print("Secciones insertadas:");
printjson(db.secciones.find({}, { _id: 0 }).toArray());


// # Colección: Asignaturas

// ## Justificación

// La colección asignaturas se construyó a partir de las asignaturas identificadas en las secciones utilizadas por las inscripciones seleccionadas.

// De esta forma, únicamente se almacenan asignaturas que participan efectivamente en el conjunto de datos utilizado para la desnormalización, manteniendo consistencia entre estudiantes, secciones, evaluaciones y notas.

// La colección incorpora información académica propia de cada asignatura junto con los datos de la carrera y facultad a la que pertenece.

// ## Tablas Oracle utilizadas

// * ASIGNATURA
// * CARRERA
// * FACULTAD

// ## Campos incluidos

// * id_asignatura
// * nombre_asignatura
// * creditos
// * semestre_malla
// * semestre_dictado
// * id_carrera
// * nombre_carrera
// * id_facultad
// * nombre_facultad

// ## Relación con otras colecciones

// La colección asignaturas se relaciona con:

// * secciones
// * carreras
// * evaluaciones

// Cada asignatura puede estar asociada a múltiples secciones y múltiples evaluaciones dentro del sistema académico.

db = db.getSiblingDB("gestion_academica");

db.asignaturas.deleteMany({});

db.asignaturas.insertMany([
  { id_asignatura: 7, nombre_asignatura: "Informatica S4 Ramo 1", creditos: 5, semestre_malla: 4, semestre_dictado: 2, id_carrera: 1, nombre_carrera: "Ingenieria en Informatica", id_facultad: 1, nombre_facultad: "Ingenieria" },
  { id_asignatura: 9, nombre_asignatura: "Informatica S5 Ramo 1", creditos: 5, semestre_malla: 5, semestre_dictado: 1, id_carrera: 1, nombre_carrera: "Ingenieria en Informatica", id_facultad: 1, nombre_facultad: "Ingenieria" },
  { id_asignatura: 39, nombre_asignatura: "Administracion S4 Ramo 1", creditos: 5, semestre_malla: 4, semestre_dictado: 2, id_carrera: 3, nombre_carrera: "Administracion de Empresas", id_facultad: 2, nombre_facultad: "Negocios" },
  { id_asignatura: 40, nombre_asignatura: "Administracion S4 Ramo 2", creditos: 4, semestre_malla: 4, semestre_dictado: 2, id_carrera: 3, nombre_carrera: "Administracion de Empresas", id_facultad: 2, nombre_facultad: "Negocios" },
  { id_asignatura: 49, nombre_asignatura: "Contador S1 Ramo 1", creditos: 5, semestre_malla: 1, semestre_dictado: 1, id_carrera: 4, nombre_carrera: "Contador Auditor", id_facultad: 2, nombre_facultad: "Negocios" },
  { id_asignatura: 57, nombre_asignatura: "Contador S5 Ramo 1", creditos: 5, semestre_malla: 5, semestre_dictado: 1, id_carrera: 4, nombre_carrera: "Contador Auditor", id_facultad: 2, nombre_facultad: "Negocios" },
  { id_asignatura: 70, nombre_asignatura: "Enfermeria S3 Ramo 2", creditos: 4, semestre_malla: 3, semestre_dictado: 1, id_carrera: 5, nombre_carrera: "Enfermeria", id_facultad: 3, nombre_facultad: "Salud" },
  { id_asignatura: 81, nombre_asignatura: "Psicologia S1 Ramo 1", creditos: 5, semestre_malla: 1, semestre_dictado: 1, id_carrera: 6, nombre_carrera: "Psicologia", id_facultad: 4, nombre_facultad: "Ciencias Sociales" },
  { id_asignatura: 92, nombre_asignatura: "Psicologia S6 Ramo 2", creditos: 4, semestre_malla: 6, semestre_dictado: 2, id_carrera: 6, nombre_carrera: "Psicologia", id_facultad: 4, nombre_facultad: "Ciencias Sociales" }
]);

db.asignaturas.insertOne({
  id_asignatura: 999,
  nombre_asignatura: "Asignatura de Validacion",
  creditos: 4,
  semestre_malla: 1,
  semestre_dictado: 1,
  id_carrera: 1,
  nombre_carrera: "Ingenieria en Informatica",
  id_facultad: 1,
  nombre_facultad: "Ingenieria"
});

print("Asignaturas insertadas:");
printjson(db.asignaturas.find({}, { _id: 0 }).toArray());


// # Colección: Docentes

// ## Justificación

// La colección docentes se construyó a partir de los docentes asociados a las secciones utilizadas por las inscripciones seleccionadas.

// Esto permite mantener consistencia entre inscripciones, secciones, asignaturas y docentes, ya que cada docente almacenado participa en al menos una sección del conjunto de datos utilizado.

// ## Tablas Oracle utilizadas

// * DOCENTE
// * PERSONA

// ## Campos incluidos

// * id_docente
// * id_persona
// * pnombre
// * snombre
// * ap_paterno
// * ap_materno
// * rut
// * email
// * telefono

db = db.getSiblingDB("gestion_academica");

db.docentes.deleteMany({});

db.docentes.insertMany([
  { id_docente: 1, id_persona: 1, pnombre: "Juan", snombre: "Belen", ap_paterno: "Soto", ap_materno: "Martinez", rut: "10000001-2", email: "docente1@uni.example.test", telefono: "+56970000001" },
  { id_docente: 2, id_persona: 2, pnombre: "Camila", snombre: "Jose", ap_paterno: "Contreras", ap_materno: "Araya", rut: "10000002-3", email: "docente2@uni.example.test", telefono: "+56970000002" },
  { id_docente: 6, id_persona: 6, pnombre: "Fernanda", snombre: "Tomas", ap_paterno: "Martinez", ap_materno: "Castro", rut: "10000006-7", email: "docente6@uni.example.test", telefono: "+56970000006" },
  { id_docente: 12, id_persona: 12, pnombre: "Daniela", snombre: "Vicente", ap_paterno: "Vargas", ap_materno: "Munoz", rut: "10000012-4", email: "docente12@uni.example.test", telefono: "+56970000012" },
  { id_docente: 15, id_persona: 15, pnombre: "Sebastian", snombre: "Constanza", ap_paterno: "Navarro", ap_materno: "Perez", rut: "10000015-7", email: "docente15@uni.example.test", telefono: "+56970000015" },
  { id_docente: 16, id_persona: 16, pnombre: "Antonia", snombre: "Emilia", ap_paterno: "Gonzalez", ap_materno: "Soto", rut: "10000016-8", email: "docente16@uni.example.test", telefono: "+56970000016" },
  { id_docente: 19, id_persona: 19, pnombre: "Vicente", snombre: "Paz", ap_paterno: "Diaz", ap_materno: "Morales", rut: "10000019-2", email: "docente19@uni.example.test", telefono: "+56970000019" },
  { id_docente: 21, id_persona: 21, pnombre: "Juan", snombre: "Belen", ap_paterno: "Soto", ap_materno: "Martinez", rut: "10000021-4", email: "docente21@uni.example.test", telefono: "+56970000021" },
  { id_docente: 22, id_persona: 22, pnombre: "Camila", snombre: "Jose", ap_paterno: "Contreras", ap_materno: "Araya", rut: "10000022-K", email: "docente22@uni.example.test", telefono: "+56970000022" }
]);

db.docentes.insertOne({
  id_docente: 26,
  id_persona: 26,
  pnombre: "Fernanda",
  snombre: "Tomas",
  ap_paterno: "Martinez",
  ap_materno: "Castro",
  rut: "10000026-9",
  email: "docente26@uni.example.test",
  telefono: "+56970000026"
});

print("Docentes insertados:");
printjson(db.docentes.find({}, { _id: 0 }).toArray());

// # Colección: Carreras

// ## Justificación

// La colección carreras se construyó utilizando la información académica obtenida desde Oracle, incorporando las carreras asociadas a estudiantes y asignaturas presentes en las colecciones previamente generadas.

// La base de datos de origen contiene únicamente seis carreras académicas. Debido a que la pauta de evaluación solicita un mínimo de diez documentos por colección, se incorporaron cuatro registros adicionales de carácter demostrativo para completar la cantidad requerida.

// Estos registros complementarios fueron agregados exclusivamente con fines académicos y no afectan la consistencia de las relaciones principales del modelo desnormalizado.

// ## Tablas Oracle utilizadas

// * CARRERA
// * FACULTAD

// ## Campos incluidos

// * id_carrera
// * nombre_carrera
// * id_facultad
// * nombre_facultad

db = db.getSiblingDB("gestion_academica");

db.carreras.deleteMany({});

db.carreras.insertMany([
  { id_carrera: 1, nombre_carrera: "Ingenieria en Informatica", id_facultad: 1, nombre_facultad: "Ingenieria" },
  { id_carrera: 2, nombre_carrera: "Ingenieria Industrial", id_facultad: 1, nombre_facultad: "Ingenieria" },
  { id_carrera: 3, nombre_carrera: "Administracion de Empresas", id_facultad: 2, nombre_facultad: "Negocios" },
  { id_carrera: 4, nombre_carrera: "Contador Auditor", id_facultad: 2, nombre_facultad: "Negocios" },
  { id_carrera: 5, nombre_carrera: "Enfermeria", id_facultad: 3, nombre_facultad: "Salud" },
  { id_carrera: 6, nombre_carrera: "Psicologia", id_facultad: 4, nombre_facultad: "Ciencias Sociales" },
  { id_carrera: 7, nombre_carrera: "Analisis de Datos", id_facultad: 1, nombre_facultad: "Ingenieria" },
  { id_carrera: 8, nombre_carrera: "Ciberseguridad", id_facultad: 1, nombre_facultad: "Ingenieria" },
  { id_carrera: 9, nombre_carrera: "Marketing Digital", id_facultad: 2, nombre_facultad: "Negocios" }
]);

db.carreras.insertOne({
  id_carrera: 10,
  nombre_carrera: "Gestion de Proyectos",
  id_facultad: 2,
  nombre_facultad: "Negocios"
});

print("Carreras insertadas:");
printjson(db.carreras.find({}, { _id: 0 }).toArray());


// # Colección: Evaluaciones

// ## Justificación

// La colección evaluaciones se construyó a partir de las secciones previamente identificadas en las inscripciones.

// Cada sección posee un conjunto de evaluaciones asociadas que permiten medir el desempeño académico de los estudiantes durante el período lectivo. Para facilitar las consultas en MongoDB, se incorporó información proveniente de los tipos de evaluación y grupos de evaluación, evitando la necesidad de realizar múltiples búsquedas posteriores.

// Esta colección representa la estructura evaluativa de cada sección y sirve como base para el registro de las calificaciones almacenadas en la colección detalle_evaluaciones.

// ## Tablas Oracle utilizadas

// * EVALUACION
// * TIP_EVALUACION
// * GRUPO_EVALUACION
// * SECCION

// ## Campos incluidos

// * id_evaluacion
// * id_seccion
// * num_seccion
// * id_tipo
// * nombre_tipo_ev
// * descripcion_ev
// * ponderacion
// * id_grupo
// * nombre_grupo
// * ponderacion_final

// ## Relación con otras colecciones

// La colección evaluaciones se relaciona directamente con:

// * secciones
// * detalle_evaluaciones
// * catalogos_academicos

// Su información permite identificar qué evaluaciones existen para cada sección, el tipo de evaluación correspondiente y la ponderación utilizada para el cálculo de las notas finales.

db = db.getSiblingDB("gestion_academica");

db.evaluaciones.deleteMany({});

db.evaluaciones.insertMany([
  { id_evaluacion: 781, id_seccion: 196, num_seccion: "001", id_tipo: 1, nombre_tipo_ev: "EV1", descripcion_ev: "Evaluacion parcial 1", ponderacion: 25, id_grupo: 1, nombre_grupo: "PARCIALES", ponderacion_final: 60 },
  { id_evaluacion: 782, id_seccion: 196, num_seccion: "001", id_tipo: 2, nombre_tipo_ev: "EV2", descripcion_ev: "Evaluacion parcial 2", ponderacion: 40, id_grupo: 1, nombre_grupo: "PARCIALES", ponderacion_final: 60 },
  { id_evaluacion: 783, id_seccion: 196, num_seccion: "001", id_tipo: 3, nombre_tipo_ev: "EV3", descripcion_ev: "Evaluacion parcial 3", ponderacion: 35, id_grupo: 1, nombre_grupo: "PARCIALES", ponderacion_final: 60 },
  { id_evaluacion: 784, id_seccion: 196, num_seccion: "001", id_tipo: 4, nombre_tipo_ev: "ET", descripcion_ev: "Evaluacion transversal final", ponderacion: 100, id_grupo: 2, nombre_grupo: "EXAMEN_FINAL", ponderacion_final: 40 },
  { id_evaluacion: 785, id_seccion: 197, num_seccion: "001", id_tipo: 1, nombre_tipo_ev: "EV1", descripcion_ev: "Evaluacion parcial 1", ponderacion: 25, id_grupo: 1, nombre_grupo: "PARCIALES", ponderacion_final: 60 },
  { id_evaluacion: 786, id_seccion: 197, num_seccion: "001", id_tipo: 2, nombre_tipo_ev: "EV2", descripcion_ev: "Evaluacion parcial 2", ponderacion: 40, id_grupo: 1, nombre_grupo: "PARCIALES", ponderacion_final: 60 },
  { id_evaluacion: 787, id_seccion: 197, num_seccion: "001", id_tipo: 3, nombre_tipo_ev: "EV3", descripcion_ev: "Evaluacion parcial 3", ponderacion: 35, id_grupo: 1, nombre_grupo: "PARCIALES", ponderacion_final: 60 },
  { id_evaluacion: 788, id_seccion: 197, num_seccion: "001", id_tipo: 4, nombre_tipo_ev: "ET", descripcion_ev: "Evaluacion transversal final", ponderacion: 100, id_grupo: 2, nombre_grupo: "EXAMEN_FINAL", ponderacion_final: 40 },
  { id_evaluacion: 1121, id_seccion: 281, num_seccion: "001", id_tipo: 1, nombre_tipo_ev: "EV1", descripcion_ev: "Evaluacion parcial 1", ponderacion: 25, id_grupo: 1, nombre_grupo: "PARCIALES", ponderacion_final: 60 }
]);

db.evaluaciones.insertOne({
  id_evaluacion: 1122,
  id_seccion: 281,
  num_seccion: "001",
  id_tipo: 2,
  nombre_tipo_ev: "EV2",
  descripcion_ev: "Evaluacion parcial 2",
  ponderacion: 40,
  id_grupo: 1,
  nombre_grupo: "PARCIALES",
  ponderacion_final: 60
});

print("Evaluaciones insertadas:");
printjson(db.evaluaciones.find({}, { _id: 0 }).toArray());

// # Colección: Detalle_Evaluaciones

// ## Justificación

// La colección detalle_evaluaciones se construyó a partir de los registros de calificaciones obtenidos desde Oracle.

// Esta colección constituye el resultado final del proceso académico, ya que almacena las notas obtenidas por los estudiantes en cada evaluación realizada.

// Con el objetivo de simplificar las consultas en MongoDB, se incorporó información relevante del estudiante, la sección, la asignatura y el tipo de evaluación, evitando la necesidad de realizar operaciones equivalentes a JOIN entre múltiples colecciones.

// ## Tablas Oracle utilizadas

// * DET_EVALUACION
// * EVALUACION
// * TIP_EVALUACION
// * INSCRIPCION
// * ESTUDIANTE
// * PERSONA
// * SECCION
// * ASIGNATURA

// ## Campos incluidos

// * id_detalle
// * id_evaluacion
// * id_inscripcion
// * id_estudiante
// * nombre_estudiante
// * id_seccion
// * nombre_asignatura
// * nombre_tipo_ev
// * nota

// ## Relación con otras colecciones

// La colección detalle_evaluaciones se relaciona directamente con:

// * evaluaciones
// * inscripciones
// * estudiantes
// * secciones

// Su información permite consultar las notas obtenidas por cada estudiante, las evaluaciones rendidas y los resultados asociados a cada asignatura.

db = db.getSiblingDB("gestion_academica");

db.detalle_evaluaciones.deleteMany({});

db.detalle_evaluaciones.insertMany([
  { id_detalle: 12607, id_evaluacion: 1121, id_inscripcion: 3591, id_estudiante: 1252, nombre_estudiante: "Daniela Camila Molina Rojas", id_seccion: 281, nombre_asignatura: "Psicologia S1 Ramo 1", nombre_tipo_ev: "EV1", nota: 4.85 },
  { id_detalle: 17038, id_evaluacion: 2027, id_inscripcion: 4994, id_estudiante: 1419, nombre_estudiante: "Vicente Ignacio Perez Sepulveda", id_seccion: 516, nombre_asignatura: "Enfermeria S3 Ramo 2", nombre_tipo_ev: "EV2", nota: 4.02 },
  { id_detalle: 2610, id_evaluacion: 786, id_inscripcion: 712, id_estudiante: 1045, nombre_estudiante: "Nicolas Tomas Martinez Castro", id_seccion: 197, nombre_asignatura: "Administracion S4 Ramo 2", nombre_tipo_ev: "EV2", nota: 5.73 },
  { id_detalle: 2609, id_evaluacion: 785, id_inscripcion: 712, id_estudiante: 1045, nombre_estudiante: "Nicolas Tomas Martinez Castro", id_seccion: 197, nombre_asignatura: "Administracion S4 Ramo 2", nombre_tipo_ev: "EV1", nota: 4.27 },
  { id_detalle: 16293, id_evaluacion: 1603, id_inscripcion: 4743, id_estudiante: 1378, nombre_estudiante: "Catalina Paz Diaz Morales", id_seccion: 401, nombre_asignatura: "Psicologia S1 Ramo 1", nombre_tipo_ev: "EV3", nota: 5.43 },
  { id_detalle: 9437, id_evaluacion: 1459, id_inscripcion: 2645, id_estudiante: 1175, nombre_estudiante: "Sebastian Emilia Gonzalez Soto", id_seccion: 365, nombre_asignatura: "Informatica S5 Ramo 1", nombre_tipo_ev: "EV3", nota: 5.38 },
  { id_detalle: 18469, id_evaluacion: 1995, id_inscripcion: 5259, id_estudiante: 1490, nombre_estudiante: "Constanza Javiera Castro Gonzalez", id_seccion: 505, nombre_asignatura: "Contador S1 Ramo 1", nombre_tipo_ev: "EV3", nota: 4.84 },
  { id_detalle: 16291, id_evaluacion: 1601, id_inscripcion: 4743, id_estudiante: 1378, nombre_estudiante: "Catalina Paz Diaz Morales", id_seccion: 401, nombre_asignatura: "Psicologia S1 Ramo 1", nombre_tipo_ev: "EV1", nota: 1.04 },
  { id_detalle: 5424, id_evaluacion: 784, id_inscripcion: 1479, id_estudiante: 1093, nombre_estudiante: "Tomas Daniel Herrera Diaz", id_seccion: 196, nombre_asignatura: "Administracion S4 Ramo 1", nombre_tipo_ev: "ET", nota: 4.99 }
]);

db.detalle_evaluaciones.insertOne({
  id_detalle: 9435,
  id_evaluacion: 1457,
  id_inscripcion: 2645,
  id_estudiante: 1175,
  nombre_estudiante: "Sebastian Emilia Gonzalez Soto",
  id_seccion: 365,
  nombre_asignatura: "Informatica S5 Ramo 1",
  nombre_tipo_ev: "EV1",
  nota: 4.56
});

print("Detalle de evaluaciones insertado:");
printjson(db.detalle_evaluaciones.find({}, { _id: 0 }).toArray());



// # Colección: Catalogos_Academicos

// ## Justificación

// La colección catalogos_academicos se construyó a partir de los catálogos de referencia utilizados por el sistema académico.

// Su objetivo es centralizar información de apoyo empleada por otras colecciones, tales como estados de inscripción, grupos de evaluación, tipos de evaluación, períodos académicos y salas. De esta manera, se facilita la consulta de valores descriptivos sin necesidad de repetir información en múltiples documentos.

// Para cumplir con la cantidad mínima de documentos exigida por la pauta de evaluación, se incorporaron registros provenientes de distintos catálogos académicos existentes en la base de datos Oracle.

// ## Tablas Oracle utilizadas

// * ESTADO
// * GRUPO_EVALUACION
// * TIP_EVALUACION
// * PERIODO_ACAD
// * SALA

// ## Campos incluidos

// * tipo_catalogo
// * id_catalogo
// * descripcion

// ## Relación con otras colecciones

// La colección catalogos_academicos se relaciona directamente con:

// * inscripciones
// * evaluaciones
// * secciones

// Su información permite interpretar los códigos y valores utilizados en los procesos académicos, proporcionando descripciones para estados de inscripción, tipos de evaluación, grupos de evaluación, períodos académicos y salas utilizadas por el sistema.

db = db.getSiblingDB("gestion_academica");

db.catalogos_academicos.deleteMany({});

db.catalogos_academicos.insertMany([
  { tipo_catalogo: "ESTADO", id_catalogo: "1", descripcion: "INSCRITO" },
  { tipo_catalogo: "ESTADO", id_catalogo: "2", descripcion: "RETIRADO" },
  { tipo_catalogo: "ESTADO", id_catalogo: "3", descripcion: "NO INSCRITO" },
  { tipo_catalogo: "GRUPO_EVALUACION", id_catalogo: "1", descripcion: "PARCIALES" },
  { tipo_catalogo: "GRUPO_EVALUACION", id_catalogo: "2", descripcion: "EXAMEN_FINAL" },
  { tipo_catalogo: "TIPO_EVALUACION", id_catalogo: "1", descripcion: "EV1" },
  { tipo_catalogo: "TIPO_EVALUACION", id_catalogo: "2", descripcion: "EV2" },
  { tipo_catalogo: "TIPO_EVALUACION", id_catalogo: "3", descripcion: "EV3" },
  { tipo_catalogo: "TIPO_EVALUACION", id_catalogo: "4", descripcion: "ET" }
]);

db.catalogos_academicos.insertOne({
  tipo_catalogo: "PERIODO_ACADEMICO",
  id_catalogo: "4",
  descripcion: "2023-2"
});

print("Catalogos academicos insertados:");
printjson(db.catalogos_academicos.find({}, { _id: 0 }).toArray());