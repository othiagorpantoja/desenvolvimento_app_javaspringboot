#!/bin/bash

# Script para configurar Azure e criar recursos necessários
# Execute este script para automatizar a criação do cluster AKS

echo "🚀 Iniciando setup do Azure AKS Lab..."

# Variáveis
RESOURCE_GROUP="rg-aks-lab"
CLUSTER_NAME="aks-lab"
REGISTRY_NAME="aksregistry123"
LOCATION="eastus"

echo "📋 Configurando variáveis:"
echo "  Resource Group: $RESOURCE_GROUP"
echo "  Cluster Name: $CLUSTER_NAME"
echo "  Registry Name: $REGISTRY_NAME"
echo "  Location: $LOCATION"

# Login no Azure
echo "🔐 Fazendo login no Azure..."
az login

# Definir subscription (opcional - descomente e ajuste se necessário)
# az account set --subscription "<subscription-id>"

# Criar resource group
echo "📦 Criando resource group..."
az group create --name $RESOURCE_GROUP --location $LOCATION

# Criar cluster AKS
echo "🏗️ Criando cluster AKS..."
az aks create \
  --resource-group $RESOURCE_GROUP \
  --name $CLUSTER_NAME \
  --node-count 1 \
  --enable-addons monitoring \
  --generate-ssh-keys

# Conectar kubectl
echo "🔗 Conectando kubectl ao cluster..."
az aks get-credentials --resource-group $RESOURCE_GROUP --name $CLUSTER_NAME

# Verificar conexão
echo "✅ Verificando conexão com o cluster..."
kubectl get nodes

# Criar Azure Container Registry
echo "📦 Criando Azure Container Registry..."
az acr create --resource-group $RESOURCE_GROUP --name $REGISTRY_NAME --sku Basic

# Login no ACR
echo "🔐 Fazendo login no ACR..."
az acr login --name $REGISTRY_NAME

echo "🎉 Setup concluído!"
echo ""
echo "📝 Próximos passos:"
echo "1. Execute: mvn clean package"
echo "2. Execute: docker build -t aksapp:1.0 ."
echo "3. Execute: docker tag aksapp:1.0 $REGISTRY_NAME.azurecr.io/aksapp:1.0"
echo "4. Execute: docker push $REGISTRY_NAME.azurecr.io/aksapp:1.0"
echo "5. Execute: kubectl apply -f deployment.yaml"
echo "6. Execute: kubectl get svc aksapp-service"
