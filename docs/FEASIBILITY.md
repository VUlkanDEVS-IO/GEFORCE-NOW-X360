# Estudo de viabilidade

**Última revisão:** 11 de dezembro de 2026  
**Status:** avaliação preliminar; nenhum teste de streaming no Xbox 360 foi realizado.

## 1. Compatibilidade oficial

A página de requisitos da NVIDIA apresenta uma relação de sistemas, dispositivos e navegadores compatíveis. Para navegador, ela lista versões específicas de Chrome, Edge, Firefox, Opera GX e Safari, dependendo do sistema operacional. Xbox 360 não é listado como plataforma compatível.

- [NVIDIA — requisitos de sistema do GeForce NOW](https://www.nvidia.com/en-us/geforce-now/system-reqs/)
- [NVIDIA — perguntas frequentes (PT-BR)](https://www.nvidia.com/pt-br/geforce-now/faq/)
- [NVIDIA — dispositivos não suportados](https://www.nvidia.com/en-us/geforce-now/unsupported-device/)

Isso significa que não há suporte oficial documentado para executar o serviço diretamente no Xbox 360. Não prova, por si só, que toda experiência técnica seja impossível, mas eleva bastante o risco.

## 2. Streaming e codecs

A NVIDIA informa que o GeForce NOW pode selecionar AV1, H.265 ou H.264 conforme dispositivo, sistema, navegador, GPU e disponibilidade do servidor. A disponibilidade do codec é condicionada à plataforma e às configurações da sessão.

- [NVIDIA Support — codecs do GeForce NOW](https://nvidia.custhelp.com/app/answers/detail/a_id/5824)

A existência de H.264 em plataformas suportadas **não comprova** que o Xbox 360 consiga decodificar o fluxo real do serviço, nem que exista uma interface de sessão utilizável por um cliente independente.

## 3. Pontos que precisam ser provados no console

1. Acesso de rede estável ao serviço e a uma interface de sessão permitida.
2. Disponibilidade de um mecanismo de autenticação oficialmente utilizável por um cliente independente.
3. Transporte de mídia compatível com as interfaces públicas e permitidas.
4. Decodificação de vídeo no Xbox 360 com latência e taxa de quadros aceitáveis.
5. Reprodução de áudio sincronizada.
6. Mapeamento de controles e feedback de entrada.
7. Memória, buffers e estabilidade durante uma sessão longa.

Cada item precisa de evidência de hardware ou documentação. Uma tela de login, mockup ou teste local de vídeo não demonstra conectividade com GeForce NOW.

## 4. Plataforma de desenvolvimento do Xbox 360\n\nO caminho homebrew documentado pelo Free60 é a toolchain Xenon com libXenon, uma biblioteca bare-metal para o Xbox 360. O alvo é PowerPC e requer compilador próprio; um executável ARM/x86 não serve. A instalação manual é documentada e não exige Docker. A revisão e as limitações da toolchain estão em [XENON-TOOLCHAIN.md](XENON-TOOLCHAIN.md).\n\n## 5. Orbita como referência

O Orbita é uma referência independente direcionada ao Xbox 360 e ao Xbox Cloud Gaming. Ele pode ajudar a estudar organização de projeto, toolchain Xenon, controle, interface e empacotamento para o console. Não é uma implementação GeForce NOW.

- [Repositório Orbita](https://github.com/Ruanzinh/orbita)
- [Site do projeto Orbita](https://x360.pistatrack.com)

Não presumir compatibilidade de autenticação, protocolo, catálogo ou transporte entre os serviços.

## 6. Conclusão preliminar

**Risco técnico: alto / viabilidade ainda não demonstrada.**

O maior bloqueio não é criar uma interface XEX. É obter uma forma permitida e suportável de iniciar uma sessão GeForce NOW e receber seu fluxo no hardware do Xbox 360.

Se a NVIDIA não oferecer uma interface pública ou autorizada adequada a clientes de terceiros, não devemos tentar substituir isso por engenharia reversa de endpoints privados, reutilização de sessão, extração de tokens ou contorno de controles de acesso. Nesse cenário, será necessário encerrar a meta de cliente nativo ou reformulá-la para uma demonstração local que não se apresente como GeForce NOW.

## 7. Próximo teste autorizado

Antes de qualquer integração de conta ou sessão, produzir probes independentes para:
- identificar recursos de rede disponíveis no ambiente Xenon;
- medir alocação de memória e capacidade de buffers;
- testar decodificação de um clipe H.264 de teste criado/licenciado para o projeto;
- testar áudio e leitura do controle;
- registrar resolução, FPS, latência e uso de memória.

Esses testes validam subsistemas do console, não o acesso ao GeForce NOW.
