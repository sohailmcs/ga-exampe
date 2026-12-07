
@description('Azure region for the Web App')
param location string = 'westus3'

@description('Prefix used for resource naming')
param namePrefix string = 'itoxs'

@description('Existing App Service Plan resource ID')
param appPlanId string

@description('Docker Hub image name')
param dockerImageName string = 'ubuntu/nginx'

@description('Docker image tag')
param dockerImageTag string = 'latest'

resource webApplication 'Microsoft.Web/sites@2023-01-01' = {
  name: '${namePrefix}-webapp'
  location: location
  kind: 'app,linux,container'

  properties: {
    serverFarmId: appPlanId
    httpsOnly: true

    siteConfig: {
      linuxFxVersion: 'DOCKER|${dockerImageName}:${dockerImageTag}'
    }
  }
}

output siteUrl string = 'https://${webApplication.properties.hostNames[0]}'
