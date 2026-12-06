---
name: dev-setup
description: Revisar configuração de projeto, plugins e skills sem duplicar instalações.
disable-model-invocation: true
---

# dev-setup

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Faça inventário somente das configurações pertinentes; diferencie plugins instalados, habilitados e disponíveis na sessão.
- Confira instalação pessoal, projeto, ambiente local/remoto e comandos com namespace antes de propor outra instalação.
- Recomende o menor conjunto útil. Antes de alterar, confirme se a alteração foi pedida; configuração permanente e regras globais exigem pedido explícito.
- Preserve permissões, MCPs, CLAUDE.md e arquivos personalizados. Faça backup de configuração que realmente for alterada e valide o resultado no ambiente correspondente.
- Não transforme este perfil em instruções globais nem instale ferramentas apenas porque são mencionadas no catálogo.

## Especialistas complementares

`claude-code-setup` para recomendações do projeto; `claude-md-management` apenas se manutenção de CLAUDE.md foi solicitada; `skill-creator` para criação de skills; Plugin Management para gerenciamento solicitado. Context7 local e blender-image-to-3d já existentes devem ser reaproveitados. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
