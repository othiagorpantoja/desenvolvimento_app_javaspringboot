# Script PowerShell para configurar Azure e criar recursos necessários
# Execute este script para automatizar a criação do cluster AKS

Write-Host "🚀 Iniciando setup do Azure AKS Lab..." -ForegroundColor Green

# Variáveis
$RESOURCE_GROUP = "rg-aks-lab"
$CLUSTER_NAME = "aks-lab"
$REGISTRY_NAME = "aksregistry123"
$LOCATION = "eastus"

Write-Host "📋 Configurando variáveis:" -ForegroundColor Yellow
Write-Host "  Resource Group: $RESOURCE_GROUP"
Write-Host "  Cluster Name: $CLUSTER_NAME"
Write-Host "  Registry Name: $REGISTRY_NAME"
Write-Host "  Location: $LOCATION"

# Login no Azure
Write-Host "🔐 Fazendo login no Azure..." -ForegroundColor Cyan
az login

# Criar resource group
Write-Host "📦 Criando resource group..." -ForegroundColor Cyan
az group create --name $RESOURCE_GROUP --location $LOCATION

# Criar cluster AKS
Write-Host "🏗️ Criando cluster AKS..." -ForegroundColor Cyan
az aks create --resource-group $RESOURCE_GROUP --name $CLUSTER_NAME --node-count 1 --enable-addons monitoring --generate-ssh-keys

# Conectar kubectl
Write-Host "🔗 Conectando kubectl ao cluster..." -ForegroundColor Cyan
az aks get-credentials --resource-group $RESOURCE_GROUP --name $CLUSTER_NAME

# Verificar conexão
Write-Host "✅ Verificando conexão com o cluster..." -ForegroundColor Cyan
kubectl get nodes

# Criar Azure Container Registry
Write-Host "📦 Criando Azure Container Registry..." -ForegroundColor Cyan
az acr create --resource-group $RESOURCE_GROUP --name $REGISTRY_NAME --sku Basic

# Login no ACR
Write-Host "🔐 Fazendo login no ACR..." -ForegroundColor Cyan
az acr login --name $REGISTRY_NAME

Write-Host "🎉 Setup concluído!" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Próximos passos:" -ForegroundColor Yellow
Write-Host "1. Execute: mvn clean package"
Write-Host "2. Execute: docker build -t aksapp:1.0 ."
Write-Host "3. Execute: docker tag aksapp:1.0 $REGISTRY_NAME.azurecr.io/aksapp:1.0"
Write-Host "4. Execute: docker push $REGISTRY_NAME.azurecr.io/aksapp:1.0"
Write-Host "5. Execute: kubectl apply -f deployment.yaml"
Write-Host "6. Execute: kubectl get svc aksapp-service"
