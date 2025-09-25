#!/bin/bash

# Script para build e deploy da aplicação
# Execute este script após o setup do Azure

echo "🔨 Iniciando build e deploy da aplicação..."

# Variáveis
REGISTRY_NAME="aksregistry123"
IMAGE_NAME="aksapp"
VERSION="1.0"

echo "📋 Configurando variáveis:"
echo "  Registry: $REGISTRY_NAME"
echo "  Image: $IMAGE_NAME"
echo "  Version: $VERSION"

# Build da aplicação
echo "🏗️ Fazendo build da aplicação com Maven..."
mvn clean package

# Build da imagem Docker
echo "🐳 Fazendo build da imagem Docker..."
docker build -t $IMAGE_NAME:$VERSION .

# Tag da imagem para ACR
echo "🏷️ Fazendo tag da imagem para ACR..."
docker tag $IMAGE_NAME:$VERSION $REGISTRY_NAME.azurecr.io/$IMAGE_NAME:$VERSION

# Push da imagem para ACR
echo "⬆️ Fazendo push da imagem para ACR..."
docker push $REGISTRY_NAME.azurecr.io/$IMAGE_NAME:$VERSION

# Deploy no AKS
echo "🚀 Fazendo deploy no AKS..."
kubectl apply -f deployment.yaml

# Aguardar deployment ficar pronto
echo "⏳ Aguardando deployment ficar pronto..."
kubectl rollout status deployment/aksapp

# Verificar serviços
echo "📊 Verificando serviços..."
kubectl get svc aksapp-service

echo "🎉 Deploy concluído!"
echo ""
echo "🌐 Para acessar a aplicação:"
echo "1. Execute: kubectl get svc aksapp-service"
echo "2. Copie o EXTERNAL-IP"
echo "3. Acesse: http://<EXTERNAL-IP>/"
echo ""
echo "💡 Deve aparecer: 'Hello AKS from Java!'"
