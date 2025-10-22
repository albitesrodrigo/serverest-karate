@listar
Feature: Listar usuarios de ServeRest

  Background:
    * url baseUrl

  @positivo
  Scenario: Obtener lista de usuarios con validación de schema
    Given path 'usuarios'
    When method get
    Then status 200
    And match response.quantidade == '#number'
    And match response.usuarios == '#array'
    And match each response.usuarios == 
    """
    {
      nome: '#string',
      email: '#string',
      password: '#string',
      administrador: '#string',
      _id: '#string'
    }
    """

  @positivo
  Scenario: Filtrar usuarios por nombre
    Given path 'usuarios'
    And param nome = 'Fulano'
    When method get
    Then status 200
    And match response contains { quantidade: '#number' }

  @positivo
  Scenario: Filtrar usuarios administradores
    Given path 'usuarios'
    And param administrador = 'true'
    When method get
    Then status 200
    And match response.quantidade == '#number'

  @negativo
  Scenario: Obtener lista de usuarios con endpoint incorrecto
    Given path 'usuarioz'
    When method get
    Then status 405
    And match response contains { message: '#string' }
