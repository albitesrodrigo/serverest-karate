@eliminar
Feature: Eliminar usuario

  Background:
    * url baseUrl

  @positivo
  Scenario: Eliminar usuario sin productos en carrito
    # Crear usuario para eliminar
    * def emailUnico = 'eliminar' + java.lang.System.currentTimeMillis() + '@qa.com.br'
    * path 'usuarios'
    * request 
    """
    {
      "nome": "Usuario a Eliminar",
      "email": "#(emailUnico)",
      "password": "123456",
      "administrador": "false"
    }
    """
    * method post
    * status 201
    * def usuarioId = response._id
    
    # Eliminar usuario
    Given path 'usuarios', usuarioId
    When method delete
    Then status 200
    And match response == { message: 'Registro excluído com sucesso' }
    
    # Verificar que fue eliminado
    Given path 'usuarios', usuarioId
    When method get
    Then status 400
    And match response == { message: 'Usuário não encontrado' }

  @negativo
  Scenario: Eliminar usuario con ID inexistente
    Given path 'usuarios', 'idInexistente123'
    When method delete
    Then status 200
    And match response == { message: 'Nenhum registro excluído' }
