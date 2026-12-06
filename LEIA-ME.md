# Dev Profiles

Plugin de marketplace com **27 perfis manuais** para desenvolvimento em português: programação, web, Unity, VRChat e Blender. Versão 3.6.0.

## Instalar pelo marketplace do Claude

1. Entre na conta do Claude em que deseja usar o pacote.
2. Abra **Plugins → Adicionar/Add → Adicionar marketplace/Add marketplace**.
3. Escolha a opção de repositório e cole **https://github.com/GuiMCDZ7/SilenceSkills.**.
4. Sincronize o marketplace, abra **Dev Profiles** e conclua **Adicionar/Instalar**.
5. Confira o plugin habilitado em Seus plugins e abra uma conversa nova.

Nome do marketplace: `dev-profiles-marketplace`. Plugin: `dev-profiles`.

Na aba Code, use uma sessão local para trabalhar nos arquivos do projeto e acessar seus MCPs Blender/Unity. A instalação do plugin não executa o instalador pessoal deste repositório e não instala cópias dos complementos externos.

### Comandos

O Claude acrescenta o nome do plugin aos comandos:

```text
/dev-profiles:dev-core
/dev-profiles:dev-vrchat-avatar
/dev-profiles:dev-shaders
/dev-profiles:dev-blender
```

Envie os perfis que deseja em mensagens separadas na mesma conversa e depois descreva a tarefa. Não precisa repeti-los em todo prompt enquanto as instruções permanecerem no contexto. O Core mantém Caveman por padrão quando o complemento estiver disponível; diga “desativar Caveman” para desligar só o estilo.

Os comandos pessoais antigos, como `/dev-core`, podem continuar existindo neste PC. Para usar a edição instalada pelo marketplace, selecione `/dev-profiles:dev-core`. O pacote não remove seus arquivos pessoais.


## Complementos do Core e especialidades

Superpowers, ECC, Claude Code Setup, Context7, Ponytail e Caveman são recursos separados dos respectivos autores. O plugin coordena os que estiverem disponíveis, sem baixar ou duplicar essas bibliotecas. Unslop é usado em dev-web. Os links e a instalação na conta estão no [guia de outra conta](GUIA-OUTRA-CONTA.md).

## Guias

- [Guia visual da instalação na conta](GUIA-OUTRA-CONTA.html)
- [Catálogo: cada perfil, suas funções e exemplos](CATALOGO-SKILLS.html)
- [Combinar perfis](COMO-COMBINAR.md)
- [Avatar e fluxos Atelier adaptados](COMO-USAR-AVATAR.html)
- [Fontes e créditos](FONTES.md)
- [Verificação e limites](VERIFICACAO.md)

## Instalação local pelo terminal — alternativa

Se quiser instalar só no Claude Code desta máquina:

```text
/plugin marketplace add GuiMCDZ7/SilenceSkills.
/plugin install dev-profiles@dev-profiles-marketplace
```

Esses comandos configuram o Claude Code local. Para vincular o plugin à sua conta no Claude, use a interface Plugins descrita acima.

O instalador `INSTALAR.cmd` permanece disponível como alternativa para quem precisa de skills pessoais sem o plugin. Ele valida hashes, reconhece versões anteriores, faz backup e preserva personalizações. Não é necessário executá-lo ao instalar pelo marketplace.

## Escopo

O plugin fornece skills e referências. Não declara hooks, MCPs, agentes ou regras globais. Os MCPs Blender e Unity, as ferramentas de decompilação e os programas do computador precisam estar disponíveis no ambiente em que a tarefa será executada. A Unity usa a conexão de cada projeto; Blender usa a conexão existente. A modelagem deste pacote usa Blender local.

Os fluxos de avatar adaptados de Atelier preservam licença MIT e fontes em `plugins/dev-profiles/skills/dev-vrchat-avatar/references/`. Não exigem uma pasta Atelier separada. A disponibilidade de complementos e as decisões do modelo devem ser verificadas na sessão real.
