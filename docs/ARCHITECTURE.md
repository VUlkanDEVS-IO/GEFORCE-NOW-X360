# Arquitetura experimental

## Objetivo de arquitetura

Investigar uma aplicação nativa para Xbox 360 RGH/JTAG. Não assumir que uma página web moderna ou um cliente de outra plataforma pode ser convertido diretamente em XEX.

## Camadas propostas

### 1. Plataforma Xenon

- Inicialização e saída de diagnóstico.
- Rede Ethernet e DNS através de APIs disponíveis no ambiente de desenvolvimento.
- Leitura do controle e mapeamento para eventos internos.
- Medição de memória, temporizadores e estabilidade.

### 2. Mídia local de teste

- Um arquivo H.264 de teste com licença compatível.
- Decodificador disponível e legalmente utilizável no alvo.
- Medição de resolução, FPS, frames perdidos e latência.
- Áudio de teste sincronizado.

Nenhum teste local deve ser rotulado como streaming GeForce NOW.

### 3. Integração de serviço — bloqueada por gate

Só poderá ser planejada depois de identificar uma interface de integração pública ou expressamente autorizada pela NVIDIA para autenticação, criação de sessão e transporte de mídia.

Não implementar:
- endpoints privados descobertos por engenharia reversa;
- cópia ou reutilização de cookies, tokens ou credenciais;
- bypass de login, DRM, filas, região ou limites de acesso;
- imitação de cliente oficial para contornar verificações.

### 4. Interface do console

A interface XEX deve ser simples e posterior à prova dos subsistemas. Um launcher com botões não comprova que o serviço funciona.

## Critérios mínimos para avançar

| Área | Evidência necessária |
|---|---|
| Rede | Teste reproduzível no Xbox 360, com DNS e conexão documentados |
| Integração | Interface pública/autorizada, documentada e compatível |
| Vídeo | Clipe de teste decodificado no console com métricas |
| Áudio | Reprodução sincronizada no console |
| Controle | Entrada estável durante teste contínuo |
| Sessão | Fluxo real iniciado por caminho autorizado, sem relay de PC |
| Empacotamento | XEX gerado por toolchain identificada e executado em console real |

## Pipeline

O CI inicial usa runners hospedados pelo GitHub e ferramentas padrão, sem Docker. A pipeline valida documentação. Uma futura etapa de compilação Xenon deverá fixar versões e hashes da toolchain, respeitar licenças e produzir um artefato claramente identificado como teste.
