@buscar
Feature: Buscar usuario por ID

  Background:
    * url baseUrl
    * path 'usuarios'
    # Crear un usuario para las pruebas
    * def emailUnico = 'buscar' + java.lang.System.currentTimeMillis() + '@qa.com.br'
    * def nuevoUsuario = 
    """
    {
      "nome": "Usuario Buscar",
      "email": "#(emailUnico)",
      "password": "123456",
      "administrador": "true"
    }
    """
    * request nuevoUsuario
    * method post
    * status 201
    * def usuarioId = response._id

  @positivo
  Scenario: Buscar usuario existente por ID
    Given path 'usuarios', usuarioId
    When method get
    Then status 200
    And match response.nome == 'Usuario Buscar'
    And match response.email == emailUnico
    And match response.administrador == 'true'
    And match response._id == usuarioId

  @negativo
  Scenario: Buscar usuario con ID inexistente
    Given path 'usuarios', 'idInexistente123'
    When method get
    Then status 400
    And match response == { message: 'Usuário não encontrado' }