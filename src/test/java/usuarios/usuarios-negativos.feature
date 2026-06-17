Feature: Validaciones negativas de usuarios

Background:
  * url baseUrl
  * def helpers = read('helpers.js')

Scenario: No se puede registrar usuario con email duplicado
  * def usuario = { nome: 'Test', email: '#(helpers())', password: '123', administrador: 'true' }
  Given path 'usuarios'
  And request usuario
  When method post
  Then status 201

  Given path 'usuarios'
  And request usuario
  When method post
  Then status 400
  And match response.message == 'Este email já está sendo usado'

Scenario: Buscar usuario con ID inexistente devuelve 400
  Given path 'usuarios', 'idQueNoExiste123'
  When method get
  Then status 400
  And match response.message == 'Usuário não encontrado'

Scenario: Registrar usuario con body vacío
  Given path 'usuarios'
  And request {}
  When method post
  Then status 400
  And match response contains { nome: '#string', email: '#string', password: '#string', administrador: '#string' }
