#!/bin/bash
# Laboratório 19 - OpalaTech 2026
# Atividades: NOC, LaTeX com Overleaf
# Softwares: navegador atualizado e utilitários básicos

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/base_user.sh"

verificar_root
atualizar_sistema
criar_usuario_evento

instalar_pacotes \
  curl wget git ca-certificates gnupg lsb-release \
  firefox chromium-browser \
  net-tools iputils-ping traceroute dnsutils nmap

mkdir -p /opt/opalatech2026/lab19
cat > /opt/opalatech2026/lab19/LEIA-ME.txt <<'TXT'
Laboratório 19 - OpalaTech 2026

Instalado por este script:
- Navegadores atualizados para uso do Overleaf e ferramentas web
- Utilitários básicos de rede para apoio à oficina de NOC

Observação:
- O relatório indica que o minicurso de LaTeX com Overleaf utilizará navegador web.
TXT

finalizar
