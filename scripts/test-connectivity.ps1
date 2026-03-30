# test-connectivity.ps1 — Script de testes para o Lab VPN WireGuard
# Execute no PowerShell dentro da pasta vpn-lab

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "   LAB VPN WireGuard — Testes de Conexão" -ForegroundColor Cyan
Write-Host "=========================================`n" -ForegroundColor Cyan

function Test-VPN {
    param($Title, $Command)
    Write-Host "--- $Title ---" -ForegroundColor Yellow
    Invoke-Expression $Command
    Write-Host ""
}

Test-VPN "Status dos Containers" "docker compose ps"
Test-VPN "WireGuard Status — Site A" "docker exec wg-site-a wg show"
Test-VPN "WireGuard Status — Site B" "docker exec wg-site-b wg show"
Test-VPN "Ping Gateway A → Gateway B (túnel VPN)" "docker exec wg-site-a ping -c 4 10.200.200.2"
Test-VPN "Ping Cliente A → Gateway B via VPN" "docker exec client-site-a ping -c 4 10.200.200.2"
Test-VPN "HTTP: Cliente A → Servidor Web Site B" "docker exec client-site-a wget -qO- http://172.30.2.100"
Test-VPN "Tabela de Rotas — Cliente Site A" "docker exec client-site-a ip route"

Write-Host "==========================================" -ForegroundColor Green
Write-Host "  Testes concluídos!" -ForegroundColor Green
Write-Host "==========================================`n" -ForegroundColor Green
