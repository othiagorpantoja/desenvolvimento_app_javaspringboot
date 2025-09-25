# Script PowerShell para limpeza dos recursos do Azure
# CUIDADO: Este script remove todos os recursos criados!

Write-Host "⚠️ ATENÇÃO: Este script irá remover todos os recursos do lab!" -ForegroundColor Red
$confirmation = Read-Host "Digite 'sim' para continuar ou qualquer outra coisa para cancelar"

if ($confirmation -eq "sim") {
    # Variáveis
    $RESOURCE_GROUP = "rg-aks-lab"

    Write-Host "🧹 Iniciando limpeza dos recursos..." -ForegroundColor Yellow

    # Remover resource group (remove todos os recursos dentro dele)
    Write-Host "🗑️ Removendo resource group e todos os recursos..." -ForegroundColor Cyan
    az group delete --name $RESOURCE_GROUP --yes --no-wait

    Write-Host "✅ Limpeza iniciada!" -ForegroundColor Green
    Write-Host "💡 Os recursos estão sendo removidos em background." -ForegroundColor Yellow
    Write-Host "📝 Verifique no portal do Azure se a remoção foi concluída." -ForegroundColor Yellow
} else {
    Write-Host "❌ Operação cancelada pelo usuário." -ForegroundColor Red
}
