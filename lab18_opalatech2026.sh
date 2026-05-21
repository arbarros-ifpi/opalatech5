#!/bin/bash
# Laboratório 18 - OpalaTech 2026
# Atividades: Red Team e Introdução a Banco de Dados com MySQL
# Softwares: VirtualBox, Kali Linux/Metasploitable via imagem externa, MySQL client, navegador atualizado

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/base_user.sh"

verificar_root
atualizar_sistema
criar_usuario_evento

instalar_pacotes \
  curl wget git unzip p7zip-full ca-certificates gnupg lsb-release \
  firefox chromium-browser \
  virtualbox virtualbox-ext-pack \
  mysql-client

usermod -aG vboxusers "$USUARIO" || true

mkdir -p /opt/opalatech2026/lab18
cat > /opt/opalatech2026/lab18/LEIA-ME.txt <<'TXT'
Laboratório 18 - OpalaTech 2026

Instalado por este script:
- Navegadores atualizados
- VirtualBox
- MySQL Command Line Client

Atenção:
- Kali Linux e Metasploitable 2 normalmente devem ser baixados/importados como imagens de VM.
- Por segurança e tamanho dos arquivos, este script não baixa automaticamente imagens de máquinas vulneráveis.
- Após baixar as imagens oficiais/autorizadas, importe-as manualmente no VirtualBox.
TXT

finalizar
