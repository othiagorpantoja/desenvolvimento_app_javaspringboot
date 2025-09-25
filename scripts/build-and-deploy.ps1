# Script PowerShell para build e deploy da aplicação
# Execute este script após o setup do Azure

Write-Host "🔨 Iniciando build e deploy da aplicação..." -ForegroundColor Green

# Variáveis
$REGISTRY_NAME = "aksregistry123"
$IMAGE_NAME = "aksapp"
$VERSION = "1.0"

Write-Host "📋 Configurando variáveis:" -ForegroundColor Yellow
Write-Host "  Registry: $REGISTRY_NAME"
Write-Host "  Image: $IMAGE_NAME"
Write-Host "  Version: $VERSION"

# Build da aplicação
Write-Host "🏗️ Fazendo build da aplicação com Maven..." -ForegroundColor Cyan
mvn clean package

# Build da imagem Docker
Write-Host "🐳 Fazendo build da imagem Docker..." -ForegroundColor Cyan
docker build -t "$IMAGE_NAME`:$VERSION" .

# Tag da imagem para ACR
Write-Host "🏷️ Fazendo tag da imagem para ACR..." -ForegroundColor Cyan
docker tag "$IMAGE_NAME`:$VERSION" "$REGISTRY_NAME.azurecr.io/$IMAGE_NAME`:$VERSION"

# Push da imagem para ACR
Write-Host "⬆️ Fazendo push da imagem para ACR..." -ForegroundColor Cyan
docker push "$REGISTRY_NAME.azurecr.io/$IMAGE_NAME`:$VERSION"

# Deploy no AKS
Write-Host "🚀 Fazendo deploy no AKS..." -ForegroundColor Cyan
kubectl apply -f deployment.yaml

# Aguardar deployment ficar pronto
Write-Host "⏳ Aguardando deployment ficar pronto..." -ForegroundColor Cyan
kubectl rollout status deployment/aksapp

# Verificar serviços
Write-Host "📊 Verificando serviços..." -ForegroundColor Cyan
kubectl get svc aksapp-service

Write-Host "🎉 Deploy concluído!" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 Para acessar a aplicação:" -ForegroundColor Yellow
Write-Host "1. Execute: kubectl get svc aksapp-service"
Write-Host "2. Copie o EXTERNAL-IP"
Write-Host "3. Acesse: http://<EXTERNAL-IP>/"
Write-Host ""
Write-Host "💡 Deve aparecer: 'Hello AKS from Java!'"
