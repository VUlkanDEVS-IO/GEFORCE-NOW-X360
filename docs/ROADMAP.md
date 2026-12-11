# Roadmap

As etapas abaixo começam pendentes. Só marcar como concluída após anexar logs, métricas ou evidência reproduzível.

## Fase 0 — Preparação do projeto

- [x] Criar repositório dedicado.
- [x] Registrar limites de compatibilidade conhecidos.
- [x] Adicionar CI leve sem Docker.
- [x] Fixar a revisão do XSDK para a build XEX.
- [x] Criar arte fonte e gerador de recursos no formato Aurora Import.
- [ ] Confirmar build XEX pelo GitHub Actions.
- [ ] Confirmar pacote ZIP e metadados do XEX.

## Fase 1 — Probes e inicialização do Xbox 360

- [x] Compilar e publicar um ELF32 PowerPC de teste com libXenon (alvo XeLL; não é XEX).
- [ ] Compilar o XEX nativo de preview com XSDK.
- [ ] Testar inicialização e saída de controle num Xbox 360 RGH/JTAG real.
- [ ] Registrar logs de inicialização, memória e vídeo.

## Fase 2 — Pipeline audiovisual local

- [ ] Selecionar um clipe H.264 de teste com licença compatível.
- [ ] Verificar opções legais de decodificação no Xenon.
- [ ] Medir FPS, frames perdidos, latência e memória.
- [ ] Testar áudio e sincronização.
- [ ] Gerar relatório de compatibilidade no hardware real.

## Fase 3 — Gate de integração NVIDIA

- [ ] Encontrar documentação pública ou autorização explícita para cliente independente.
- [ ] Confirmar método permitido de autenticação.
- [ ] Confirmar interface permitida de sessão e transporte.
- [ ] Reavaliar memória, codec e rede diante dos requisitos documentados.

**Gate:** não avançar para integração de sessão se não houver interface pública/autorizada. Não contornar autenticação ou proteções.

## Fase 4 — Protótipo de cliente

- [ ] Somente após aprovação do gate de integração.
- [ ] UI básica e estados honestos de conexão.
- [ ] Controle, vídeo e áudio integrados.
- [ ] Teste contínuo em console real.

## Fase 5 — Pacote Aurora

- [ ] Gerar ZIP com XEX e `Aurora/User/Import/47464E58/`.
- [ ] Confirmar o Title ID no Aurora.
- [ ] Importar capa, fundo, ícone e banner por Settings → Assets → Import.
- [ ] Validar a aparência e o lançamento do app no Aurora.

## Fase 6 — Release

- [ ] Build reproduzível por GitHub Actions.
- [ ] XEX e dependências licenciadas identificadas.
- [ ] Testes em console real.
- [ ] Release com limitações e logs conhecidos.

## Definição de pronto

O projeto só poderá dizer que executa GeForce NOW quando iniciar uma sessão real por um caminho permitido e reproduzir vídeo, áudio e controles no Xbox 360 sem um PC retransmitindo o stream. Qualquer demonstração menor deve ser descrita exatamente pelo que prova.
