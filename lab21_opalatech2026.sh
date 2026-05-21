#!/bin/bash
# Laboratório 21 - OpalaTech 2026
# Atividades: Blockchain e Produtividade Acadêmica
# Softwares: Docker, Docker Compose, Node.js, TypeScript, VS Code, Insomnia, navegador atualizado

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/base_user.sh"

verificar_root
atualizar_sistema
criar_usuario_evento

instalar_pacotes \
  curl wget git ca-certificates gnupg lsb-release apt-transport-https \
  firefox chromium-browser \
  nodejs npm

# Docker oficial
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg
. /etc/os-release
UBUNTU_CODENAME="${UBUNTU_CODENAME:-$VERSION_CODENAME}"
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $UBUNTU_CODENAME stable" > /etc/apt/sources.list.d/docker.list
apt update
instalar_pacotes docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

usermod -aG docker "$USUARIO"
systemctl enable docker || true
systemctl start docker || true

# TypeScript
npm install -g typescript ts-node

# VS Code
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > /etc/apt/keyrings/packages.microsoft.gpg
chmod go+r /etc/apt/keyrings/packages.microsoft.gpg
echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list
apt update
instalar_pacotes code

# Insomnia via .deb mais recente estável apontado pelo repositório de releases; se falhar, segue sem interromper.
mkdir -p /opt/opalatech2026/downloads
if wget -O /opt/opalatech2026/downloads/insomnia.deb "https://updates.insomnia.rest/downloads/ubuntu/latest?app=com.insomnia.app&source=website"; then
  apt install -y /opt/opalatech2026/downloads/insomnia.deb || apt --fix-broken install -y
else
  echo "Não foi possível baixar o Insomnia automaticamente. Use Thunder Client no VS Code como alternativa."
fi

mkdir -p /opt/opalatech2026/lab21
cat > /opt/opalatech2026/lab21/LEIA-ME.txt <<'TXT'
Laboratório 21 - OpalaTech 2026

Instalado por este script:
- Docker Engine e Docker Compose Plugin
- Node.js e npm
- TypeScript e ts-node
- Visual Studio Code
- Insomnia, quando o download estiver disponível
- Navegadores atualizados

Observações:
- Docker Desktop não é instalado por padrão, pois no Linux o Docker Engine costuma ser mais adequado para laboratório.
- Hyperledger FireFly normalmente deve ser instalado/configurado conforme o roteiro do minicurso, usando Docker.
- Google Drive, Trello e Notion serão usados via navegador.
- Após instalar Docker, reinicie a sessão para o grupo docker ser aplicado ao usuário opalatech2026.
TXT

finalizar
