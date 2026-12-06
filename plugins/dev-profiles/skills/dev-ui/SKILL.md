---
name: dev-ui
description: Criar ou revisar interfaces, componentes, acessibilidade e consistência visual.
disable-model-invocation: true
---

# dev-ui

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Identifique plataforma, componentes e tokens existentes, estados, conteúdo e fluxos que precisam funcionar.
- Para interface existente, preserve linguagem visual e padrões de interação. Para tela nova, proponha hierarquia e estados compatíveis com o produto.
- Implemente comportamento, foco/teclado, rótulos, erros, carregamento e layout responsivo conforme a tarefa.
- Confira a tela real nos tamanhos relevantes e acessibilidade proporcional; capture evidência quando houver ferramentas visuais.
- Relate alterações e pendências observadas, sem afirmar inspeção visual quando só houve leitura de código.

## Especialistas complementares

Priorize `ui-consistency` em UI existente; `frontend-design` em UI nova. Escolha Design/design-skills para crítica, acessibilidade ou UX. Superdesign somente no fluxo solicitado. Para Unity, escolha skills UI da tecnologia do projeto (uGUI/UI Toolkit/IMGUI), sem substituir o sistema automaticamente. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
