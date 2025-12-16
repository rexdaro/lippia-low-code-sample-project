@Clockify @TimeEntriesCRUD
Feature: Gestion de Registros de Tiempo (Time Entries) en Clockify

  @getUserId
  Scenario: obtener id de usuario.
    Given call Workspace.feature@getAllWorkspaces
    And  base url https://api.clockify.me/api
    And endpoint /v1/user
    And  header X-Api-Key = NzE0NmMwODItOWYxNi00YzMzLWEyNjUtYjliNzkyYTg1MjYx
    When execute method GET
    Then the status code should be 200
    * define userId = $.id

   @getAllTimes
   Scenario: Consultar las horas registradas.
     Given call Time.feature@getUserId
     And  base url https://api.clockify.me/api
     And endpoint /v1/workspaces/{{idWorkspace}}/user/{{userId}}/time-entries
     And  header X-Api-Key = NzE0NmMwODItOWYxNi00YzMzLWEyNjUtYjliNzkyYTg1MjYx
     When execute method GET
     Then the status code should be 200


#  @SetearFecha
#  Scenario: Seteo de variables de tiempo (start y end) para Clockify.
#    Given base url https://timeapi.bio/timeapi
#    And  endpoint /time
#    And header Content-Type = application/json
#    And body jsons/bodies/ObtenerHoraArgentina.json
#    When execute method POST
#    Then the status code should be 200
#    * define horaFecha = response.datetime
#    * define horaFecha1 = {{horaFecha}}Z


  @AddTimeInProject
  Scenario: Agregar horas a un proyecto.
    Given call Workspace.feature@getAllWorkspaces
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{idWorkspace}}/time-entries
    And header X-Api-Key = NzE0NmMwODItOWYxNi00YzMzLWEyNjUtYjliNzkyYTg1MjYx
    And header Content-Type = application/json

    * define startTime = 2025-12-15T16:30:00Z
    * define endTime = 2025-12-15T16:30:00Z

    * define requestBody = {"start":"{{startTime}}","end":"{{endTime}}","billable":true,"description":"Registro de Prueba Lippia api low code - ID colocado de un proyecto anteriormente creado manualmente","projectId":"6940193e478fa94766bfdd39"}

    And body {{requestBody}}

    When execute method POST
    Then the status code should be 201
    * define timeEntryId = $.id
    * print response


  @EditATime
  Scenario: Agregar horas a un proyecto.
    Given call Time.feature@AddTimeInProject
    And  base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{idWorkspace}}/time-entries/{{timeEntryId}}
    And  header X-Api-Key = NzE0NmMwODItOWYxNi00YzMzLWEyNjUtYjliNzkyYTg1MjYx
    And header Content-Type = application/json
    And body jsons/bodies/EditATime.json
    When execute method PUT
    Then the status code should be 200
    And response should be $.description = DESCRIPCIÓN EDITADA POR LA PRUEBA PUT desde lippia api low code (FUNCIONA!)

  @DeleteATime
  Scenario: Agregar horas a un proyecto.
    Given call Time.feature@AddTimeInProject
    And  base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{idWorkspace}}/time-entries/{{timeEntryId}}
    And  header X-Api-Key = NzE0NmMwODItOWYxNi00YzMzLWEyNjUtYjliNzkyYTg1MjYx
    When execute method DELETE
    Then the status code should be 204