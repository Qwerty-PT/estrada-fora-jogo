# Estrada Fora: jogos prontos (repositório público)

- Aqui só há o README e as releases. O código está no repositório privado `Qwerty-PT/estrada-fora`. **Nunca pôr aqui código nem ficheiros do projeto.**
- Tudo em PT-PT. Página do jogo: https://cantinhodonuno.com/estradafora/

## Publicar uma versão nova
1. No repositório privado: subir a versão no `project.godot`, escrever `site/novidades.md` e exportar os quatro pacotes.
2. `python3 site/pacote.py pasta_dos_pacotes saida` junta os oito ficheiros da release.
3. Criar a release `vX.Y` neste repositório, marcada como "latest" (não como pré-lançamento), e enviar os oito ficheiros **sem lhes mudar o nome**.
4. Testar o comando do README. Os endereços `releases/latest/download/...` passam sozinhos para a versão nova.
5. Na página do jogo, mudar o número da versão, os tamanhos, as somas SHA-256 e as novidades.

Ficheiros: `EstradaFora-Windows.zip`, `EstradaFora-Mac.zip`, `EstradaFora-Linux.tar.gz`, `EstradaFora-SteamDeck.zip`, `versao.json` (lido pelo instalador), `SHA256.txt`, `instalar.sh`, `Instalar-Estrada-Fora.desktop`.
