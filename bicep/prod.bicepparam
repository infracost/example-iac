using 'main.bicep'

param environment = 'prod'
param location = 'eastus'
param vmSize = 'Standard_D8s_v3' // <<<<<<<<<< Try changing this to Standard_D8s_v5 to compare the costs
param appServicePlanSku = 'P1v3'
param appServicePlanCapacity = 2 // <<<<<<<<<< Try changing this to 4 to compare the costs
param storageSku = 'Standard_GRS'
param vmAdminPassword = readEnvironmentVariable('VM_ADMIN_PASSWORD', '')
