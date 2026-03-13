@ignore
Feature: Autenticación dinámica OrangeHRM

  Scenario: Login exitoso capturando Token
    * configure readTimeout = 40000
    Given url 'https://opensource-demo.orangehrmlive.com/web/index.php/auth/login'
    When method get
    Then status 200

    * def htmlText = new java.lang.String(responseBytes, 'UTF-8')
    * def extractToken =
  """
  function(html) {
    var regex = /:token="&quot;([^&]+)&quot;"/;
    var match = html.match(regex);
    return match ? match[1] : null;
  }
  """
    * def authToken = extractToken(htmlText)
    * if (!authToken) karate.fail("No se encontró el token CSRF")

    Given url 'https://opensource-demo.orangehrmlive.com/web/index.php/auth/validate'
    And form field _token = authToken
    And form field username = 'Admin'
    And form field password = 'admin123'
    * configure followRedirects = false
    When method post
    Then status 302

    # cookies asignadas
    * def sessionCookies = responseCookies