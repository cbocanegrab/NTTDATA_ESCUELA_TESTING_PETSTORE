@petid
Feature: Añadir nueva mascota a la tienda

  Background:
    * url 'https://petstore3.swagger.io/#'
    * header Content-Type = 'application/json'

  Scenario: Crear una nueva mascota
    Given def newPet =
    """
      {
        "id": 40,
        "name": "MAX",
        "category": {
          "id": 1,
          "name": "Dogs"
        },
        "photoUrls": [
          "string"
        ],
        "tags": [
          {
            "id": 0,
            "name": "string"
          }
        ],
        "status": "available"
      }
    """
    Given path '/pet'
    And request newPet
    When method post
    Then status 200
    And match response.id == 40
    And match response.name == 'MAX'
    * print response

  Scenario Outline: Añadir un perro a la tienda
    * def newPet =
          """
        {
          "id": <id>,
          "name": "<name>",
          "category": {
            "id": 1,
            "name": "Dogs"
          },
          "photoUrls": [
         "<photoUrl>"
       ],
          "tags": [
         {
           "id": <tagId>,
           "name": "<tagName>"
         }
       ],
       "status": "<status>"
     }
      """

    Given path '/pet'
    And request newPet
    When method post
    Then status 200
    And match response.id == <id>
    And match response.name == "<name>"
    And match response.category.name == "Dogs"
    Examples:
      | id     | name     | photoUrl                 | tagId | tagName  | status    |
      | 100101 | Firulais | https://example.com/dog1 | 10    | juguetón | available |
      | 100102 | Max      | https://example.com/dog2 | 11    | guardián | sold      |
      | 100103 | Rocky    | https://example.com/dog3 | 12    | leal     | pending   |

  Scenario Outline: Añadir un perro a la tienda
    * def pet = read('classpath:req/CrearMascota.json')
    Given path '/pet'
    And request pet
    When method post
    Then status 200
    And match response.id == <id>
    And match response.name == "<name>"
    And match response.category.name == "Dogs"
    Examples:
      | id  | name  |
      | 108 | Tiger |
      | 107 | Poh   |


