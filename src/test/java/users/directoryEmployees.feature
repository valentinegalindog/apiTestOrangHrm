Feature: Directorio de Empleados - Pruebas de Contrato

  Background:
    * def login = callonce read('classpath:helpers/auth.feature')
    * configure cookies = login.sessionCookies
    * url 'https://opensource-demo.orangehrmlive.com/web/index.php/api/v2/directory/employees'
    * param limit = 14
    * param offset = 0

  # 1. Test de Disponibilidad y Código de Estado
  Scenario: Verificar que el servicio responde exitosamente
    Given header Referer = 'https://opensource-demo.orangehrmlive.com/web/index.php/directory/viewDirectory'
    When method get
    Then status 200

  # 2. Test de Estructura (Schema)
  Scenario: Validar que la respuesta sigue el formato esperado
    Given header Referer = 'https://opensource-demo.orangehrmlive.com/web/index.php/directory/viewDirectory'
    When method get
    Then status 200
    And match response ==
    """
    {
      "data": "#[]",
      "meta": { "total": "#number" },
      "rels": "#[]"
    }
    """

  # 3. Test de Integridad de Datos (Contenido)
  Scenario: Validar que los campos de los empleados tengan el tipo de dato correcto
    Given header Referer = 'https://opensource-demo.orangehrmlive.com/web/index.php/directory/viewDirectory'
    When method get
    Then status 200
    And match each response.data ==
    """
    {
      "empNumber": "#number",
      "lastName": "#string",
      "firstName": "#string",
      "middleName": "#string",
      "terminationId": "##null",
      "jobTitle": "#object",
      "subunit": "#object",
      "location": "#object"
    }
    """