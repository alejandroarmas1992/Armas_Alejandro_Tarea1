@description('Nombre globalmente unico de almacenamiento.')
param storageName string

@description('Ubicacion Azure.')
param location string

@description('SKU de la cuenta.')
param skuName string

@description('Etiquetas operativas.')
param tags object

@description('Dias de retencion de blobs eliminados.')
@minValue(1)
@maxValue(365)
param blobDeleteRetentionDays int


// Cuenta de almacenamiento
resource storage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location

  kind: 'StorageV2'

  sku: {
    name: skuName
  }

  tags: tags

  properties: {
    supportsHttpsTrafficOnly: true
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: false
    accessTier: 'Hot'
  }
}


// Configuracion del servicio Blob
resource blobService 'Microsoft.Storage/storageAccounts/blobServices@2023-05-01' = {
  parent: storage
  name: 'default'

  properties: {
    deleteRetentionPolicy: {
      enabled: true
      days: blobDeleteRetentionDays
    }
  }
}


// Contenedor privado para documentos
resource documentosContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2023-05-01' = {
  parent: blobService
  name: 'documentos'

  properties: {
    publicAccess: 'None'
  }
}


// Salidas
output storageAccountName string = storage.name
output storageAccountId string = storage.id
