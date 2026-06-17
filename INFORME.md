# Informe de Estrategia de Automatizacion

## Enfoque
Se prioriza un único escenario encadenado sobre otros escenarios 
porque las operaciones GET, PUT y DELETE dependen del _id generado por
el POST de creación. Separarlos conllevaría a crear el usuario en cada
escenario solo para obtener un _id valido, y se duplicaría el setup y sería más lento.

## Patrones aplicados
- **Background:** centraliza la URL base y la carga del helper para no
  repetirlos en cada escenario.
- **Validación de esquema inline:** los marcadores de tipo de Karate
  (`#string`, `#uuid`) validan estructura sin atarse a valores fijos.
  Mas robusto que comparar contra cadenas exactas generadas por el
  servidor.
- **Datos dinámicos:** un helper en JavaScript genera emails unicos
  usando `System.currentTimeMillis()` para evitar conflictos con el
  estado del servidor entre ejecuciones.
- **Variables fijas:** el email se calcula una vez por escenario
  y se reutiliza. 

## Cobertura
- Camino feliz: 1 escenario que cubre los 5 endpoints CRUD.
- Casos negativos: email duplicado, ID inexistente, body invalido.
- Total: 4 escenarios, 6 tests según Surefire.

## Decisiones descartadas
- **Esquemas JSON externos:** innecesarios para un test simple
- **Multiples runners:** uno solo basta para descubrir ambos features
  por convención de paquete.
- **Paralelización:** los tests comparten estado del servidor (mismo
  _id durante el CRUD), por lo que ejecutar en paralelo sería innecesario.
- **Datos de prueba en archivos externos:** las cargas son cortas y
  cambian con datos dinámicos.

## Sobre el idioma de los mensajes
ServeRest es una API brasileña por ende las pruebas validan el texto exacto devuelto por el
servidor (`Cadastro realizado com sucesso`, etc).