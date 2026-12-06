# Recuperação por tipo de arquivo

A skill **reverse-engineering 2.2.3 já existente** foi lida no inventário local. Seu autor no manifesto é EncidXVII; aparecer no diretório do Claude não significa autoria Anthropic. Reutilize essa instalação e seus playbooks, sem copiar o pacote para outra pasta.

| Entrada/objetivo | Recurso pertinente, se disponível |
|---|---|
| EXE/DLL nativo, ELF, Mach-O | reverse-engineering → Ghidra/IDA/rizin conforme ferramentas detectadas |
| .NET EXE/DLL | reverse-engineering → ILSpy/ilspycmd para tipos, metadados e decompilação |
| APK/DEX, JAR/CLASS | reverse-engineering → playbooks Android/Java e ferramentas compatíveis |
| Electron/ASAR, JS/WASM, Python empacotado, instaladores | reverse-engineering → playbook do framework/empacotador |
| Arquivo desconhecido ou schema binário | triagem e leitura de estrutura antes de escolher parser/decompilador |
| Arquivos Unity, recursos e bundles | Leitor existente, AssetRipper, UnityPy ou AssetStudio compatível; dependências e versão importam |
| Godot ou outro engine | identificar engine e versão; consultar o playbook/ferramentas já disponíveis, sem aplicar parser Unity |
| ZIP/arquivo de recursos/imagens/áudio | leitor apropriado ao formato, extração em outra pasta e validação do conteúdo |

Referências de ferramentas, não instalações feitas pelo pacote: [Reverse Engineering](https://github.com/EncidXVII/claude-reverse-engineering-skill), [AssetRipper](https://github.com/AssetRipper/AssetRipper), [UnityPy](https://github.com/K0lb3/UnityPy), [AssetStudio original arquivado](https://github.com/Perfare/AssetStudio), [ILSpy](https://github.com/icsharpcode/ILSpy). O plugin detecta algumas ferramentas, mas não torna decompiladores externos automaticamente disponíveis.

Exemplo de reaproveitamento, sem restringir o perfil: se já houver scripts e catálogos para o software analisado, inspecione-os e use uma amostra antes de reconstruir um extrator. O mesmo princípio vale para qualquer aplicação. Não fixe paths pessoais nem assuma que todo arquivo compilado ou todo jogo usa o mesmo formato.
