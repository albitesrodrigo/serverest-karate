@actualizar
Feature: Actualizar usuario

  Background:
    * url baseUrl
    * path 'usuarios'
    # Crear un usuario para las pruebas
    * def emailUnico = 'actualizar' + java.lang.System.currentTimeMillis() + '@qa.com.br'
    * def nuevoUsuario = 
    """
    {
      "nome": "Usuario Original",
      "email": "#(emailUnico)",
      "password": "123456",
      "administrador": "false"
    }
    """
    * request nuevoUsuario
    * method post
    * status 201
    * def usuarioId = response._id

  @positivo
  Scenario: Actualizar usuario existente
  # Actualizar el usuario creado en el Background
    Given path 'usuarios', usuarioId
    # Preparar datos de actualización
    And request 
    """
    {
      "nome": "Usuario Actualizado",
      "email": "#(emailUnico)",
      "password": "654321",
      "administrador": "true"
    }
    """
    # Verificar respuesta de la solicitud PUT
    When method put
    # Verificar respuesta de actualización
    Then status 200
    # Verificar que el mensaje de respuesta es el esperado
    And match response == { message: 'Registro alterado com sucesso' }
    
    # Verificar que se actualizó correctamente
    Given path 'usuarios', usuarioId
    When method get
    Then status 200
    And match response.nome == 'Usuario Actualizado'
    And match response.administrador == 'true'

  @positivo
  Scenario: Crear usuario con PUT cuando ID no existe
    * def emailNuevo = 'nuevo' + java.lang.System.currentTimeMillis() + '@qa.com.br'
    Given path 'usuarios', 'idQueNoExiste123'
    And request 
    """
    {
      "nome": "Usuario Nuevo PUT",
      "email": "#(emailNuevo)",
      "password": "123456",
      "administrador": "false"
    }
    """
    When method put
    Then status 201
    And match response == { message: 'Cadastro realizado com sucesso', _id: '#string' }

  @negativo
  Scenario: Actualizar usuario con email ya registrado
    # Crear segundo usuario
    * def emailSegundo = 'segundo' + java.lang.System.currentTimeMillis() + '@qa.com.br'
    * path 'usuarios'
    * request 
    """
    {
      "nome": "Segundo Usuario",
      "email": "#(emailSegundo)",
      "password": "123456",
      "administrador": "false"
    }
    """
    * method post
    * status 201
    
    # Intentar actualizar el primer usuario con el email del segundo
    Given path 'usuarios', usuarioId
    And request 
    """
    {
      "nome": "Usuario Original",
      "email": "#(emailSegundo)",
      "password": "123456",
      "administrador": "false"
    }
    """
    When method put
    Then status 400
    And match response == { message: 'Este email já está sendo usado' }