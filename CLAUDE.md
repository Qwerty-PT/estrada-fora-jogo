# Estrada Fora: jogos prontos (repositório público)

- Aqui só há o README, o `versao.json`, o `instalar.sh` e as releases. O código está no repositório privado `Qwerty-PT/estrada-fora`. **Nunca pôr aqui código nem ficheiros do projeto.**
- Tudo em PT-PT. Página do jogo: https://cantinhodonuno.com/estradafora/

## Publicar uma versão nova
Faz-se no repositório privado, no PC Windows do Nuno: subir a versão no `project.godot`, escrever `site/novidades.md`, guardar no Git e dar dois cliques em `Publicar Estrada Fora.bat`. O comando exporta os pacotes, cria a release e atualiza aqui o `versao.json` e o `instalar.sh`, que a página do jogo lê de `raw.githubusercontent.com`.

- O `versao.json` tem o endereço (`url`) de cada pacote. Na 0.14 os downloads vêm do cantinhodonuno.com e o pacote do instalador vem do ramo `pacote-0.14`; quando se publicar pela primeira vez com o comando, passam todos para as releases, sem mexer no site.
- Ramos `pacote-X.Y`: só têm o pacote da Steam Deck. Não juntar ao `main`.
- Não mudar o `versao.json` à mão antes de a release existir.

Ficheiros: `EstradaFora-Windows.zip`, `EstradaFora-Mac.zip`, `EstradaFora-Linux.tar.gz`, `EstradaFora-SteamDeck.zip`, `EstradaFora-SteamDeck.tar.xz` (para o instalador), `versao.json` (lido pelo instalador), `SHA256.txt`, `instalar.sh`, `Instalar-Estrada-Fora.desktop`.
