# Decisões técnicas

## ADR-001 — Projeto separado do Orbita

**Status:** aceita.

O GEFORCE-NOW-X360 é separado do Orbita. Orbita permanece uma referência para pesquisa no Xbox 360 e não será modificado por este repositório.

## ADR-002 — Sem Docker no fluxo inicial

**Status:** aceita.

A primeira pipeline usa runners hospedados do GitHub e ferramentas padrão. Não instalar Docker, WSL ou toolchains pesadas no PC do usuário como pré-requisito.

## ADR-003 — Não presumir acesso ao serviço

**Status:** aceita.

A compatibilidade oficial da NVIDIA não lista Xbox 360. A existência de clientes web ou apps oficiais em outras plataformas não equivale a uma API pública de cliente independente.

## ADR-004 — Sem contorno de autenticação ou engenharia reversa de endpoints privados

**Status:** aceita.

Só considerar integração através de interfaces públicas ou autorizadas. Não extrair/reusar sessões ou credenciais, contornar DRM ou imitar o cliente oficial para burlar verificações.

## ADR-005 — Separar testes locais de streaming real

**Status:** aceita.

Testes de decoder, áudio, rede e UI são subsistemas independentes. Não são prova de conexão ao GeForce NOW.
