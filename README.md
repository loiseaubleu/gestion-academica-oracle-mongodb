# Sistema de Gestión Académica

Proyecto semestral grupal de Base de Datos 3. Modela estudiantes, docentes, asignaturas, secciones, inscripciones y evaluaciones. El caso evolucionó de un esquema relacional en Oracle a un modelo documental en MongoDB.

## Mi aporte

Trabajé en las tres etapas. Diseñé el modelo lógico, implementé el esquema de Oracle y la carga con datos ficticios, y desarrollé reglas de negocio y auditoría en PL/SQL. En la última etapa diseñé el modelo documental, trasladé un subconjunto de los datos de Oracle y escribí los scripts de carga, consulta y CRUD en MongoDB.

## Las tres etapas

| Etapa | Qué incluye |
| --- | --- |
| [EV1 · Modelo relacional](EV1) | Modelo lógico y relacional en SQL Developer Data Modeler, DDL de Oracle, datos de prueba y bloques PL/SQL. |
| [EV2 · Lógica y auditoría](EV2) | Procedimientos para registrar notas, crear evaluaciones y cambiar estados de inscripción. Funciones para calcular promedios, un paquete PL/SQL y triggers de auditoría a nivel de fila y de sentencia. |
| [EV3 · Modelo documental](EV3) | Nueve colecciones en MongoDB, carga de un subconjunto ficticio procedente del esquema de Oracle y scripts con consultas, actualizaciones y eliminaciones. |

El trabajo académico también incluyó un dashboard en Oracle APEX. Los accesos y los documentos de entrega se conservaron fuera de esta publicación.

## De Oracle a MongoDB

En Oracle, el modelo separa estudiantes, secciones, inscripciones y evaluaciones mediante claves y restricciones. En MongoDB, la colección de inscripciones reúne datos de estudiante, asignatura, sección y período para facilitar consultas frecuentes, como filtrar inscripciones por período. La información repetida simplifica esas lecturas y requiere mantener consistencia si cambia el dato de origen. Los detalles de notas están en su propia colección y se consultan por estudiante.

## Probar los scripts

### Oracle

Usa un esquema de práctica. El script inicial elimina tablas del caso que tengan los mismos nombres. Ejecuta los scripts con **Run Script** en SQL Developer o desde SQL*Plus, en este orden:

1. [Crear el esquema](EV1/SCRIPT_INICIAL.sql) y [cargar datos ficticios](EV1/Datos_De_Prueba.sql).
2. Revisar y ejecutar los [bloques de práctica](EV1/Bloques_Plsql.sql) si quieres ver los ejemplos de EV1.
3. Instalar los [procedimientos y funciones](EV2/Proced_y_func.sql), el [paquete](EV2/Package.sql) y los [triggers](EV2/Triggers_Audit.sql). Los archivos incluyen bloques de prueba que pueden cambiar los datos del esquema.

### MongoDB

Usa una instancia local de prueba. Los scripts seleccionan la base `gestion_academica`. Para ver las consultas antes de modificar los datos:

```sh
mongosh --file EV3/script_inserts.js
mongosh --file EV3/Consultas.js
```

En la misma base de práctica, ejecuta `mongosh --file EV3/Dml_Update.js` o `mongosh --file EV3/dml_delete.js` para ver los ejemplos de modificación y eliminación. La carga es para una base de prueba vacía. Los dominios de correo de los ejemplos se cambiaron a dominios reservados.

### Un recorrido para revisar

Compara el modelo de inscripciones y evaluaciones de EV1 con el documento de inscripción de EV3. Luego usa la consulta de notas por estudiante y el ejemplo de cambio de estado de inscripción. En Oracle, revisa cómo el procedimiento y el trigger registran el cambio.
