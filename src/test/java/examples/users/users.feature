Feature: sample karate test script
  for help, see: https://github.com/karatelabs/karate/wiki/IDE-Support

  Background:
    * url 'https://jsonplaceholder.typicode.com'

  Scenario: get all users and then get the first user by id
    Given path 'users'
    When method get
    Then status 200

    * def first = response[0]

    Given path 'users', first.id
    When method get
    Then status 200

  Scenario: create a user and then get it by id
    * def user =
      """
      {
        "name": "Vanessa Rodriguez",
        "username": "vrodriguez",
        "email": "test@user.com",
        "address": {
          "street": "Has No Name",
          "suite": "Apt. 123",
          "city": "Electri",
          "zipcode": "54321-6789"
        }
      }
      """

    Given url 'https://jsonplaceholder.typicode.com/users'
    And request user
    When method post
    Then status 201

    * def id = response.id
    * print 'created id is: ', id

    Given path id
    # When method get
    # Then status 200
    # And match response contains user


  Scenario: update an existing user
    * def updatedUser =
      """
      {
        "name": "Updated Test User",
        "username": "updateduser",
        "email": "updated@user.com",
        "address": {
          "street": "New Street",
          "suite": "Apt. 321",
          "city": "Updated City",
          "zipcode": "98765-4321"
        }
      }
      """
    * def userId = 10
    Given path 'users', userId
    And request updatedUser
    When method put
    Then status 200

  