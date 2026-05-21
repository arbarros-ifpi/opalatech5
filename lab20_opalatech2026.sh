#!/bin/bash
# Laboratório 20 - OpalaTech 2026
# Atividades: Agentes de IA com n8n e PostgreSQL para Aplicações Web
# Softwares: PostgreSQL, n8n, Node.js, npm, VS Code, navegador atualizado

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/base_user.sh"

verificar_root
atualizar_sistema
criar_usuario_evento

instalar_pacotes \
  curl wget git ca-certificates gnupg lsb-release apt-transport-https \
  firefox chromium-browser \
  postgresql postgresql-contrib \
  nodejs npm

# Instala n8n globalmente via npm
npm install -g n8n

# Instala VS Code via repositório oficial Microsoft
install -m 0755 -d /etc/apt/keyrings
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > /etc/apt/keyrings/packages.microsoft.gpg
chmod go+r /etc/apt/keyrings/packages.microsoft.gpg
echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list
apt update
instalar_pacotes code

systemctl enable postgresql || true
systemctl start postgresql || true

mkdir -p /opt/opalatech2026/lab20
cat > /opt/opalatech2026/lab20/LEIA-ME.txt <<'TXT'
Laboratório 20 - OpalaTech 2026

Instalado por este script:
- PostgreSQL e postgresql-contrib
- Node.js e npm
- n8n via npm global
- Visual Studio Code
- Navegadores atualizados

Para iniciar o n8n manualmente:
  n8n

Atenção:
- Contas externas, como Telegram, Groq Cloud e GitHub, devem ser criadas/acessadas pelos participantes ou responsáveis.
TXT

finalizar
