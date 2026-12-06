---
name: dev-backend
description: APIs, serviços, bancos de dados, autenticação e processamento backend.
disable-model-invocation: true
---

# dev-backend

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Identifique linguagem, framework, contratos API, autenticação, schema e migrations existentes.
- Valide entradas, autorização por recurso, limites de requisição e tratamento de erros; nunca exponha tokens ou dados pessoais.
- Preserve compatibilidade dos contratos. Planeje migrations reversíveis ou compatíveis, com backups e dados de teste.
- Considere transações, concorrência, idempotência, timeouts, retries limitados, observabilidade e índices conforme necessidade.
- Execute testes de unidade e integração; não use banco de produção, execute migrations destrutivas ou faça deploy sem autorização.


## Especialistas complementares

Use Context7 para documentação de SDKs; Superpowers para testes; Skills For Real Engineers para arquitetura complexa. Use Claude Security plugin quando o escopo incluir revisão de segurança; evite repetir a mesma revisão em AI Skills/Engineering. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Use mcp-builder somente ao criar um servidor MCP, não ao consumir um conector existente; sugira /dev-profiles:dev-mcp nessa tarefa. Auditoria ampla: /dev-profiles:dev-audit; segurança direcionada: /dev-profiles:dev-security. Escolha uma revisão principal.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
