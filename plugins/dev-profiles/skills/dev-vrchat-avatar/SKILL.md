---
name: dev-vrchat-avatar
description: 'Avatares VRChat com fluxos Atelier adaptados: roupas, materiais, menus, FX, rig, pesos e clipping; MCPs existentes.'
disable-model-invocation: true
---

# dev-vrchat-avatar

Trabalhe no projeto de avatar habitual do usuário. Este perfil pessoal funciona em conversas locais de Claude Code sem abrir um workspace separado. Quando chamado, leia [fluxos de avatar](references/atelier-avatar.md) e use somente as partes pertinentes ao pedido. São orientações adaptadas do Atelier incorporadas neste perfil; não afirme que o plugin original ou suas ferramentas exclusivas foram carregados.

## Conexões e escopo

- **Blender:** reutilize o mesmo servidor MCP já configurado para o usuário. Antes de mudar algo, confira o arquivo/armature/seleção da instância conectada; conexão fixa não significa que o arquivo aberto seja o avatar certo. Não crie um servidor Blender por avatar ou projeto.
- **Unity:** a conexão é específica de cada projeto. Confira o diretório do projeto atual, sua configuração MCP e a identidade do Editor conectado antes de ler ou escrever. Não reutilize URL, porta, ID, token ou instância de outro projeto; não registre uma conexão Unity geral. Consulte [Unity por projeto](references/unity-avatar.md).
- Use ferramentas realmente expostas na sessão. Se a conexão correta estiver ausente, informe qual projeto precisa ser conectado e aproveite o trabalho de arquivos que for possível; não invente sucesso nem substitua a conexão por outra.
- Este conjunto Atelier pertence somente a dev-vrchat-avatar. Não o acrescente a dev-core, dev-vrchat-world ou outros perfis por proximidade de tecnologia. Não abra agentes paralelos por consequência de carregar o perfil.

## Trabalho no avatar

Inspecione Avatar Descriptor, Animator/FX, parâmetros, menus, rig, constraints, PhysBones e materiais conforme a tarefa. Preserve os arquivos originais, referências/GUIDs e blueprint ID. Escolha compor um prefab existente ou criar uma cópia editável apenas onde a mudança exigir. Trabalhe na organização atual do projeto; carregar este perfil não autoriza reorganizar pastas, criar um projeto novo, executar bootstrap, instalar pacotes, criar hooks ou regras globais.

Para malha, pesos, proporções, shape keys ou exportação, leia [Blender para o avatar](references/blender-avatar.md). Use AvatarPrep e outros complementos somente quando realmente disponíveis; operações comuns podem usar o MCP e bpy. Não chame classes Ryan6Vrc, avatarprep ou scripts da distribuição completa por presumir que foram instalados.

Valide as partes afetadas no ambiente disponível: referências e compilação, composição no clone de build quando pertinente, estados de Animator/menu e poses de teste. Compilar não comprova comportamento em movimento. Nomeie verificações não executadas; publicação exige autorização específica do usuário. Avatares não usam UdonSharp de Worlds.

## Base e combinação na conversa

Uma chamada vale enquanto este conteúdo estiver no contexto; não exija repetição em cada prompt. Se dev-core já foi chamado, aproveite sua base sem recarregar complementos ou duplicar planos/testes. Este perfil também pode ser chamado sozinho; não afirme que Core ou seus seis complementos estão ativos nesse caso. Consulte [integrações](references/integracoes.md) quando necessário.

Combine com dois, três ou mais perfis efetivamente carregados numa única tarefa, sem perfil intermediário. Para uma necessidade adicional, dev-rigging, dev-animation ou dev-shaders podem contribuir quando carregados. Em animação, escolha o ramo da plataforma real: menu, FX ou .anim existentes ficam na Unity; Blender entra quando a tarefa exigir editar malha, rig ou animação nele. Uma skill citada ou um MCP configurado não prova que foram carregados ou que o Editor esteja conectado.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS
