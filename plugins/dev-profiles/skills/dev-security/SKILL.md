---
name: dev-security
description: Revisão defensiva de segurança e permissões em projetos autorizados.
disable-model-invocation: true
---

# dev-security

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Delimite escopo autorizado, superfície de ataque e fronteiras de confiança. Trabalhe defensivamente em sistemas próprios ou autorizados.
- Revise validação, autenticação/autorização, secrets, dependências, IPC, caminhos e permissões conforme stack.
- Não execute código desconhecido de terceiros, comandos destrutivos ou testes contra sistemas externos sem autorização.
- Priorize problemas concretos com evidência, impacto, mitigação e testes de regressão. Não divulgue segredos.
- Não altere configurações globais de segurança ou permissões sem autorização.


## Especialistas complementares

Use Claude Security plugin quando disponível para auditoria autorizada e confirme evidências. roblox-dev para segurança servidor/cliente em experiências próprias; Context7 para documentação. Não duplique revisões com outros pacotes. Reverse Engineering apenas para análise autorizada e necessária. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Use Claude Security somente nas capacidades e escopo disponíveis; análises hospedadas não são equivalentes a inspeção local. Reverse Engineering somente quando necessário para software autorizado. Não envie repositórios, segredos ou assets a serviços externos por inferência.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
