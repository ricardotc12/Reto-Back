Feature: Crud usuarios en ServeRest

Background:
  * url baseUrl
  * def helpers = read('helpers.js')

Scenario: No se puede registrar un usuario con email duplicado
  * def emailRepetido = helpers()
  * def usuario = { nome: 'Test', email: '#(emailRepetido)', password: '123', administrador: 'true' }

  Given path 'usuarios'
  And request usuario
  When method post
  Then status 201

  Given path 'usuarios'
  And request usuario
  When method post
  Then status 400
  And match response.message == 'Este email já está sendo usado'

Scenario: Buscar un usuario con ID inexistente devuelve error
  Given path 'usuarios', 'idQueNoExiste123'
  When method get
  Then status 400
  And match response.message == 'Usuário não encontrado'

Scenario: No se puede registrar un usuario enviando un body vacio
  Given path 'usuarios'
  And request {}
  When method post
  Then status 400
  And match response contains { nome: '#string', email: '#string', password: '#string', administrador: '#string' }