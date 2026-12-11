# Pacote Aurora

## O que será incluído

O workflow `Build Xbox 360 XEX and Aurora ZIP` produz:
- `GEFORCE-NOW-X360/GEFORCE-NOW-X360.xex`: título homebrew com Title ID `47464E58` e nome no metadata XEX.
- `Aurora/User/Import/47464E58/`: cover, background, ícone, banner e metadados no formato de importação do Aurora.
- Licenças do XSDK usadas na compilação.

## Instalação

1. Extraia a pasta `GEFORCE-NOW-X360` do ZIP para `Hdd1:\Apps\GEFORCE-NOW-X360\` (ou outra pasta que seu Aurora já escaneie).
2. Copie a pasta `Aurora\User\Import\47464E58\` do ZIP para dentro da pasta `User\Import\` da sua instalação real do Aurora. Não substitua a pasta Aurora inteira.
3. No Aurora, adicione a pasta do aplicativo em **Settings → Content → Manage Paths** como Applications (profundidade que alcance o XEX) e faça um rescan.
4. Confirme que o título aparece com o nome **GEFORCE NOW X360**. Depois, abra **Settings → Assets → Import** para importar a capa e os demais recursos.
5. Reinicie o Aurora para atualizar a biblioteca.

O pacote usa o formato de importação do Aurora (`User/Import/<TitleID>/cover.png`, `background.png`, `icon.png`, `banner.png` e arquivos de texto). O Aurora precisa escanear o XEX antes de importar a arte. Não é necessário editar `content.db` nem copiar manualmente `GC<TID>.asset` para uma pasta com Content ID desconhecido.

## O que esta build realmente faz

O XEX desta etapa é uma prévia nativa: abre o modo de vídeo, desenha o estado atual do projeto e lê A/Back para sair. A tela informa explicitamente que streaming e conexão NVIDIA ainda não estão implementados. O XEX pode ser validado pelo pipeline; somente um teste num Xbox 360 RGH/JTAG real confirma inicialização no hardware.

Esta build NÃO inicia sessão GeForce NOW, NÃO autentica na NVIDIA e NÃO transmite jogos.

## Requisitos

Xbox 360 RGH/JTAG que permita executar homebrew unsigned XEX e Aurora configurado para escanear a pasta do aplicativo.
