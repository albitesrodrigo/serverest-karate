@registrar
Feature: Registrar usuario

  Background:
    * url baseUrl
    * def dataHelper = read('classpath:helpers/data-helper.js')

  @positivo
  Scenario: Registrar usuario administrador con datos dinámicos
    * def usuario = dataHelper.generarUsuario('true')
    * path 'usuarios'
    And request usuario
    When method post 
    Then status 201
    And match response == { message: 'Cadastro realizado com sucesso', _id: '#string' }
    And match response._id == '#notnull'

  @positivo
  Scenario: Registrar usuario común (no administrador)
    * def usuario = dataHelper.generarUsuario('false')
    * path 'usuarios'
    And request usuario
    When method post
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'

  @negativo
  Scenario: Registrar usuario con email ya existente
    * def emailExistente = dataHelper.generarEmailUnico()
    * def usuario = 
    """
    {
      "nome": "Primeiro Usuario",
      "email": "#(emailExistente)",
      "password": "teste123",
      "administrador": "true"
    }
    """
    * path 'usuarios'
    And request usuario
    And method post
    And status 201
    
    # Intentar registrar con el mismo email
    * def usuarioDuplicado = 
    """
    {
      "nome": "Segundo Usuario",
      "email": "#(emailExistente)",
      "password": "teste456",
      "administrador": "false"
    }
    """
    * path 'usuarios'
    And request usuarioDuplicado
    When method post
    Then status 400
    And match response == { message: 'Este email já está sendo usado' }

  @negativo
  Scenario: Registrar usuario sin nombre
    * path 'usuarios'
    And request 
    """
    {
      "email": "#(dataHelper.generarEmailUnico())",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method post
    Then status 400
    And match response contains { nome: '#string' }

  @negativo
  Scenario: Registrar usuario con email inválido
    * path 'usuarios'
    And request 
    """
    {
      "nome": "Usuario Test",
      "email": "emailinvalido",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method post
    Then status 400
    And match response contains { email: '#string' }
