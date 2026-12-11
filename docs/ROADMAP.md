# Roadmap

As etapas abaixo começam pendentes. Só marcar como concluída após anexar logs, métricas ou evidência reproduzível.

## Fase 0 — Preparação do projeto

- [x] Criar repositório dedicado.
- [x] Registrar limites de compatibilidade conhecidos.
- [x] Adicionar CI leve sem Docker.
- [x] Registrar a origem e revisão fixada da toolchain Xenon.\n- [ ] Executar e validar o bootstrap completo da toolchain XSDK no GitHub Actions.
- [ ] Definir dispositivo de teste e método de coleta de logs.

## Fase 1 — Probes do Xbox 360\n\n- [x] Compilar um ELF32 PowerPC de teste pelo workflow libXenon (concluído; não é XEX).\n- [ ] Compilar o XEX nativo pelo workflow XSDK.\n- [x] Validar e publicar o artefato ELF32 de teste.\n- [ ] Verificar metadados XEX e pacote ZIP.\n- [ ] Testar inicialização e saída de console no Xbox 360 real.

- [ ] Inicialização mínima e log serial/arquivo.
- [ ] Identificação da memória disponível para a aplicação.
- [ ] Teste de DNS e conectividade TCP em destinos de teste controlados.
- [ ] Teste de leitura de controle.
- [ ] Relatório de limites de buffers e temporizadores.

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

## Fase 5 — Empacotamento Aurora\n\n- [ ] Gerar ZIP com XEX + `Aurora/User/Import/47464E58/`.\n- [ ] Confirmar o Title ID no Aurora e importar arte via Settings → Assets → Import.\n\n## Fase 6 — Empacotamento e validação final

- [ ] Build reproduzível por GitHub Actions.
- [ ] XEX e dependências licenciadas identificadas.
- [ ] Testes em console real.
- [ ] Release com limitações e logs conhecidos.

## Definição de pronto

O projeto só poderá dizer que executa GeForce NOW quando iniciar uma sessão real por um caminho permitido e reproduzir vídeo, áudio e controles no Xbox 360 sem um PC retransmitindo o stream. Qualquer demonstração menor deve ser descrita exatamente pelo que prova.
