using 'main.bicep'

param environment = 'dev'
param location = 'eastus'
param vmSize = 'Standard_B2s'
param appServicePlanSku = 'B1'
param appServicePlanCapacity = 1
param vmAdminPassword = readEnvironmentVariable('VM_ADMIN_PASSWORD', '')
