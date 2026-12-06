---
name: dev-web
description: Frontend web, interfaces, design systems, React/Next.js e acessibilidade.
disable-model-invocation: true
---

# dev-web

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Identifique framework, rotas, componentes, tokens e design system existentes; não substitua a identidade visual sem solicitação.
- Priorize hierarquia visual, espaçamento, estados interativos, navegação por teclado, contraste e responsividade.
- Evite dependências, efeitos e componentes duplicados; respeite limites server/client do framework e boas práticas da versão instalada.
- Teste carregamento, erros, estados vazios, formulários, tamanhos de tela e fluxos no navegador, usando ferramentas disponíveis.
- Quando instaladas, use frontend-design, web-design-guidelines e skills React pertinentes; verifique APIs na documentação.


## Especialistas complementares

Use ui-consistency em alterações de UI existente; frontend-design em telas novas; design-skills/Design para UX, acessibilidade ou design system quando pertinente. Superdesign somente quando solicitado ou claramente útil para prototipagem; não empilhe todos os fluxos de design. Context7 para documentação de framework; Superpowers para testes e verificação. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Para uma revisão visual focada, sugira /dev-profiles:dev-ui. Superdesign somente se o usuário pedir esse fluxo e o serviço estiver disponível; web-artifacts-builder é opção para protótipos se habilitado. Não substitua componentes existentes por outro design system sem necessidade.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.

## Refinamento visual padrão do perfil web

Na primeira tarefa de criação, melhoria ou revisão visual web, carregue a skill **unslop** existente, quando disponível; leia [fluxo web](references/unslop-web.md). Ela é integração padrão deste perfil, não do dev-core. Não exija que o usuário digite o comando externo se a sessão permitir carregamento pelo modelo. Preserve a identidade e as funções existentes; coordene com ui-consistency/frontend-design sem repetir auditorias. Se a tarefa web não tiver mudança visual, não imponha um redesign.
