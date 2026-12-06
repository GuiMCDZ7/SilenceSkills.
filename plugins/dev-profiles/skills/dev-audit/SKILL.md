---
name: dev-audit
description: Auditoria de projeto com achados de arquitetura, correção, segurança, desempenho e UX.
disable-model-invocation: true
---

# dev-audit

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Defina escopo e superfícies relevantes; faça leitura primeiro. Auditoria não implica corrigir, migrar ou publicar automaticamente.
- Escolha revisores pertinentes: arquitetura, comportamento, segurança, desempenho ou UI. Evite revisões repetidas de vários pacotes sobre o mesmo aspecto.
- Para cada achado, registre evidência/local, impacto, condição que dispara o problema e recomendação. Separe defeito comprovado de hipótese a verificar.
- Priorize achados que afetam o uso; valide hipóteses com reproduções/testes proporcionais. Não execute exploração intrusiva de sistemas externos por causa deste perfil.
- Entregue lista priorizada e limites da cobertura; se não encontrar problema, diga quais áreas verificou.

## Especialistas complementares

Claude Security para segurança; Skills For Real Engineers para arquitetura; Engineering ou AI Skills para uma revisão específica. Unity/roblox-dev e Design/ui-consistency conforme plataforma. Reverse Engineering quando necessário e autorizado. Superpowers para reproduzir bugs ou verificar correções solicitadas. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
