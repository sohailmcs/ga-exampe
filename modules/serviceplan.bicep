param namePrifix string 
param location string = resourceGroup().location
param sku string = 'B1'

// Create an App Service Plan for the Web App
resource appServicePlan 'Microsoft.Web/serverfarms@2020-12-01' = {
  name: '${namePrifix}-website'
  location: location
  kind: 'ubuntu'
  sku: {
    name: sku    
  }
  properties: {
    reserved: true
  }
}

output appServicePlanId string = appServicePlan.id
