# 🔐 wireguard-vpn-docker-lab

Laboratório prático de VPN Site-to-Site com **WireGuard + Docker**.  
Simula duas redes corporativas interligadas por um túnel VPN criptografado — tudo rodando localmente com um único comando.

> Disciplina: Segurança de Sistemas — Seção 5: Laboratório Prático

---

## ⚡ Início Rápido

```powershell
git clone https://github.com/seu-usuario/wireguard-vpn-docker-lab.git
cd wireguard-vpn-docker-lab
docker compose up -d
```

Aguarde ~15 segundos e verifique o túnel:

```powershell
docker exec wg-site-a wg show
```

Se aparecer `latest handshake: X seconds ago` → **túnel ativo ✅**

---

## 🗺️ Topologia da Rede

```
SITE A (Matriz)               Internet (Simulada)        SITE B (Filial)
172.30.1.0/24                 172.30.100.0/24            172.30.2.0/24

┌──────────────────┐          ┌───────────────┐          ┌──────────────────┐
│  web-site-a      │          │               │          │  web-site-b      │
│  172.30.1.x      │          │  VPN Tunnel   │          │  172.30.2.x      │
│                  │          │  WireGuard    │          │                  │
│  wg-site-a       │◄────────►│  UDP 51820    │◄────────►│  wg-site-b       │
│  172.30.1.1      │          │               │          │  172.30.2.1      │
│  172.30.100.10   │          │ 10.200.200.x  │          │  172.30.100.20   │
│                  │          └───────────────┘          │                  │
│  client-site-a   │                                     └──────────────────┘
│  172.30.1.x      │
└──────────────────┘
```

---

## 📋 Pré-requisitos

- **Docker Desktop** — [download](https://www.docker.com/products/docker-desktop/) (habilite WSL2 na instalação)
- **Git** — [download](https://git-scm.com/download/win)
- **PowerShell** (já vem no Windows)

---

## 🧪 Testes de Conectividade

```powershell
# 1. Ver status de todos os containers
docker compose ps

# 2. Status do túnel WireGuard
docker exec wg-site-a wg show

# 3. Ping entre os gateways pelo túnel VPN
docker exec wg-site-a ping -c 4 10.200.200.2

# 4. Descobrir o IP do servidor web do Site B
docker exec web-site-b ip addr

# 5. Acessar o servidor web do Site B a partir do Site A (use o IP do passo 4)
docker exec wg-site-a wget -qO- http://<IP-web-site-b>

# 6. Captura de pacotes criptografados no underlay
docker exec wg-site-a tcpdump -i eth0 -n udp port 51820 -c 10

# 7. Tabela de rotas do cliente
docker exec client-site-a ip route
```

Ou execute o script completo de testes:

```powershell
.\scripts\test-connectivity.ps1
```

---

## 📁 Estrutura do Projeto

```
wireguard-vpn-docker-lab/
├── docker-compose.yml          # Orquestração dos containers
├── configs/
│   ├── wg-site-a/
│   │   └── wg0.conf            # Config WireGuard Site A (chaves já geradas)
│   ├── wg-site-b/
│   │   └── wg0.conf            # Config WireGuard Site B (chaves já geradas)
│   └── nginx/
│       ├── site-a.html         # Página web Site A
│       └── site-b.html         # Página web Site B
└── scripts/
    ├── test-connectivity.ps1   # Testes (Windows/PowerShell)
    └── test-connectivity.sh    # Testes (Linux/macOS)
```

---

## 🧹 Parar o Ambiente

```powershell
# Parar os containers
docker compose down

# Parar e remover redes/volumes
docker compose down -v
```

---

## ⚠️ Segurança

As chaves WireGuard já estão geradas para uso imediato em laboratório.  
**Não use essas chaves em produção** — gere novas com `wg genkey`.  
**Não faça commit das chaves privadas** em repositórios públicos — adicione ao `.gitignore`:

```
configs/wg-site-a/wg0.conf
configs/wg-site-b/wg0.conf
```
