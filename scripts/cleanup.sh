#!/bin/bash

# Script para limpeza dos recursos do Azure
# CUIDADO: Este script remove todos os recursos criados!

echo "⚠️ ATENÇÃO: Este script irá remover todos os recursos do lab!"
echo "Pressione Ctrl+C para cancelar ou Enter para continuar..."
read

# Variáveis
RESOURCE_GROUP="rg-aks-lab"

echo "🧹 Iniciando limpeza dos recursos..."

# Remover resource group (remove todos os recursos dentro dele)
echo "🗑️ Removendo resource group e todos os recursos..."
az group delete --name $RESOURCE_GROUP --yes --no-wait

echo "✅ Limpeza iniciada!"
echo "💡 Os recursos estão sendo removidos em background."
echo "📝 Verifique no portal do Azure se a remoção foi concluída."
