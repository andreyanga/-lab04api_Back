# Script de Teste da API - PowerShell
# Execute: .\testar-api.ps1

$baseUrl = "http://localhost:8080/api/users"

Write-Host "🧪 Testando API de Usuários" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# 1. Criar usuário 1
Write-Host "1️⃣ Criando usuário João..." -ForegroundColor Yellow
$response1 = curl.exe -X POST -H "Content-Type: application/json" -d '{\"name\":\"João\",\"email\":\"joao@email.com\"}' $baseUrl
Write-Host $response1
Write-Host ""

# Aguardar um pouco
Start-Sleep -Seconds 1

# 2. Criar usuário 2
Write-Host "2️⃣ Criando usuário Maria..." -ForegroundColor Yellow
$response2 = curl.exe -X POST -H "Content-Type: application/json" -d '{\"name\":\"Maria\",\"email\":\"maria@email.com\"}' $baseUrl
Write-Host $response2
Write-Host ""

Start-Sleep -Seconds 1

# 3. Listar todos
Write-Host "3️⃣ Listando todos os usuários..." -ForegroundColor Yellow
curl.exe $baseUrl
Write-Host ""

Start-Sleep -Seconds 1

# 4. Buscar por ID
Write-Host "4️⃣ Buscando usuário com ID 1..." -ForegroundColor Yellow
curl.exe "$baseUrl/1"
Write-Host ""

Start-Sleep -Seconds 1

# 5. Atualizar usuário
Write-Host "5️⃣ Atualizando usuário 1..." -ForegroundColor Yellow
curl.exe -X PUT -H "Content-Type: application/json" -d '{\"name\":\"João Silva\",\"email\":\"joao.silva@email.com\"}' "$baseUrl/1"
Write-Host ""

Start-Sleep -Seconds 1

# 6. Verificar atualização
Write-Host "6️⃣ Verificando atualização..." -ForegroundColor Yellow
curl.exe "$baseUrl/1"
Write-Host ""

Start-Sleep -Seconds 1

# 7. Deletar usuário 2
Write-Host "7️⃣ Deletando usuário 2..." -ForegroundColor Yellow
curl.exe -X DELETE "$baseUrl/2"
Write-Host ""

Start-Sleep -Seconds 1

# 8. Listar novamente
Write-Host "8️⃣ Listando usuários restantes..." -ForegroundColor Yellow
curl.exe $baseUrl
Write-Host ""

Write-Host "✅ Testes concluídos!" -ForegroundColor Green
Write-Host ""
Write-Host "💡 Dica: Acesse http://localhost:8080/h2-console para ver o banco de dados" -ForegroundColor Cyan

