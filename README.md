# GEFORCE-NOW-X360

**Pesquisa de viabilidade de um cliente nativo GeForce NOW para Xbox 360 (RGH/JTAG).**

> Estado: pesquisa inicial. Ainda não existe cliente funcional, login, streaming, decodificador integrado ou build XEX. O projeto não deve apresentar protótipos de interface como prova de streaming.

## Objetivo

Investigar, com testes reproduzíveis, se um Xbox 360 modificado pode executar um cliente nativo capaz de acessar o GeForce NOW diretamente, sem um PC retransmitindo a imagem.

O alvo é o console Xbox 360 RGH/JTAG. O projeto será desenvolvido pelo GitHub e GitHub Actions, evitando Docker e ferramentas pesadas no computador local.

## Situação técnica

- A NVIDIA documenta o GeForce NOW para plataformas e navegadores específicos; Xbox 360 não aparece na lista oficial de compatibilidade.
- A NVIDIA documenta streaming em navegador e codecs como H.264, mas isso não equivale a disponibilizar uma API pública para clientes de terceiros.
- O projeto Orbita é uma referência técnica independente para Xbox 360 e Xbox Cloud Gaming. Ele não é um cliente GeForce NOW e seu código não deve ser tratado como compatível por simples troca de serviço.
- O primeiro marco é provar a viabilidade de rede, decodificação, áudio e entrada no hardware real antes de desenvolver login ou sessão.

Fontes oficiais e referências estão em [docs/FEASIBILITY.md](docs/FEASIBILITY.md).

## Princípios

1. Não contornar autenticação, DRM, filas, controles de acesso ou mecanismos de segurança da NVIDIA.
2. Não copiar tokens, cookies ou sessões de outro cliente.
3. Não presumir ou inventar endpoints privados.
4. Não distribuir bibliotecas proprietárias ou arquivos extraídos de aplicativos sem autorização.
5. Identificar claramente testes, simulações e funcionalidades realmente comprovadas.
6. Parar e reavaliar o escopo se não existir uma interface de acesso permitida e tecnicamente utilizável.

## Estrutura

- `docs/FEASIBILITY.md`: compatibilidade documentada e limites conhecidos.
- `docs/ARCHITECTURE.md`: arquitetura experimental e gates técnicos.
- `docs/ROADMAP.md`: etapas técnicas e critérios de conclusão.
- `docs/BUILD-PLAN.md`: plano sequenciado das próximas builds, versões e critérios de aceite.
- `docs/DECISIONS.md`: decisões técnicas registradas.
- `app/`: prévia nativa XEX baseada em XSDK.
- `assets/cover.svg`: arte fonte para importação no Aurora.
- `tools/build_aurora_assets.py`: gera os PNGs em `Aurora/User/Import/<TitleID>/`.
- `docs/AURORA-PACKAGE.md`: instruções do pacote XEX/Aurora.
- `docs/XENON-TOOLCHAIN.md`: toolchain Xbox 360 fixada e build sem Docker.
- `probe/`: probe mínimo de inicialização/controle para compilar como ELF32.
- `scripts/validate_docs.py`: validação leve da estrutura documental.
- `.github/workflows/validate.yml`: CI sem Docker.

## Desenvolvimento

A validação documental roda em GitHub Actions com Python padrão. O workflow manual **Build Xenon probe** compila um ELF32 PowerPC de teste usando libXenon, sem Docker. Esse ELF ainda não é um XEX e não é um cliente GeForce NOW.

Consulte [ROADMAP.md](docs/ROADMAP.md) antes de marcar qualquer etapa como concluída.

## Aviso

Projeto comunitário, experimental e não oficial. Não é afiliado, endossado ou patrocinado pela NVIDIA ou Microsoft. GeForce NOW, NVIDIA e Xbox são marcas de seus respectivos titulares.

## CI

A validação documental é executada automaticamente em pushes para `main`, pull requests e execução manual pelo GitHub Actions.
