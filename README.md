# Lab AKS - Deploy de App Java Spring Boot

Este projeto implementa um lab completo para deploy de uma aplicação Java Spring Boot no Azure Kubernetes Service (AKS).

## 🔹 Pré-requisitos

- Conta gratuita no Azure
- Azure CLI instalada
- kubectl instalado
- Java 17 + Maven instalados
- Docker instalado

## 📁 Estrutura do Projeto

```
├── src/main/java/com/lab/App.java    # Aplicação Spring Boot
├── pom.xml                           # Configuração Maven
├── Dockerfile                        # Containerização
├── deployment.yaml                   # Manifestos Kubernetes
├── scripts/
│   ├── setup-azure.sh               # Setup inicial do Azure
│   ├── build-and-deploy.sh          # Build e deploy
│   └── cleanup.sh                   # Limpeza de recursos
└── README.md                        # Este arquivo
```

## 🚀 Execução Rápida (Automática)

### 1. Setup do Azure
```bash
chmod +x scripts/setup-azure.sh
./scripts/setup-azure.sh
```

### 2. Build e Deploy
```bash
chmod +x scripts/build-and-deploy.sh
./scripts/build-and-deploy.sh
```

### 3. Testar a Aplicação
```bash
kubectl get svc aksapp-service
```
Copie o EXTERNAL-IP e acesse: `http://<EXTERNAL-IP>/`

## 🔧 Execução Manual (Passo a Passo)

### Passo 1 - Login e Grupo de Recursos
```bash
# Login no Azure
az login

# Definir a subscription (caso tenha mais de uma)
az account set --subscription "<subscription-id>"

# Criar resource group
az group create --name rg-aks-lab --location eastus
```

### Passo 2 - Criar Cluster AKS
```bash
# Criar cluster AKS com 1 nó
az aks create \
  --resource-group rg-aks-lab \
  --name aks-lab \
  --node-count 1 \
  --enable-addons monitoring \
  --generate-ssh-keys

# Conectar o kubectl
az aks get-credentials --resource-group rg-aks-lab --name aks-lab
kubectl get nodes
```

### Passo 3 - Build da Aplicação
```bash
# Build com Maven
mvn clean package

# Build da imagem Docker
docker build -t aksapp:1.0 .
```

### Passo 4 - Criar Azure Container Registry (ACR)
```bash
# Criar ACR
az acr create --resource-group rg-aks-lab --name aksregistry123 --sku Basic

# Login no ACR
az acr login --name aksregistry123

# Tag da imagem
docker tag aksapp:1.0 aksregistry123.azurecr.io/aksapp:1.0

# Push da imagem
docker push aksregistry123.azurecr.io/aksapp:1.0
```

### Passo 5 - Deploy no AKS
```bash
# Aplicar deployment
kubectl apply -f deployment.yaml

# Verificar serviços
kubectl get svc aksapp-service
```

### Passo 6 - Testar
```bash
# Pegar o EXTERNAL-IP
kubectl get svc aksapp-service

# Acessar no navegador
http://<EXTERNAL-IP>/
```

**Resultado esperado:** `Hello AKS from Java!`

## 🧹 Limpeza

Para remover todos os recursos criados:

```bash
chmod +x scripts/cleanup.sh
./scripts/cleanup.sh
```

Ou manualmente:
```bash
az group delete --name rg-aks-lab --yes
```

## 📊 Verificação do Deploy

### Verificar Pods
```bash
kubectl get pods
```

### Verificar Deployments
```bash
kubectl get deployments
```

### Verificar Services
```bash
kubectl get services
```

### Logs da Aplicação
```bash
kubectl logs -l app=aksapp
```

## 🎯 Objetivos do Lab

✅ Criar um cluster AKS  
✅ Dockerizar uma aplicação Spring Boot  
✅ Publicar imagem no Azure Container Registry  
✅ Fazer deploy no AKS via kubectl  
✅ Expor serviço com LoadBalancer  

## 💡 Próximos Passos

Este lab pode ser estendido com:
- Azure Database for PostgreSQL
- ConfigMaps e Secrets
- CI/CD com GitHub Actions
- Health checks e probes
- Horizontal Pod Autoscaler
- Ingress controller
- Monitoring com Azure Monitor

## 🆘 Troubleshooting

### Erro de conexão com ACR
```bash
az aks update -n aks-lab -g rg-aks-lab --attach-acr aksregistry123
```

### Verificar status do cluster
```bash
az aks show -n aks-lab -g rg-aks-lab
```

### Reset do kubectl context
```bash
az aks get-credentials --resource-group rg-aks-lab --name aks-lab --overwrite-existing
```
