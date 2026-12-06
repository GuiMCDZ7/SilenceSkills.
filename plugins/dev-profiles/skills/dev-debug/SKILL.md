---
name: dev-debug
description: Diagnóstico sistemático de falhas, regressões e bugs.
disable-model-invocation: true
---

# dev-debug

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Reproduza a falha; obtenha mensagens completas, logs, ambiente e passos. Identifique a primeira causa, não apenas sintomas.
- Formule hipóteses falsificáveis e teste uma variável por vez. Compare alterações recentes e comportamento esperado.
- Corrija a causa raiz com alteração mínima; evite workarounds que escondam falhas.
- Execute reproduções e testes de regressão. Se não puder reproduzir ou validar, diga isso explicitamente.
- Use systematic-debugging do Superpowers quando instalado; não repita tentativas cegamente.


## Especialistas complementares

Prefira systematic-debugging e verification-before-completion do Superpowers quando disponíveis. Use Context7 para confirmar APIs. Evite repetir diagnóstico em AI Skills, Engineering e Matt Pocock; selecione alternativa apenas se útil. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Use systematic-debugging de Superpowers se disponível; AI Skills debugging-and-error-recovery é alternativa, não uma segunda investigação obrigatória. Reduza o caso, teste uma hipótese e confirme a correção no fluxo afetado.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
