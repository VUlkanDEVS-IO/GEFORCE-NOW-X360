# Toolchain do Xbox 360

## Alvo

O Xbox 360 usa a plataforma Xenon/PowerPC. Um binário ARM, x86 ou Linux comum não é um executável nativo do console. A toolchain de desenvolvimento precisa gerar código PowerPC com o formato e as convenções esperadas pelo ambiente homebrew do Xbox 360.

## Base escolhida

- Projeto: [Free60Project/libxenon](https://github.com/Free60Project/libxenon)
- Revisão fixada para os primeiros testes: `6be28d945d6a26919ec451db62c2b23bda0cd6a4`
- Data do commit consultado: 1 de dezembro de 2026.
- Biblioteca: libXenon, biblioteca bare-metal homebrew para Xbox 360.

A revisão é fixada para que o pipeline não passe a usar silenciosamente uma versão diferente a cada execução. Ela será reavaliada antes de qualquer release.

## Compilação sem Docker

O README do Free60 documenta a instalação manual usando `toolchain/build-xenon-toolchain`, primeiro com o argumento `toolchain`, depois com `libxenon`. A opção de Docker é apenas uma das formas documentadas de uso; não é obrigatória.

Dependências listadas pelo projeto incluem:
- build-essential
- flex e bison
- gcc-multilib em hosts x86_64
- libgmp-dev, libmpfr-dev e libmpc-dev
- texinfo, git e wget

O script da revisão fixada seleciona:
- GNU binutils 2.32
- GCC 16.2.0
- Newlib 3.1.0

Referências:
- [Free60 — README e instruções manuais](https://github.com/Free60Project/libxenon/blob/6be28d945d6a26919ec451db62c2b23bda0cd6a4/README.md)
- [Free60 — script de build fixado](https://github.com/Free60Project/libxenon/blob/6be28d945d6a26919ec451db62c2b23bda0cd6a4/toolchain/build-xenon-toolchain)
- [Free60 Wiki — LibXenon](https://free60.org/Development/LibXenon/)

## Cuidado com a cadeia de fornecimento

O script upstream consultado contém uma observação de que os downloads de binutils/GCC/newlib ainda precisam de verificação SHA-256. Por isso:
- fixamos o commit do repositório;
- o artefato gerado é experimental;
- não declarar build reprodutível ou seguro para release até adicionar e validar hashes das fontes baixadas;
- não distribuir a toolchain empacotada junto ao programa.

## Primeiro alvo de build

O pipeline compila `probe/gfn360_probe.elf32` e valida o cabeçalho ELF como 32-bit, big-endian, PowerPC.

**Este artefato é um ELF de teste para ambiente XeLL/libXenon. Não é um XEX, não implementa GeForce NOW e não demonstra compatibilidade de streaming.** A conversão/empacotamento XEX será uma etapa separada, depois de validar a execução do ELF no console real.
