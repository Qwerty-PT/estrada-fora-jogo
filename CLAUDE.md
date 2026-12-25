# Estrada Fora: jogos prontos (repositório público)

- Aqui só há o README, o `versao.json`, o `instalar.sh` e as releases. O código está no repositório privado `Qwerty-PT/estrada-fora`. **Nunca pôr aqui código nem ficheiros do projeto.**
- Tudo em PT-PT. Página do jogo: https://cantinhodonuno.com/estradafora/

## Publicar uma versão nova
Faz-se no repositório privado, no Mac do Nuno: subir a versão no `project.godot`, escrever `site/novidades.md`, guardar no Git e correr `bash ferramentas/publicar.sh`. O comando exporta os pacotes, cria a release e atualiza aqui o `versao.json` e o `instalar.sh`, que a página do jogo lê de `raw.githubusercontent.com`.

- A release fica sempre como "latest" e os nomes dos ficheiros nunca mudam: a página e o instalador usam `releases/latest/download/`.
- Não mudar o `versao.json` à mão antes de a release existir.

Ficheiros: `EstradaFora-Windows.zip`, `EstradaFora-Mac.zip`, `EstradaFora-Linux.tar.gz`, `EstradaFora-SteamDeck.zip`, `versao.json` (lido pelo instalador), `SHA256.txt`, `instalar.sh`, `Instalar-Estrada-Fora.desktop`.
