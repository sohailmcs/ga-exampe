param paramLocation string = 'westus3'
param paramStorageName string = 'mynewubuntudrive'
param paramNamePrefix string = 'paulons'

targetScope = 'resourceGroup'

// Docker Hub image configuration
param dockerImageName string = 'ubuntu/nginx'

param dockerImageTag string = 'latest'

module storage 'modules/storage.bicep' = {
  name: paramStorageName 
  params: {
    strogeName: paramStorageName
    location: paramLocation
  }
}

module servicePlan 'modules/serviceplan.bicep' = {
  name: 'appServicePlan' 
  params: {
    namePrifix: paramNamePrefix
    location: paramLocation
  }
}

module webApp 'modules/webapp.bicep' = {
  name: '${paramNamePrefix}-webapp'
  params: {
    location: paramLocation
    appPlanId: servicePlan.outputs.appServicePlanId
    dockerImageName: dockerImageName
    dockerImageTag: dockerImageTag
  }
 
}

    


output siteUrl string = webApp.outputs.siteUrl
