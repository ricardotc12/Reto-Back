# Reto API ServeRest con Karate
Suite de pruebas automatizadas para el CRUD de usuarios de la API ServeRest
(https://serverest.dev) usando Karate DSL.

## Requisitos
- Java 17
- Maven 3.8 o superior

## Ejecucion
prueba de test usando:
mvn test

## Reportes
Karate genera un reporte HTML interactivo despues de cada ejecucion usando:
target/karate-reports/karate-summary.html

Se puede abrir en cualquier navegador para ver el detalle de cada escenario,
peticiones y respuestas.

## Estructura del proyecto
src/test/java/
karate-config.js para la configuración global (URL base)
logback-test.xml para la configuración de logs
usuarios/
usuarios.feature para el flujo CRUD completo
Usuarios-negativos.feature para las validaciones de error
helpers.js para generar de email único
UsuariosRunner.java que fue eñl lanzador JUnit 5

## Cobertura
- CRUD completo de usuarios (POST, GET, GET por ID, PUT, DELETE)
- Validaciones negativas: email duplicado, ID inexistente, body invalido
- Validacion de esquema JSON con marcadores de tipo de Karate