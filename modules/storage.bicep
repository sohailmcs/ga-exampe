param strogeName string 
param location string = 'westus3'


resource storageaccount 'Microsoft.Storage/storageAccounts@2021-02-01' = {
  name: strogeName
  location: location
  kind: 'StorageV2'
  sku: {
    name: 'Premium_LRS'
  }
   properties: {
    accessTier: 'Hot'
  }

}
