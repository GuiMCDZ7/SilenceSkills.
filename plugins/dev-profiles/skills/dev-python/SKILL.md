---
name: dev-python
description: Programas Python locais, automação, GUI e distribuição Windows.
disable-model-invocation: true
---

# dev-python

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Identifique versão Python, ambiente virtual, pyproject/requirements e framework GUI. Preserve dependências e lockfiles.
- Separe lógica, I/O e UI; mantenha a thread gráfica responsiva e trate cancelamento e erros de tarefas assíncronas.
- Use pathlib, validação de entradas, logging apropriado e tratamento de exceções específico. Não exponha segredos.
- Adicione ou ajuste testes pytest/unittest seguindo o projeto; execute testes, lint/typecheck existentes e smoke test real.
- Verifique empacotamento, caminhos Windows, recursos e configuração quando aplicável; não instale pacotes globais sem necessidade.


## Especialistas complementares

Use Context7 para documentação de frameworks; Superpowers para testes e depuração; Skills For Real Engineers apenas se houver necessidade de arquitetura ou refatoração. Use ferramentas nativas antes de Desktop Commander, quando equivalentes. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Use Engineering para decisões de arquitetura ou documentação se necessário; deep-research apenas para investigação ampla, se habilitado na sessão. Não repita um fluxo equivalente de AI Skills e Superpowers.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
