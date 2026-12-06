---
name: dev-research
description: Pesquisa técnica com fontes primárias, versões e comparação de opções.
disable-model-invocation: true
---

# dev-research

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Formule a decisão e as restrições do projeto; reutilize dados existentes antes de ampliar a busca.
- Consulte documentação oficial ou repositórios dos mantenedores e registre versão/data. Diferencie declaração do fornecedor de algo testado nesta tarefa.
- Para alternativas, compare compatibilidade, manutenção, licença, integração e custo relevantes; evite catálogos sem decisão prática.
- Entregue recomendação justificada com links diretos e incertezas. Pesquisa não autoriza instalar, criar contas ou contratar serviços.

## Especialistas complementares

Context7 para bibliotecas; deep-research se já habilitado para pesquisa ampla. Skills For Real Engineers/Engineering para decisões de arquitetura. Product Management para requisitos de produto, não para decisões de API sem documentação. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
