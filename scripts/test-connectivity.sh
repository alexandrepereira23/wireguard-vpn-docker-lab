#!/bin/bash
# test-connectivity.sh — Script de testes (Linux/macOS)

echo -e "\n========================================="
echo "   LAB VPN WireGuard — Testes de Conexão"
echo -e "=========================================\n"

echo "--- [1] Status dos Containers ---"
docker compose ps

echo -e "\n--- [2] WireGuard Status — Site A ---"
docker exec wg-site-a wg show

echo -e "\n--- [3] WireGuard Status — Site B ---"
docker exec wg-site-b wg show

echo -e "\n--- [4] Ping Gateway A → Gateway B (túnel VPN) ---"
docker exec wg-site-a ping -c 4 10.200.200.2

echo -e "\n--- [5] Ping Cliente A → Gateway B via VPN ---"
docker exec client-site-a ping -c 4 10.200.200.2

echo -e "\n--- [6] HTTP: Cliente A → Servidor Web Site B ---"
docker exec client-site-a wget -qO- http://10.0.2.100

echo -e "\n--- [7] Tabela de rotas — Cliente Site A ---"
docker exec client-site-a ip route

echo -e "\n========================================="
echo "  Testes concluídos!"
echo -e "=========================================\n"
