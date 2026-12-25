#!/bin/bash
# Instala ou atualiza o Estrada Fora na Steam Deck (e noutros Linux de 64 bits).
#   curl -fsSL https://github.com/Qwerty-PT/estrada-fora-jogo/releases/latest/download/instalar.sh | bash
# Para remover:
#   curl -fsSL https://github.com/Qwerty-PT/estrada-fora-jogo/releases/latest/download/instalar.sh | bash -s -- --remover
principal() {   # tudo numa função: se a ligação cair a meio do script, não corre nada
  set -u
  local base="${ESTRADAFORA_URL:-https://github.com/Qwerty-PT/estrada-fora-jogo/releases/latest/download}" pai="${ESTRADAFORA_PASTA:-$HOME/Jogos}"
  local jogo="$pai/Estrada Fora" dados versao soma fich livre; tmp=""   # tmp é global: o trap corre depois de a função acabar
  falha() { echo; echo "Não deu: $1"; exit 1; }
  if [ "${1:-}" = "--remover" ]; then
    rm -f "$HOME/.local/share/applications/estradafora.desktop"
    if [ -f "$jogo/Estrada Fora" ]; then rm -rf "$jogo"; echo "Jogo removido. Os carros ganhos e as escolhas ficam guardados."; else echo "O jogo não está em $jogo."; fi
    echo "Na Steam, remove também o atalho: Estrada Fora > Gerir > Remover jogo não Steam."; exit 0
  fi
  echo "== Estrada Fora =="
  [ "$(uname -m)" = x86_64 ] || falha "o jogo precisa de um computador de 64 bits (x86_64)."
  for c in curl tar sha256sum sed; do command -v $c >/dev/null || falha "falta o programa «$c»."; done
  dados="$(curl -fsSL --retry 3 "$base/versao.json")" || falha "não consegui falar com o GitHub. Vê se tens internet."
  campo() { printf '%s' "$dados" | tr -d '\n' | sed -n "s/.*\"linux\"[^}]*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p"; }
  versao="$(printf '%s' "$dados" | tr -d '\n' | sed -n 's/^[^{]*{[[:space:]]*"versao"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')"; fich="$(campo ficheiro)"; soma="$(campo sha256)"
  [ -n "$versao" ] && [ -n "$fich" ] && [ ${#soma} -eq 64 ] || falha "a informação da versão está incompleta."
  if [ -x "$jogo/Estrada Fora" ] && [ "$(cat "$jogo/versao.txt" 2>/dev/null)" = "$versao" ]; then echo "Já tens a versão $versao. Vou só confirmar o atalho."
  else
    mkdir -p "$pai" || falha "não consigo escrever em $pai."
    livre="$(df -Pk "$pai" | awk 'NR==2{print $4}')"; [ "${livre:-0}" -gt 512000 ] || falha "faltam pelo menos 500 MB livres em $pai."
    tmp="$(mktemp -d "$pai/.estradafora.XXXXXX")" || falha "não consigo criar uma pasta temporária."
    trap '[ -n "${tmp:-}" ] && rm -rf "$tmp"' EXIT
    echo "A descarregar a versão $versao…"; curl -fL --retry 3 --progress-bar -o "$tmp/jogo.tar.gz" "$base/$fich" || falha "o download falhou a meio. Corre outra vez."
    echo "$soma  $tmp/jogo.tar.gz" | sha256sum -c --status 2>/dev/null || falha "o ficheiro chegou estragado. Corre outra vez."
    echo "A extrair…"; tar -xzf "$tmp/jogo.tar.gz" -C "$tmp" && [ -f "$tmp/Estrada Fora/Estrada Fora" ] || falha "não consegui extrair o jogo."
    echo "$versao" > "$tmp/Estrada Fora/versao.txt"
    [ -e "$jogo" ] && { mv "$jogo" "$tmp/antigo" || falha "não consegui trocar a versão antiga. Fecha o jogo e tenta outra vez."; }
    mv "$tmp/Estrada Fora" "$jogo" || { [ -e "$tmp/antigo" ] && mv "$tmp/antigo" "$jogo"; falha "não consegui pôr o jogo em $jogo."; }
    echo "Versão $versao em $jogo"
  fi
  bash "$jogo/instalar.sh"
}
principal "$@"
