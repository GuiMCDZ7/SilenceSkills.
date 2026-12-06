---
name: dev-docs
description: Documentação técnica, guias e especificações conectados ao projeto real.
disable-model-invocation: true
---

# dev-docs

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Identifique público, formato existente e informação que precisa ser explicada. Confira código/configuração antes de documentar comportamento.
- Escreva exemplos e procedimentos reproduzíveis, requisitos e limitações relevantes. Preserve organização e idioma do projeto.
- Para especificações, defina comportamento observável, cenários e critérios de aceitação; não invente funcionalidades como implementadas.
- Confira links e exemplos quando possível e informe o que depende de validação no ambiente real.

## Especialistas complementares

Engineering, Product Management ou Skills For Real Engineers para especificações conforme assunto. `doc-coauthoring` se habilitado para coautoria; `anti-ai-writing` para revisão de estilo; `learn` se habilitado quando o usuário quiser aprender. Não desligue explicações necessárias por causa de Caveman. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
