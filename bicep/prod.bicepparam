using 'main.bicep'

param environment = 'prod'
param location = 'eastus'
param vmSize = 'Standard_D16s_v5'
param appServicePlanSku = 'P1v3'
param appServicePlanCapacity = 2 // <<<<<<<<<< Try changing this to 4 to compare the costs
param storageSku = 'Standard_GRS'
param vmAdminPassword = readEnvironmentVariable('VM_ADMIN_PASSWORD', '')
