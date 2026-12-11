@description('Environment name, used in resource names and tags.')
param environment string

param location string = resourceGroup().location

@description('Size of the API virtual machine.')
param vmSize string

@description('App Service plan SKU for the web app.')
param appServicePlanSku string

@description('Number of App Service plan instances.')
param appServicePlanCapacity int

param storageSku string = 'Standard_LRS'

@secure()
param vmAdminPassword string

var tags = {
  Environment: environment
  Service: 'web-app'
}

resource storage 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stwebapp${environment}${uniqueString(resourceGroup().id)}'
  location: location
  sku: {
    name: storageSku
  }
  kind: 'StorageV2'
  tags: tags
}

resource plan 'Microsoft.Web/serverfarms@2023-01-01' = {
  name: 'asp-webapp-${environment}'
  location: location
  kind: 'linux'
  sku: {
    name: appServicePlanSku
    capacity: appServicePlanCapacity
  }
  properties: {
    reserved: true
  }
  tags: tags
}

resource web 'Microsoft.Web/sites@2023-01-01' = {
  name: 'app-webapp-${environment}'
  location: location
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: 'NODE|20-lts'
    }
  }
  tags: tags
}

module api 'modules/vm.bicep' = {
  name: 'api-vm'
  params: {
    name: 'vm-api-${environment}'
    location: location
    vmSize: vmSize
    adminPassword: vmAdminPassword
    tags: tags
  }
}
